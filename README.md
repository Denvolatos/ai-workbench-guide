# AI 工作台搭建指南

本指南帮助大学生为 AI 编程助手搭建一套固定的工作环境。主要适用于 Windows 上的 Codex。

AI 助手通常不能可靠地记住以往对话的内容。本指南的办法是：**把工作规则、需要记住的信息和工作进度保存为你自己的文件**，让 AI 每次开始工作时读取。

📖 [在线阅读](https://denvolatos.github.io/ai-workbench-guide/) ｜ ⬇️ [下载全部文件](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/AI-Workbench-All-v1.zip) ｜ 💬 [提交反馈](https://github.com/Denvolatos/ai-workbench-guide/issues)

> ⚠️ **使用前请注意：** Windows 与 Codex 相关内容依据官方文档编写，**尚未经过实机测试**。如实际界面或结果与指南不符，请停止操作。开始前请备份重要文件。本指南为个人整理，并非任何公司的官方文档。

## 完成配置后可以实现什么

| 功能 | 说明 |
|---|---|
| 延续工作进度 | 对话开始时输入“开工”，AI 读取记录并说明上次进度；结束时输入“收工”，AI 记录本次进度 |
| 保存长期信息 | 个人习惯、纠正过的错误和项目约定保存在记忆文件中 |
| 备份工作内容 | 工作区备份到你个人的 GitHub **私有**仓库 |
| 控制重要操作 | 要求 AI 在删除、改写、提交和推送前征得同意。该要求依靠规则文件和你的审核，**软件本身不保证 AI 一定遵守** |

“工作区”指专门交给 AI 使用的一个文件夹。

## 开始使用

两种方式任选一种。没有相关经验的读者建议使用方式一。

### 🚀 方式一：由 AI 引导配置（适合零基础）

**第 1 步：完成以下准备。这些操作必须由你本人完成。**

- 安装 Codex 并登录。密码和验证码只在登录页面输入，不要发给 AI。
- 在让 AI 读取任何文件之前，设置数据训练开关。方法见[完整指南](完整指南/02-立规矩.md) 2.3.4。
- 将权限设为 **Ask for approval**，不要使用 Full access。

**第 2 步：[下载全部文件](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/AI-Workbench-All-v1.zip)并解压。** 解压后的文件夹应放在工作区之外，例如“下载”文件夹。

**第 3 步：** 在 Codex 中打开一个新建的空文件夹，并开始一个新对话。

**第 4 步：** 发送下面这段话，并将【】替换为解压后文件夹的完整路径。

```text
我已下载“AI 工作台搭建指南”，解压位置是【文件夹完整路径】。我没有相关经验，请引导我完成配置。
请先只阅读其中的 AI入口文件.md，并按照它的规则执行。无法读取公开仓库中的章节时，只从“离线备用包”文件夹读取当前需要的内容。两份 PDF 供我阅读，你不需要读取。
每次只进行一个小节，用通俗的语言说明要做什么、会修改什么。需要我同意或需要我亲自操作时，请停下来等待。不要把下载的文件夹移动或复制到工作区。
```

**如果 AI 无法读取该文件夹：** 将 `AI入口文件.md` 作为附件发送给它；之后按它的要求，从“离线备用包”中选取相应章节发送。

**需要了解：** AI 负责讲解和执行经你同意的步骤，**不能代替你完成全部配置**。软件安装中的确认、账号登录、各项开关和每一次授权仍由你决定。遇到不理解的授权请求，应先拒绝，并要求 AI 解释。**本方式尚未在 Codex 上实际测试。**

### 📘 方式二：阅读指南后自行配置

1. 阅读[快速上手](快速上手.md)，了解整体流程。
2. 按顺序完成第 1 至第 4 章。**第 4 章中标有 🔒 的三项安全测试全部通过之前，不要让 AI 处理重要文件。**
3. 日常使用时，以“开工”开始，以“收工”结束。
4. 如需检查配置是否完整，可运行体检脚本（[第 4 章](完整指南/04-跑起来和验收.md) 4.3.4）。该脚本为可选项，尚未在 Windows 上运行过，也不能代替验收测试。
5. 遇到问题时先停止操作，记录报错信息，再查阅[附录](完整指南/11-附录.md)。

## 内容目录

| 部分 | 章节 |
|---|---|
| 入门（必读，按顺序完成） | [1 认识和准备](完整指南/01-认识和准备.md) · [2 立规矩](完整指南/02-立规矩.md) · [3 让 AI 记得住](完整指南/03-让AI记得住.md) · [4 跑起来和验收](完整指南/04-跑起来和验收.md) |
| 进阶（按需阅读） | [5 多设备跨平台记忆](完整指南/05-多设备跨平台记忆.md) · [6 长期积累](完整指南/06-长期积累.md) · [7 扩展能力](完整指南/07-扩展能力.md) · [8 协作](完整指南/08-协作.md) · [9 主力和助手](完整指南/09-主力和助手.md) |
| 专题与附录 | [10 用 AI 学习](完整指南/10-用AI学习.md) · [附录：模板、排错与安全清单](完整指南/11-附录.md) |

仓库中的 `完整指南/` 供读者阅读，`AI部署手册/` 供 AI 读取，两者章节编号一致。

## 下载

不确定需要哪些文件时，请下载全部文件。

| 文件 | 内容与用途 |
|---|---|
| [**全部文件（压缩包）**](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/AI-Workbench-All-v1.zip) | 包含快速上手、完整指南、AI 入口文件和离线备用包 |
| [快速上手（PDF）](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/AI-Workbench-QuickStart-v1.pdf) | 整体流程简介，建议首先阅读 |
| [完整指南（PDF）](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/AI-Workbench-FullGuide-v1.pdf) | 详细说明，可按章节编号查阅 |
| [AI 入口文件](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/AI-Workbench-AI-Entry-v1.md) | 发送给 AI，用于引导配置 |
| [离线备用包](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/AI-Workbench-OfflinePack-v1.zip) | AI 无法读取公开仓库时使用 |
| [模板包](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/AI-Workbench-Templates-v1.zip) | 仅包含模板和脚本 |
| [体检脚本](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/AI-Workbench-HealthCheck-v1.ps1) | 检查配置是否完整（可选） |

单独下载的文件使用英文文件名，内容与全部文件压缩包中的对应文件相同。单独下载的体检脚本名为 `AI-Workbench-HealthCheck-v1.ps1`，运行指南中的命令时请相应替换文件名。除按步骤复制的模板外，下载的文件都应放在工作区之外。

## 反馈

请通过 [GitHub Issues](https://github.com/Denvolatos/ai-workbench-guide/issues) 提交问题或建议。⚠️ **Issues 页面公开可见。** 请勿发布姓名、邮箱、学号、本机路径、密钥或记忆内容，也不要发布包含这些信息的截图。

## 许可与声明

- 指南文字和配图采用 **CC BY-NC-SA 4.0**：可以转发和修改，须署名，不得用于商业用途，改编版须以相同许可分享。
- 模板和脚本采用 **MIT-0**：可以自由使用和修改，无需署名。
- 本指南与 OpenAI、Anthropic、Google、GitHub 等公司没有隶属或官方合作关系。部分图片由 AI 工具辅助制作。内容按现状提供，不保证正确或适用。

完整条款见[版权与许可](LICENSE.md)。整理：Denvolatos。
