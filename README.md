# poteto-prompt

按**土豆姐（Lauren Tan / `@poteto`）**的方法论，把一句简短模糊的需求，一次性翻译为逻辑完整、可直接复制发送的高密度 Prompt。

重点服务**通用工作、产品体验与流程自动化**场景，遵循四条硬性边界：
- **永远一次直出，绝不反问**：有歧义时做鉴别诊断，用条件分支或 `[待确认]` 开关标出。
- **只交付 Prompt，绝不越界执行**：翻译完即止，不替你把原需求做掉。
- **原味精炼去 AI 腔**：跟随输入语言，关键专业术语附英文原词，拒绝角色扮演与步骤八股文。
- **实证与边界优先**：强调真实终态、一手材料、干跑验收、权限红线与事件驱动触发。

## 目录结构

```text
poteto-prompt/
├── SKILL.md                      # 主 Skill 指令（渐进式披露入口）
├── references/
│   ├── poteto-playbook.md        # 四大通用场景打法 + 高杠杆词汇库 + 去 AI 腔清单
│   └── examples.md               # 自动化 / 产品体验 / 竞品分析 3 组完整范例
└── install.ps1                   # Windows PowerShell 一键安装脚本（支持免 Git 远程安装）
```

## Windows 本地一键安装

### 方式一：免 Git，PowerShell 一行直接安装（推荐）

打开 Windows PowerShell，按你使用的工具复制对应命令回车即可：

```powershell
# 安装到 Antigravity 本地全局（~/.gemini/config/skills/poteto-prompt）
irm https://raw.githubusercontent.com/unfinished11/poteto-prompt/main/install.ps1 | iex
```

如需装到其他工具目录（或一次性全装）：

```powershell
# 安装到 Codex 全局（~/.agents/skills/poteto-prompt）
iex "& { $(irm 'https://raw.githubusercontent.com/unfinished11/poteto-prompt/main/install.ps1') } -Target codex"

# 安装到 Claude Code 全局（~/.claude/skills/poteto-prompt）
iex "& { $(irm 'https://raw.githubusercontent.com/unfinished11/poteto-prompt/main/install.ps1') } -Target claude"

# 安装到 Cursor 全局（~/.cursor/skills/poteto-prompt）
iex "& { $(irm 'https://raw.githubusercontent.com/unfinished11/poteto-prompt/main/install.ps1') } -Target cursor"

# 同时安装到 Antigravity + Codex + Claude Code + Cursor
iex "& { $(irm 'https://raw.githubusercontent.com/unfinished11/poteto-prompt/main/install.ps1') } -Target all"

# 安装到当前所在项目的 .agents/skills/poteto-prompt（Antigravity 与 Codex 均自动识别）
iex "& { $(irm 'https://raw.githubusercontent.com/unfinished11/poteto-prompt/main/install.ps1') } -Target project"
```

### 方式二：通过 Git 克隆到技能目录（方便后续 `git pull` 同步更新）

```powershell
# Antigravity 全局
git clone https://github.com/unfinished11/poteto-prompt.git "$HOME\.gemini\config\skills\poteto-prompt"

# Codex 全局（新版 Codex 统一读取 ~/.agents/skills；不要同时再放进 ~/.codex/skills，否则会重复显示）
git clone https://github.com/unfinished11/poteto-prompt.git "$HOME\.agents\skills\poteto-prompt"

# Claude Code 全局
git clone https://github.com/unfinished11/poteto-prompt.git "$HOME\.claude\skills\poteto-prompt"

# Cursor 全局
git clone https://github.com/unfinished11/poteto-prompt.git "$HOME\.cursor\skills\poteto-prompt"
```

## 使用方式

- **Codex CLI / IDE 插件**：输入 `$poteto-prompt <你的一句话需求>`（或输入 `/skills` 选择）
- **ChatGPT 桌面端（Codex）**：在左侧 **Skills** 面板查看，或在对话中输入 `@poteto-prompt <你的一句话需求>`
- **Antigravity / Claude Code / Cursor**：直接说 `用 poteto-prompt 翻译：<你的一句话需求>` 或 `按土豆姐的思路改写：<你的一句话需求>`
