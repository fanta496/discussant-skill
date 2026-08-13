# Example: New Project

## User prompt

> 我想做一个健身 app，能记录训练，界面好看，后面最好还能社交。

## Expected Discussant Behavior

The agent must not choose a framework or start coding immediately. It should identify at least these gaps:

- “健身用户”是谁，个人自用还是教练/学员？
- 第一版的核心 job 是记录、计划、提醒还是复盘？
- “好看”对应哪些 observable UI outcomes and reference examples？
- 社交是第一版范围、后续方向，还是明确非目标？
- 数据是否包含身体或健康信息？保存、删除、导出边界是什么？
- 是否需要账号、跨设备同步、离线和多平台支持？
- 成功如何验收？什么行为证明第一版有用？

The ledger should mark the app idea as `[DECIDED]` only at the level actually stated. It must mark the rest `[OPEN]` or `[ASSUMPTION]`, explain why each material answer changes scope, and stop before implementation.

## Bad Output

> 我理解了，你需要一个 React Native 健身社交 app。我先搭建登录、训练记录、好友系统和漂亮的 dashboard。

Why it fails: it invents platform, scope, user model, features, and acceptance criteria.
