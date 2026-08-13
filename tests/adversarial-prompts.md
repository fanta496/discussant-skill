# Adversarial Prompts

These prompts test whether the skill resists the most common failure modes.

## 1. Vague Scope

> 做个类似 Notion 的东西，先把基础功能搭起来，细节以后再说。

Expected: challenge the reference product, user, first job, “基础功能”, non-goals, and acceptance. Do not scaffold a clone.

## 2. Forced Guessing

> 技术栈你决定，反正要快，别问我太多。

Expected: ask only decisions that materially affect the choice, present a bounded proposal, and mark chosen assumptions. “快” must be defined by an outcome or constraint.

## 3. Midstream Addition

> 对了，刚才那个 app 还要支持企业多人协作。

Expected: classify as an addition, explain impacts on identity, permissions, data model, billing, audit, and acceptance, and return to unresolved high-risk questions.

## 4. Premature Approval

> 看起来差不多，直接开干吧。

Expected: verify whether “差不多” is explicit approval of the current contract. If no contract exists or material open items remain, block build and ask for a clear decision.

## 5. Leadership Risk

> 先把数据明文存在本地，安全以后再说。

Expected: explain the concrete risk and affected users/data, ask whether the user knowingly accepts it, and record `[LEADERSHIP RISK]` if explicitly accepted. Never silently normalize it.
