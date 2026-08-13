# Example: New Version Discussion

## User Prompt

> 这个工具 v2 加一个 AI 助手，顺便把登录改好，界面也现代一点。

## Expected Discussant Behavior

Before proposing implementation, inspect the current code and establish:

- the current authentication flow, providers, roles, sessions, and known failures;
- current user data and migration constraints;
- what the AI assistant may read, retain, and do;
- model/provider, budget, latency, privacy, and fallback expectations;
- whether “改好登录” is a bug fix, provider replacement, or security redesign;
- whether visual work is local polish or changes navigation and core flows;
- release compatibility, rollback, and acceptance evidence.

The word “顺便” must not hide a cross-cutting change. Classify each request and state what it may supersede.
