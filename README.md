# codex-home

这是我用来同步个人 Codex skills 配置的仓库。

这里记录我常用的第三方 skills 来源、安装位置和同步脚本，方便在新电脑上快速恢复同一套环境。

## 当前收录

- `superpowers`
- `impeccable`
- `vercel-react-best-practices`

## 快速用法

### 新电脑首次恢复

```powershell
git clone https://github.com/renoir1220/codex-home.git E:\Code\codex-home
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\bootstrap-machine.ps1
```

### 日常更新

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\update-machine.ps1
```

### 只重建链接

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\refresh-links.ps1
```

执行完后，重启 Codex。

如果仓库不放在 `E:\Code\codex-home`，把上面的路径换成你自己的即可。

## 仓库结构

- `config/skills.json`：这套配置的清单
- `scripts/`：恢复、更新、重建链接的脚本
- `AGENTS.md`：给 AI 代理看的详细说明

## 给 AI 代理

如果你是 AI 代理，不要只看 README 就开始改动，先读 [AGENTS.md](E:/Code/codex-home/AGENTS.md)。
