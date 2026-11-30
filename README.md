# workbuddy-ai-interview-everyday

每日 AI 面试题（AI Agent 方向）自动归档仓库。

## 目录约定

- `YYYY-MM-DD.md`：当日题目全文，包含【方向】【题目及项目背景】【答案详解】【来源平台】四段结构。

## 每日 GitHub 推送（例行步骤）

每日题目生成并完成四渠道交付后，**必须执行**以下命令把当天 Markdown 提交并推送到本仓库：

```bash
./tools/push_daily.sh            # 缺省提交北京时间当天
./tools/push_daily.sh 2026-11-30 # 或显式指定日期
```

脚本行为：当天 md 不存在则跳过；无变更则跳过；有变更则按提交约定 commit 并 push 到 `main`。

## 提交约定

- 每日仅提交当天新增的 Markdown 文件，不提交 HTML 及其他中间产物；
- 提交信息格式：`docs: 每日AI面试题 YYYY-MM-DD · 方向简称`
  例：`docs: 每日AI面试题 2026-11-26 · AI Infra 大模型高效微调与对齐`

## 来源

题目来自牛客网、掘金、知乎、CSDN、InfoQ、力扣、CodeFun2000、面试鸭、JavaGuide、微信公众号、脉脉等公开平台的面经与题解，每篇文末均附可访问的原始链接。
