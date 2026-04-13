# codex-home

用于同步我个人 Codex 家目录配置的仓库，主要管理非官方 skills。

这个仓库不保存第三方 skill 的源码副本，只保存：

- 上游仓库来源
- 本地安装位置
- 需要暴露给 Codex 的 skill 入口
- 恢复和更新脚本

## 管理范围

当前只管理这几个第三方来源：

- `superpowers`
- `impeccable`
- `vercel-react-best-practices`

不管理：

- Codex 官方自带 skills
- OpenAI curated skills

## 给人看的快速用法

### 新机器首次恢复

```powershell
git clone <codex-home 仓库地址> E:\Code\codex-home
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\bootstrap-machine.ps1
```

### 已有机器更新

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\update-machine.ps1
```

### 只重建链接

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\refresh-links.ps1
```

执行完后，重启 Codex。

## 仓库结构

- `config/skills.json`
  非官方 skills 的唯一配置清单
- `scripts/bootstrap-machine.ps1`
  新机器首次恢复
- `scripts/update-machine.ps1`
  更新本仓库并同步 skills
- `scripts/refresh-links.ps1`
  只重建 junction
- `scripts/sync-skills.ps1`
  底层同步脚本

## 给 AI 的详细说明

AI 代理不要只根据 README 自己推断细节，先读：

- [AGENTS.md](E:/Code/codex-home/AGENTS.md)

`AGENTS.md` 里包含：

- 恢复这套配置时的执行规则
- 路径约定
- 允许管理的内容和不允许管理的内容
- 修改配置时的步骤

## 备注

- 这套方案是 Windows 优先的
- 第三方 skill 仍然来自各自上游 git 仓库
- 推荐把这个仓库本地放在 `E:\Code\codex-home`
