# 同步提醒钩子：只提醒，不拉取、不提交、不推送。不联网。
# 放在工作区 .codex/hooks/sync_hint.py
import json
import subprocess
import sys


def git(*args):
    r = subprocess.run(["git", *args], capture_output=True, text=True,
                       encoding="utf-8", errors="replace")
    return r.returncode, r.stdout.strip()


def sync_state():
    parts = []
    code, out = git("status", "--porcelain")
    if code != 0:
        return ""
    if out:
        parts.append(f"{len(out.splitlines())} 项改动没提交")
    code, ahead = git("rev-list", "--count", "@{u}..HEAD")
    if code != 0:
        parts.append("当前分支没有对应的远程分支，无法判断是否已推送")
    elif ahead != "0":
        parts.append(f"{ahead} 个提交没推送")
    return "，".join(parts)


try:
    event = json.load(sys.stdin).get("hook_event_name")
except Exception:
    event = None

state = sync_state()
result = {}
if event == "SessionStart":
    note = "开工前请先读记忆索引和相关日志，并检查 git status。"
    if state:
        note += f"当前仓库：{state}。请在开场告诉用户。"
    result = {"hookSpecificOutput": {"hookEventName": "SessionStart",
                                     "additionalContext": note}}
elif event == "Stop" and state:
    result = {"systemMessage": f"换设备前注意：{state}。"}

# 默认的 json.dumps 把中文转成 ASCII，避免控制台编码问题
print(json.dumps(result))
