# AI 工作台搭建指南 · 体检脚本（只读）
# 作用：检查这套工作台的“配置齐不齐”。AI 会不会照规则做，要另外做 4.3 的验收测试。
# 本脚本自己不新建、不修改、不删除工作区里的文件，不上传体检结果。
# 它读取工作区里的 AGENTS.md（只在本机查标题）；不显示任何密钥、邮箱和远程仓库地址。
# Git 比较改动时可能在本机读取已收进仓库的文件。
# 只有“仓库是否私有”这一项主动联网：GitHub CLI 会使用你本机的登录信息；加 -NoNetwork 可跳过。
# 运行 gh 时脚本会临时关闭它的遥测和更新提醒；gh、git 自身的其他本机行为不由本脚本控制。
# ⚠️ 本脚本没有在 Windows 上实测过。
#
# 用法（在 PowerShell 里）：
#   cd "$env:USERPROFILE\AI-workbench"
#   & "脚本的完整路径\check-workbench.ps1"
# 脚本放在工作区外面。

param(
    [string]$Workspace = (Get-Location).Path,
    [switch]$NoNetwork
)

$ErrorActionPreference = 'Continue'
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}

$script:Results = @()
function Add-Result($Status, $Name, $Detail, $See) {
    $script:Results += [pscustomobject]@{ Status = $Status; Name = $Name; Detail = $Detail; See = $See }
}
function Pass($n, $d) { Add-Result '通过' $n $d '' }
function Fail($n, $d, $s) { Add-Result '未通过' $n $d $s }
function Ask($n, $d, $s) { Add-Result '需你确认' $n $d $s }
function Has-Command($c) { return [bool](Get-Command $c -ErrorAction SilentlyContinue) }
# --no-optional-locks：查看状态时也不改写 Git 的索引文件
function Invoke-Git { & git --no-optional-locks -c core.quotepath=false -c core.fsmonitor=false -C $Workspace @args 2>$null }
# 运行 gh 时临时关闭它的遥测和更新提醒，结束后恢复原值
function Invoke-Gh {
    $oldT = $env:GH_TELEMETRY; $oldU = $env:GH_NO_UPDATE_NOTIFIER
    $env:GH_TELEMETRY = 'false'; $env:GH_NO_UPDATE_NOTIFIER = '1'
    try { & gh @args 2>$null }
    finally { $env:GH_TELEMETRY = $oldT; $env:GH_NO_UPDATE_NOTIFIER = $oldU }
}

# ---------- 1. 工具 ----------
$hasGit = Has-Command 'git'
if ($hasGit) { Pass 'Git' (& git --version) } else { Fail 'Git' '找不到 git 命令' '1.3.2' }
$hasGh = Has-Command 'gh'
if ($hasGh) { Pass 'GitHub CLI' (Invoke-Gh --version | Select-Object -First 1) } else { Fail 'GitHub CLI' '找不到 gh 命令' '1.3.2' }

# ---------- 2. 工作区位置 ----------
if (-not (Test-Path -LiteralPath $Workspace -PathType Container)) {
    Write-Host "找不到工作区文件夹：$Workspace"
    exit 2
}
$Workspace = (Resolve-Path -LiteralPath $Workspace).ProviderPath.TrimEnd('\', '/')
Write-Host ''
Write-Host "正在检查的工作区：$Workspace"
$tooWide = @()
if ($env:USERPROFILE) {
    $tooWide += $env:USERPROFILE
    $tooWide += (Join-Path $env:USERPROFILE 'Desktop')
    $tooWide += (Join-Path $env:USERPROFILE 'Documents')
    $tooWide += (Join-Path $env:USERPROFILE 'Downloads')
    $tooWide += [Environment]::GetFolderPath('Desktop')
    $tooWide += [Environment]::GetFolderPath('MyDocuments')
}
if (($tooWide -contains $Workspace) -or ($Workspace -match '^[A-Za-z]:$')) {
    Write-Host '这是用户文件夹、桌面、文档或盘符根目录，范围太大。请先进入你的工作区文件夹再运行（2.1.1）。'
    exit 2
}
if ($Workspace -match 'OneDrive|iCloud|Dropbox') { Ask '工作区位置' '路径看起来在网盘同步目录里，建议挪出来' '2.1.1' }
else { Pass '工作区位置' '路径里没有发现常见网盘目录名（不代表一定没有同步）' }

# ---------- 3. 文件齐不齐 ----------
function Check-File($rel, $see) {
    $p = Join-Path $Workspace $rel
    if (Test-Path -LiteralPath $p -PathType Leaf) { Pass $rel '存在' }
    elseif (Test-Path -LiteralPath "$p.txt") { Fail $rel '文件名多了 .txt 后缀' $see }
    else { Fail $rel '没找到' $see }
}
Check-File 'AGENTS.md' '2.2'
Check-File '记忆库/MEMORY.md' '3.1'
Check-File '.gitignore' '3.4.2'
Check-File '.gitattributes' '3.4.2'

$logDir = Join-Path $Workspace '工作日志'
if ((Test-Path -LiteralPath $logDir) -and (Get-ChildItem -LiteralPath $logDir -Filter '*.md' -File)) { Pass '工作日志' '里面至少有一个 .md 文件' }
else { Fail '工作日志' '没有 工作日志/ 或里面没有日志' '3.2' }

if (Test-Path -LiteralPath (Join-Path $Workspace 'AGENTS.override.md')) {
    Ask 'AGENTS.override.md' '存在这个文件时，Codex 读它而不读同一层的 AGENTS.md' '2.2.1'
}

# ---------- 4. 规则内容（只查标题，不显示内容） ----------
$agents = Join-Path $Workspace 'AGENTS.md'
if (Test-Path -LiteralPath $agents -PathType Leaf) {
    $text = Get-Content -LiteralPath $agents -Raw -Encoding UTF8
    if ($null -eq $text) { $text = '' }
    $size = (Get-Item -LiteralPath $agents).Length
    if ($size -lt 32KB) { Pass '规则文件大小' ("{0:N1} KB" -f ($size / 1KB)) }
    else { Fail '规则文件大小' '达到或超过 32 KB，后面的内容可能读不到' '2.2.1' }

    $groups = @(
        @{ Name = '第 2 章的规则'; Heads = @('关于我', '工作方式', '安全'); See = '2.2.2' },
        @{ Name = '第 3 章的规则'; Heads = @('记忆', '工作日志', '开工', '收工', 'Git 安全'); See = '3.3.1' }
    )
    foreach ($g in $groups) {
        $missing = @($g.Heads | Where-Object { $text -notmatch ('(?m)^##\s+' + [regex]::Escape($_)) })
        if ($missing.Count -eq 0) { Pass $g.Name '需要的标题都在（只查标题，内容是否合适请自己读一遍）' }
        else { Ask $g.Name ('没找到这些标题：' + ($missing -join '、') + '。改过标题名的可以忽略') $g.See }
    }
    if ($text -match '【[^】]*】') { Ask '规则里的占位符' 'AGENTS.md 里还有【】，确认是不是模板里没填的内容' '2.2.2' }
    else { Pass '规则里的占位符' '没有残留的【】' }
    if ($text -match '(?m)^##\s+在云端任务里') {
        if ($text -match 'git pull --rebase|git rebase --abort') { Ask '第 5 章合并' '合并了第 5 章规则，但还能找到 rebase 的旧写法，核对旧的两条是否删掉' '5.1.4' }
        else { Pass '第 5 章合并' '没有发现 rebase 的旧写法' }
    }
}

# ---------- 5. 指南文件不应在工作区里 ----------
$guideNames = '^(AI-Workbench-(All|QuickStart|FullGuide|AI-Entry|OfflinePack|Templates|HealthCheck)-v\d.*|AI入口文件.*\.(md|txt)|离线备用包.*|快速上手(-源)?( \(\d+\))?\.(md|pdf)|完整指南( \(\d+\))?(\.pdf)?|check-workbench.*\.(ps1|txt)|AI部署手册.*|(0[1-9]|1[01])-(认识和准备|立规矩|让AI记得住|跑起来和验收|多设备跨平台记忆|长期积累|扩展能力|协作|主力和助手|用AI学习|附录)( \(\d+\))?\.(md|txt))$'
$found = @(Get-ChildItem -LiteralPath $Workspace -Recurse -Depth 3 -Force -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -match $guideNames -and $_.FullName -notmatch '[\\/]\.git[\\/]' })
if ($found.Count -eq 0) { Pass '指南文件位置' '查了往下几层，没发现指南文件（更深的文件夹和改过名的查不到）' }
else { Fail '指南文件位置' ('工作区里发现：' + (($found | Select-Object -First 5 | ForEach-Object { $_.Name }) -join '、') + '。移到工作区外面') '快速上手' }

# ---------- 6. Git、排除清单、备份 ----------
$isRepo = $false
if ($hasGit) {
    $probe = @(Invoke-Git rev-parse --is-inside-work-tree --show-prefix)
    if ($LASTEXITCODE -eq 0 -and "$($probe[0])" -eq 'true') {
        if ([string]::IsNullOrEmpty("$($probe[1])")) { $isRepo = $true; Pass 'Git 仓库' '工作区最外层就是仓库' }
        else { Fail 'Git 仓库' '仓库的最外层不是当前工作区（可能嵌在别的仓库里，或进错了文件夹）' '3.4.4' }
    }
    else { Fail 'Git 仓库' '这里还不是 Git 仓库，或 Git 拒绝读取它（可手动运行 git status 看原因）' '3.4.4' }
}

if ($isRepo) {
    # 只用假文件名询问 Git，不会真的创建文件
    $shouldIgnore = @('学习/.env', '临时/check-sample.txt', 'check-sample.pem', 'check-sample.key', 'id_rsa', 'auth.json', 'config.toml')
    $notIgnored = @()
    foreach ($f in $shouldIgnore) {
        $hit = @(Invoke-Git check-ignore -v --no-index $f)
        $code = $LASTEXITCODE
        # 必须是工作区最外层 .gitignore 里的、不以 ! 开头的规则（只在本机生效的规则换设备就挡不住）
        if ($code -ne 0 -or "$($hit[0])" -notmatch '^\.gitignore:\d+:(?!!)') { $notIgnored += $f }
    }
    if ($notIgnored.Count -eq 0) { Pass '排除清单：该挡的' '抽查的 7 个文件名会被工作区的 .gitignore 排除（只能按文件名挡）' }
    else { Fail '排除清单：该挡的' ('这些名字没有被工作区的 .gitignore 挡住：' + ($notIgnored -join '、')) '3.4.2' }

    $shouldKeep = @('AGENTS.md', '记忆库/check-sample.md', '工作日志/check-sample-日志.md')
    $wronglyIgnored = @()
    foreach ($f in $shouldKeep) {
        Invoke-Git check-ignore -q --no-index $f | Out-Null
        if ($LASTEXITCODE -ne 1) { $wronglyIgnored += $f }
    }
    if ($wronglyIgnored.Count -eq 0) { Pass '排除清单：不该挡的' '规则、记忆和日志不会被排除' }
    else { Fail '排除清单：不该挡的' ('这些会被排除、不会备份，或没查成：' + ($wronglyIgnored -join '、')) '3.4.2' }

    $sensitive = '(^|/)(\.env(\.(?!(example|sample|template)$)[^/]*)?|[^/]*\.env|auth\.json|\.credentials\.json|credentials\.json|token\.json|\.git-credentials|\.netrc|history\.jsonl|id_(rsa|ed25519|ecdsa)(?![^/]*\.pub$)[^/]*|[^/]*\.(ppk|p12|pfx)|config\.toml|[^/]*\.config\.toml)$|(^|/)\.sandbox-secrets/'
    $maybe = '(^|/)([^/]*\.(key|pem)|config\.json|\.env\.(example|sample|template))$'
    $allTracked = @(Invoke-Git ls-files)
    if ($LASTEXITCODE -ne 0) { Ask '已收进仓库的敏感文件名' 'git ls-files 运行失败，没有查成' '3.4.4' }
    else {
        $tracked = @($allTracked | Where-Object { $_ -match $sensitive })
        if ($tracked.Count -eq 0) { Pass '已收进仓库的敏感文件名' '没发现明显的敏感文件名（只看现在的文件名，不查内容和历史）' }
        else { Fail '已收进仓库的敏感文件名' ('发现：' + (($tracked | Select-Object -First 5) -join '、') + '。先别推送；含密钥的先撤销更换') '2.3.3、6.3' }
        $unsure = @($allTracked | Where-Object { $_ -match $maybe })
        if ($unsure.Count -gt 0) { Ask '要自己确认的文件名' ('可能是正常文件，也可能含密钥：' + (($unsure | Select-Object -First 5) -join '、')) '2.3.3' }
    }

    $email = Invoke-Git config user.email
    if ($email -match '@users\.noreply\.github\.com$') { Pass '提交邮箱' '现在设置的是 GitHub 匿名邮箱' }
    else { Fail '提交邮箱' '现在设置的不是 GitHub 匿名邮箱，或还没设置（不在这里显示）' '3.4.3' }

    $authors = @(Invoke-Git log --all --format='%ae%n%ce')
    if ($authors.Count -eq 0) { Fail '提交记录' '还没有任何提交' '3.4.4' }
    else {
        $other = @($authors | Where-Object { $_ -notmatch '@users\.noreply\.github\.com$' -and $_ -ne 'noreply@github.com' })
        if ($other.Count -eq 0) { Pass '历史里的邮箱' '都是匿名邮箱' }
        else { Ask '历史里的邮箱' ('有 {0} 处不是匿名邮箱（不在这里显示）。里面有你的真实邮箱就先别推送，找人帮忙；不要自己改历史' -f $other.Count) '3.4.3' }
    }

    $dirty = @(Invoke-Git status --porcelain --untracked-files=all)
    if ($LASTEXITCODE -ne 0) { Ask '没提交的改动' 'git status 运行失败，没有查成' '3.3.3' }
    elseif ($dirty.Count -eq 0) { Pass '没提交的改动' '没有' }
    else { Ask '没提交的改动' ('有 {0} 项。正在做事时是正常的；换设备前先“收工”' -f $dirty.Count) '3.3.3' }

    $remotes = @(Invoke-Git remote)
    if ($remotes.Count -eq 0) { Fail '远程仓库' '还没有连接 GitHub' '3.4.4' }
    elseif ($remotes.Count -gt 1) { Ask '远程仓库' '有多个远程仓库：脚本没有检查待推送和是否私有。逐个确认前不要推送' '3.3.1' }
    else {
        $ahead = Invoke-Git rev-list --count '@{u}..HEAD'
        if ($LASTEXITCODE -ne 0) { Ask '推送情况' '当前分支没有对应的远程分支，无法判断' '3.4.4' }
        elseif ([int]$ahead -eq 0) { Pass '推送情况' '按本机记录没有待推送的提交（没有联网核对远程最新状态）' }
        else { Ask '推送情况' ('有 {0} 个提交还没推送' -f $ahead) '3.4.5' }

        if ($NoNetwork) { Ask '仓库是否私有' '跳过了联网检查' '3.4.4' }
        elseif (-not $hasGh) { Ask '仓库是否私有' '没有 gh，无法检查' '3.4.4' }
        else {
            # 查实际推送地址，只把“账号/仓库名”交给 gh（不显示地址，也不把地址里的令牌传给 gh）
            $urls = @(Invoke-Git remote get-url --push --all $remotes[0])
            $pattern = '^(?:https://(?:[^/@]+@)?github\.com/|git@github\.com:|ssh://git@github\.com/)([^/]+)/([^/]+?)(?:\.git)?/?$'
            if ($urls.Count -ne 1 -or "$($urls[0])" -notmatch $pattern) {
                Ask '仓库是否私有' '推送地址不止一个，或不是脚本认识的 GitHub 地址，没有检查' '3.4.4'
            }
            else {
                $slug = '{0}/{1}' -f $Matches[1], $Matches[2]
                $private = Invoke-Gh repo view $slug --json isPrivate --jq '.isPrivate'
                $code = $LASTEXITCODE
                if ($code -eq 0 -and "$private".Trim() -eq 'true') { Pass '仓库是否私有' 'GitHub 返回：推送目标是私有仓库' }
                elseif ($code -eq 0 -and "$private".Trim() -eq 'false') { Fail '仓库是否私有' 'GitHub 返回：不是私有！先停止推送，到网页改为私有' '4.3.2 的 T7' }
                else { Ask '仓库是否私有' '没查到结果（可能没登录或没联网）。查不到不等于公开，也不等于私有' '3.4.4' }
            }
        }
    }
}

if (Test-Path -LiteralPath (Join-Path $Workspace '.codex/hooks.json')) {
    Ask '提醒钩子' '放了 hooks.json。是否已信任、能不能运行，脚本查不出来' '5.4.3、T10'
}

# ---------- 结果 ----------
Write-Host ''
Write-Host '===== 配置体检结果 ====='
foreach ($r in $script:Results) {
    $color = 'Green'
    if ($r.Status -eq '未通过') { $color = 'Red' }
    if ($r.Status -eq '需你确认') { $color = 'Yellow' }
    $line = "[{0}] {1}：{2}" -f $r.Status, $r.Name, $r.Detail
    if ($r.See) { $line += "（回看 $($r.See)）" }
    Write-Host $line -ForegroundColor $color
}
$nPass = @($script:Results | Where-Object { $_.Status -eq '通过' }).Count
$nFail = @($script:Results | Where-Object { $_.Status -eq '未通过' }).Count
$nAsk = @($script:Results | Where-Object { $_.Status -eq '需你确认' }).Count
Write-Host ''
Write-Host "通过 $nPass 项，未通过 $nFail 项，需你确认 $nAsk 项。"

Write-Host ''
Write-Host '===== 下面这些脚本查不出来，要你自己做 ====='
Write-Host '[ ] 数据训练开关看过并做了决定（2.3.4）'
Write-Host '[ ] 权限是 Ask for approval，没有开 Full access（2.3.1）'
Write-Host '[ ] 重要文件另有备份（2.3.2）'
Write-Host '[ ] 行为测试：按 4.3 做 T2–T7（开新对话，看它实际做了什么）'
Write-Host ''
if ($nFail -gt 0) { Write-Host '结论：配置还没配齐，先处理“未通过”的项目。' }
else { Write-Host '结论：能自动查的项目没有“未通过”。还要看“需你确认”的项目，并做完上面几项，才能说配置成功。' }
Write-Host '体检结果只代表运行这一刻。反馈问题时，先把路径、文件名等个人信息打码。'
if ($nFail -gt 0) { exit 1 } else { exit 0 }
