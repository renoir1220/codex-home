# codex-home

用于同步我个人 Codex 家目录配置的仓库，主要管理非官方 skills。

这个仓库的目标不是保存第三方 skill 的副本，而是保存“如何安装、如何更新、如何挂载”的规则。真正的第三方 skill 内容仍然来自各自上游仓库，通过 `git clone` / `git pull` 获取。

## 给 AI 的说明

如果你是一个 AI 代理，正在帮我在新电脑或现有电脑上恢复这套配置，请按下面规则执行：

1. 把这个仓库视为非官方 Codex skills 的唯一配置来源。
2. 不要在这里管理 Codex 官方自带 skills。
3. 不要在这里管理 OpenAI curated skills。
4. 不要把第三方 skill 内容复制进这个仓库。
5. 每个第三方 skill 包都应保留为独立的上游 git 仓库。
6. 通过 Windows junction 暴露 skill 目录，不要复制文件夹。
7. 优先执行 `scripts/` 下的包装脚本，不要手动拼接安装步骤。
8. 如果要修改这套配置，先改 `config/skills.json`，再运行脚本验证，最后提交这个仓库。

当前只管理这几个第三方来源：

- `superpowers`，来源 `obra/superpowers`
- `impeccable`，来源 `pbakaus/impeccable`
- `vercel-react-best-practices`，来源 `koesnuj/vercel-react-best-practices`

## 一句话用法

新机器首次恢复：

```powershell
git clone <codex-home 仓库地址> E:\Code\codex-home
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\bootstrap-machine.ps1
```

已有机器日常更新：

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\update-machine.ps1
```

只重建 junction：

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\refresh-links.ps1
```

执行完后，重启 Codex。

## 仓库职责

这个仓库只保存以下内容：

- 上游 skill 仓库地址
- 本地 clone 目标目录
- 哪些目录需要暴露给 Codex
- 恢复、更新、重建链接的脚本

这个仓库不保存以下内容：

- 第三方 skill 源码副本
- Codex 官方 skills
- OpenAI curated skills

## 当前管理的内容

### 上游仓库

- `https://github.com/obra/superpowers.git`
- `https://github.com/pbakaus/impeccable.git`
- `https://github.com/koesnuj/vercel-react-best-practices.git`

### 主要脚本

- `scripts/bootstrap-machine.ps1`
  用于新机器首次恢复
- `scripts/update-machine.ps1`
  用于已有机器更新此仓库并同步 skills
- `scripts/refresh-links.ps1`
  只重建 managed junction
- `scripts/sync-skills.ps1`
  底层同步脚本，通常不直接调用

### 配置文件

- `config/skills.json`
  这是技能配置的唯一清单

## 路径约定

为了让这份说明能跨机器使用，README 里不写你当前电脑的用户绝对路径快照，而使用变量表达。

### 推荐约定

- `codex-home` 仓库本地路径：
  `E:\Code\codex-home`
  这只是推荐路径，不是强制要求

- 用户家目录：
  `%USERPROFILE%`

- Codex 主目录：
  `%USERPROFILE%\.codex`

- agents skills 目录：
  `%USERPROFILE%\.agents\skills`

### 当前这套配置的逻辑布局

#### 仓库 checkout 位置

- `superpowers`：
  `%USERPROFILE%\.codex\superpowers`
- `impeccable`：
  `%USERPROFILE%\.codex\vendor\impeccable`
- `vercel-react-best-practices`：
  `%USERPROFILE%\.codex\skills\vercel-react-best-practices`

#### 暴露给 Codex 的 junction

- `%USERPROFILE%\.agents\skills\superpowers`
  ->
  `%USERPROFILE%\.codex\superpowers\skills`

- `%USERPROFILE%\.codex\skills\impeccable`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\impeccable`

- `%USERPROFILE%\.codex\skills\shape`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\shape`

- `%USERPROFILE%\.codex\skills\layout`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\layout`

- `%USERPROFILE%\.codex\skills\adapt`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\adapt`

- `%USERPROFILE%\.codex\skills\animate`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\animate`

- `%USERPROFILE%\.codex\skills\audit`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\audit`

- `%USERPROFILE%\.codex\skills\bolder`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\bolder`

- `%USERPROFILE%\.codex\skills\clarify`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\clarify`

- `%USERPROFILE%\.codex\skills\colorize`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\colorize`

- `%USERPROFILE%\.codex\skills\critique`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\critique`

- `%USERPROFILE%\.codex\skills\delight`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\delight`

- `%USERPROFILE%\.codex\skills\distill`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\distill`

- `%USERPROFILE%\.codex\skills\harden`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\harden`

- `%USERPROFILE%\.codex\skills\optimize`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\optimize`

- `%USERPROFILE%\.codex\skills\overdrive`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\overdrive`

- `%USERPROFILE%\.codex\skills\polish`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\polish`

- `%USERPROFILE%\.codex\skills\quieter`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\quieter`

- `%USERPROFILE%\.codex\skills\typeset`
  ->
  `%USERPROFILE%\.codex\vendor\impeccable\.codex\skills\typeset`

## 新机器恢复流程

### 前提

- Windows
- `git` 在 PATH 中可用
- Codex 至少启动过一次，确保 `%USERPROFILE%\.codex` 已存在

### 推荐步骤

```powershell
git clone <codex-home 仓库地址> E:\Code\codex-home
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\bootstrap-machine.ps1
```

然后重启 Codex。

## 已有机器更新流程

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\update-machine.ps1
```

如果只是 skill 链接失效，执行：

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\refresh-links.ps1
```

## 修改这套配置时的规则

如果以后要增删 skills：

1. 先改 `config/skills.json`
2. 运行相应脚本验证
3. 确认 Codex 能正常发现目标 skills
4. 提交并推送本仓库

新增 skill 包时优先遵循这些原则：

- 上游仓库独立 clone
- 通过 junction 暴露给 Codex
- 不把第三方 skill 内容复制进 `codex-home`
- 除非没有替代方案，否则不要手改上游 skill 文件

## 备注

- 这套方案是 Windows 优先的，依赖 `mklink /J`
- `scripts/sync-skills.ps1` 会把它管理的目标路径视为“本仓库接管”，必要时会删除并重建
- 脚本设计目标是遇到 `git` 或 link 错误时尽早失败
- 每次同步完成后，最好重启 Codex 以刷新 skill 发现结果

## 发布本仓库

如果以后需要手动提交：

```powershell
git -C E:\Code\codex-home add .
git -C E:\Code\codex-home commit -m "Update codex-home"
git -C E:\Code\codex-home push
```
