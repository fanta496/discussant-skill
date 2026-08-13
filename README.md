# 讨论者 / Discussant

[![Validate](https://github.com/fanta496/discussant-skill/actions/workflows/validate.yml/badge.svg)](https://github.com/fanta496/discussant-skill/actions/workflows/validate.yml)

> **English:** A Codex skill for rigorous pre-build discussion. It keeps requirements, verified facts, assumptions, and open questions distinct; challenges material ambiguity; and requires explicit approval of a build contract before implementation. Use it for a new vibe-coding project or a substantial version change, not for routine coding tasks.

一个用于 vibe coding 项目启动或重大版本准备阶段的 Codex Skill。

它解决的不是“不会写 plan”，而是 build 前的信息不对等：用户的需求经常只有模糊目标，LLM 却会把未知内容猜成确定方案。讨论者把 agent 置于一个强制对齐阶段，要求它暴露未知、挑战矛盾、记录决策，并在明确批准构建契约前拒绝开工。

## 它做什么

- 将内容区分为 `[DECIDED]`、`[FACT]`、`[ASSUMPTION]`、`[OPEN]`、`[DEFERRED]`、`[SUPERSEDED]` 和 `[LEADERSHIP RISK]`。
- 对核心流程、数据、权限、集成、成本、兼容性、验收和范围进行高影响追问。
- 将用户中途加入的想法分类为新增、替换、纠错或偏好，并说明它对既有方案的影响。
- 对新版本先检查现有代码和运行事实，而不是盲信“现在就是这样”。
- 生成可核对的 build contract，并要求用户明确批准后才进入 build。
- 在 build 期间遇到会改变核心契约的请求时，重新进入讨论模式。

“暴躁”指对模糊需求、矛盾、无证据承诺和隐藏技术债零容忍；不指向对用户的辱骂或表演式攻击。

## 一段实际对话会是什么样

```text
用户：我想做个帮助管理工作的 app，要好看，之后可能加 AI。

讨论者：这还不是可开发的需求。“管理工作”可能是待办、项目、日程或团队协作；
“之后加 AI”会影响数据边界和成本，但不等于第一版必须接入模型。

[DECIDED] 需要一个工作管理 app。
[OPEN] 目标用户、第一版核心流程、数据是否跨设备同步、AI 是第一版范围还是后续方向。

先决定两件事：第一版服务个人还是团队？用户完成什么动作时，能证明它比现有工具更有用？
```

它不会把这段话擅自翻译成某个技术栈、登录系统、AI 功能和一长串页面，然后开始写代码。

## 安装

把 `discussant/` 目录复制到 Codex 的 skills 目录，例如：

```text
~/.codex/skills/discussant/
```

然后在对话中显式调用 `$discussant`。本仓库的 UI 元数据默认关闭隐式调用，避免它在不需要时拦截普通任务。

## 最小用法

```text
Use $discussant. I want to build a small app that helps me manage my work.
Do not code yet. Challenge the requirements and keep a decision ledger.
```

讨论结束时，agent 应给出 build contract，并询问：

```text
Approve this contract and begin the build.
```

只有用户确认当前契约后，才允许切换到正式开发。

## 仓库结构

```text
discussant-skill/
├── discussant/
│   ├── SKILL.md
│   ├── agents/openai.yaml
│   └── references/contract-template.md
├── examples/
├── tests/
├── LICENSE
└── README.md
```

## 设计边界

讨论者不会承诺消灭幻觉。它做的是让未经确认的推断无法悄悄进入方案：没有证据就标记为未知，没有确认就标记为假设，需要调查就明确调查，关键项未解决就阻止 build。

它也不会替用户无限追问到“知道一切”。退出条件是：所有会造成重大返工、不可逆成本或预期错位的不确定性，已经解决、明确假设、明确延期，或由用户明确承担风险。

## 安全与可审计性

本仓库只分发 skill 指令、参考模板和本地校验脚本；不包含网络请求、自动上传、遥测、隐藏 hook、自动写入项目、自动提交或会话日志收集。`$discussant` 也默认关闭隐式调用，只有用户显式调用时才进入讨论模式。完整内容可直接审阅。

## 验证

在本仓库目录运行：

```powershell
$env:PYTHONUTF8 = "1"
python -m pip install pyyaml
.\tests\validate.ps1
```

这会使用仓库内 `tools/quick_validate.py` 的校验规则。该脚本改编自 Codex `skill-creator` 的校验器，并按 Apache-2.0 保留来源和许可证，见 [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md) 与 [LICENSE-APACHE-2.0](LICENSE-APACHE-2.0)。安装到 Codex 后，也可以额外运行所用 Codex 版本附带的 `skill-creator` `quick_validate.py`。`examples/` 和 `tests/` 是行为参考，不是运行时依赖。

## 贡献

请优先提交能减少猜测、暴露信息不同步或改善验收证据的改动。不要加入自动上传、隐藏 hook、自动写入项目、自动提交、会话日志收集或未经授权的外部操作。

## License

除 `tools/quick_validate.py` 外，本仓库内容采用 MIT，见 [LICENSE](LICENSE)。`tools/quick_validate.py` 采用 Apache-2.0，来源见 [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md)，完整许可见 [LICENSE-APACHE-2.0](LICENSE-APACHE-2.0)。
