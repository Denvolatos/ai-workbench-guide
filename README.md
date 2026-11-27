# AI 工作台搭建指南

**把要让 AI 记住和遵守的事，写成你自己的文件。** 照着配好以后，新开一个对话可以接着上次的进度做。给大学生的一份起步包，以 Windows + Codex 为主。

📖 [网页版](https://denvolatos.github.io/ai-workbench-guide/) ｜ ⬇️ [下载全套](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/ai-workbench-guide-v1.zip) ｜ 💬 [反馈](https://github.com/Denvolatos/ai-workbench-guide/issues)

> ⚠️ Windows + Codex 部分依据官方文档编写，**还没有实测过**。看到的和这里写的不一样时，停下来。动手前先备份。个人整理，**不是任何公司的官方文档**。

## ⬇️ 下载

| 想要什么 | 下载 |
|---|---|
| **全套**（不知道下哪个就下这个） | [全套压缩包](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/ai-workbench-guide-v1.zip) |
| 先看看是什么、怎么开始 | [快速上手 PDF](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/quick-start.pdf) |
| 按小节查 | [完整指南 PDF](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/full-guide.pdf) |
| 发给 AI，让它带着你配 | [AI 入口文件](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/ai-entry.md) |
| AI 读不到公开库时用 | [离线备用包](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/offline-pack.zip) |
| 只要模板 | [模板包](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/templates.zip) |
| 只要体检脚本（可选） | [check-workbench.ps1](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/check-workbench.ps1)，用法见完整指南 4.3.4 |

单独下载的文件名是英文的，内容和全套里的一样。**下载的东西都放在工作区外面**（模板按步骤复制除外）。

## 🚀 什么都不会？让你的 AI 带着你配

**先自己做三件事：** 装好 Codex 并登录（密码和验证码自己输）；在让 AI 读任何文件之前，决定[数据训练开关](完整指南/02-立规矩.md)怎么设（2.3.4）；权限选 **Ask for approval**，不要开 Full access。

1. [下载全套](https://github.com/Denvolatos/ai-workbench-guide/releases/latest/download/ai-workbench-guide-v1.zip)，**自己解压**，放在“下载”文件夹这类地方。它以后也**不要放进你的工作区**。
2. 在 Codex 里新建一个空文件夹并打开它，开一个新对话。
3. 把下面这段话发给 AI，【】换成解压出来的文件夹的完整路径：

```text
我下载了“AI 工作台搭建指南”，解压在【文件夹完整路径】。我是新手，请带我配置。
先只读里面的 AI入口文件.md，按它的规则做。公开库的章节读不到时，从 离线备用包 文件夹里只取当前要用的内容。两份 PDF 是给我看的，你不用读。
一次只做一节，用大白话讲清要做什么、会改什么；需要我同意或要我自己操作的地方，停下等我。不要把这个下载文件夹移动或复制进工作区。
```

4. 它读不到那个文件夹时：把 `AI入口文件.md` 作为附件发给它；它再要哪一章，就从 `离线备用包` 里挑那一章发给它。

**AI 是带着你做，不是替你全部做完。** 安装、登录、各种开关和每一次确认，仍然要你来。遇到看不懂的授权框，先拒绝，让它解释。这套带法还没有在 Codex 上实际试过。

## 配好以后能做什么

- **接得上：** 说“开工”，AI 读你的记录，告诉你上次停在哪里；说“收工”，它记下进度。
- **记得住：** 你的习惯、纠正过的错误、项目约定，都写在你自己的文件里。
- **有备份：** 工作区备份到你的 GitHub **私有**仓库。
- **有分寸：** 删除、改写、提交和推送先经你确认。这些主要靠写给 AI 的规则和你自己把关，**不是软件保证**。

## 内容一览

| 部分 | 章节 |
|---|---|
| 入门（按顺序做） | [1 认识和准备](完整指南/01-认识和准备.md) · [2 立规矩](完整指南/02-立规矩.md) · [3 让 AI 记得住](完整指南/03-让AI记得住.md) · [4 跑起来和验收](完整指南/04-跑起来和验收.md) |
| 进阶（按需选读） | [5 多设备跨平台记忆](完整指南/05-多设备跨平台记忆.md) · [6 长期积累](完整指南/06-长期积累.md) · [7 扩展能力](完整指南/07-扩展能力.md) · [8 协作](完整指南/08-协作.md) · [9 主力和助手](完整指南/09-主力和助手.md) |
| 专题和附录 | [10 用 AI 学习](完整指南/10-用AI学习.md) · [附录：模板、排错、安全清单](完整指南/11-附录.md) |

## 使用指南：想自己看懂

1. 先看 **[快速上手](快速上手.md)**（几页）。
2. 照第 1–4 章做完入门。**第 4 章带 🔒 的三项安全测试全部通过之前，不要让 AI 处理重要文件。**
3. 日常就两句话：开始时说“开工”，结束时说“收工”。
4. 想知道配置齐不齐：运行[体检脚本](完整指南/04-跑起来和验收.md)（4.3.4，可选，未在 Windows 实测；它不能代替验收测试）。
5. 出问题先停下，记下报错（先打码），查[附录](完整指南/11-附录.md)。

**下载包里有什么：** 快速上手和完整指南（PDF，给你看）、AI 入口文件（给 AI）、离线备用包（部署手册和模板，AI 读不到公开库时用）。仓库里的 `AI部署手册/` 是给 AI 看的，章节编号和完整指南一样。

## 反馈

到 [Issues](https://github.com/Denvolatos/ai-workbench-guide/issues) 提。⚠️ **Issues 是公开的**：别贴姓名、邮箱、学号、本机路径、密钥、记忆内容，或带这些信息的截图。

## 版权与许可

指南文字和配图：**CC BY-NC-SA 4.0**（可转发、修改，须署名，不得商用，相同方式共享）。模板和脚本：**MIT-0**（随意用，不要求署名）。与 OpenAI、Anthropic、Google、GitHub 等没有隶属或官方合作关系；部分图片由 AI 工具辅助制作；内容按现状提供。详见 [版权与许可](LICENSE.md)。整理：Denvolatos。
