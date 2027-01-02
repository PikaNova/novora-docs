---
title: Novora Updates
description: 通过 GitHub PR 审查 Novora 版本更新，并跟踪 Vercel Preview 和生产部署。
---

# Novora Updates

**先预览，再确认更新。** Novora Updates 帮助独立部署 Novora 的管理员，把官方正式版本合入自己的 GitHub 仓库，在检查 Vercel Preview 后明确确认合并，并跟踪生产部署结果。

::: info 接入进度 · 2027 年 1 月 2 日
独立 GitHub App、Vercel 授权和仓库更新流程的代码已合入主分支。接下来仍需核对实际部署、应用凭据，并完成真实 GitHub/Vercel 更新闭环验收。学校使用前，请确认维护者已部署并开放对应入口；尚未开放时，继续按[日常维护文档](/guide/vercel/09-maintenance)操作。
:::

## 如何完成一次更新

1. 在「设置 → 版本与更新」连接 **Novora Updates GitHub App**，选择自己的部署仓库。
2. 单独连接 **Novora Updates Vercel Integration**，选择与该仓库关联的项目。
3. 准备官方正式 Release 的更新，生成专用更新分支和 Pull Request（PR）。
4. 审查代码差异，打开对应提交的 Preview，验收学校业务。
5. 明确确认合并，再检查生产部署和实际运行版本。

完整操作、权限和停止更新的方法见[使用文档](./guide.md)。

## GitHub 写代码，Vercel 读部署状态

- **GitHub App**：在授权仓库内准备更新分支、创建 PR，并在管理员确认后请求合并。
- **Vercel Integration**：只读核验安装范围、项目关联、生产分支和部署结果，不管理域名、环境变量或主动创建部署。
- **项目原有的 Vercel Git 集成**：收到更新提交或合并后，按项目配置触发 Preview 和生产构建。

Novora Updates 与 [Novora NDNS 域名服务](/integrations/vercel)分别授权。仓库更新不要求申请 NDNS 域名，也不沿用 NDNS 的项目绑定或条款。

## 学校保留更新决定权

自动处理要求学校仓库与官方源保留共同提交历史。冲突、敏感路径或工作流变更需人工处理；服务不强制推送覆盖学校修改，也不绕过仓库保护规则。

准备更新前应备份生产数据，并为 Preview 配置隔离数据库。**PR 已合并、构建成功和生产已生效是三个不同状态**；合并后仍需验收实际业务。代码回退不能代替数据库恢复。

## Vercel 应用申请资料

| 申请字段 | 对应页面或联系方式 |
| --- | --- |
| Website | [Novora Updates 功能介绍](https://docs.novorahub.top/integrations/novora-updates/) |
| Documentation URL | [使用文档](https://docs.novorahub.top/integrations/novora-updates/guide) |
| Support URL | [支持与反馈](https://docs.novorahub.top/integrations/novora-updates/support) |
| Support Email | [novora_service@163.com](mailto:novora_service@163.com) |
| Privacy Policy | [隐私政策](https://docs.novorahub.top/integrations/novora-updates/privacy) |
| EULA | [使用协议 / EULA](https://docs.novorahub.top/integrations/novora-updates/terms) |

提交申请前，维护者应逐一确认以上公开地址可访问，且显示本次文档内容。本地构建完成不等于文档已发布。

服务提供方：**Aonagi**。反馈材料和数据请求请按[支持页面](./support.md)提交。

## English overview

Novora Updates helps administrators review official Novora releases through GitHub pull requests and Vercel previews before explicitly approving a merge. A separately authorized GitHub App performs repository writes. The Vercel integration reads selected-project metadata and deployment status; the project's existing Git integration triggers deployments. Independent authorization and update code have been merged; deployment checks and live end-to-end validation remain before rollout.
