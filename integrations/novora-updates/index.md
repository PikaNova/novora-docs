---
title: Novora Updates
description: 通过 GitHub PR 审查 Novora 版本更新，并跟踪 Vercel Preview 和生产部署。
---

# Novora Updates

**先预览，再确认更新。** Novora Updates 帮助独立部署 Novora 的管理员，把官方稳定版本合入自己的 GitHub 仓库，在检查 Vercel Preview 后明确确认合并，并查看实际生产部署结果。

::: info 接入状态 · 2027 年 1 月 2 日
Novora Updates 的独立 Vercel Integration 正在申请与接入中，尚未开放独立授权使用。仓库更新的基础代码已实现；独立授权改造及真实 GitHub/Vercel 联调仍待完成。本页介绍申请中的服务范围，文档发布不表示该集成已经获批或可用。
:::

## 一条可审查的更新路径

1. 在「版本与更新」连接 GitHub App，选择自己的部署仓库。
2. 通过 **Novora Updates** 单独连接 Vercel，选择与该仓库关联的项目。
3. 准备官方稳定版更新，生成专用更新分支和 Pull Request（PR）。
4. 检查代码差异、Vercel Preview 和自己的业务流程。
5. 明确确认后合并 PR，由项目已有的 Vercel Git 集成触发生产部署。

上面是独立接入完成后的使用路径；开放前请继续按现有[维护文档](/guide/vercel/09-maintenance)操作。

## 与 NDNS 分开授权

Novora Updates 不提供域名服务，不要求申请 NDNS 域名，也不要求通过 NDNS 绑定 Vercel。原 [Novora NDNS](/integrations/vercel) 是另一项服务，其授权和条款不会自动替代本服务的授权。

- **GitHub App**：在授权仓库内准备更新分支、创建 PR，并在管理员确认后请求合并。
- **Vercel Integration**：只读核验安装范围、项目关联、生产分支和部署结果。
- **Vercel Git 集成**：按项目自身配置触发 Preview 和生产构建；Novora Updates 不申请部署写入权限。

## 更新前保留控制权

自动合并要求仓库保留与官方源的共同提交历史。冲突、敏感路径或工作流变化需要人工处理；系统不通过强制推送覆盖学校修改，也不绕过仓库保护规则。Preview 应使用隔离测试数据库，更新前应完成生产备份。PR 已合并和生产已上线分别显示，代码回退不能代替数据库恢复。

## 文档与联系

- [使用文档](./guide.md)：前置条件、授权范围、更新步骤和停用方式。
- [支持与反馈](./support.md)：问题报告、授权撤销和数据请求。
- [隐私政策](./privacy.md)：仓库内容、授权信息和部署数据如何处理。
- [使用协议 / EULA](./terms.md)：服务范围、操作授权和用户责任。

服务提供方：**Aonagi**。支持邮箱：[novora_service@163.com](mailto:novora_service@163.com)。

### English overview

Novora Updates helps administrators review official Novora updates through GitHub pull requests and Vercel previews before explicitly approving a merge. A separately authorized GitHub App performs repository writes. The proposed Vercel integration reads selected-project metadata and deployment status; it does not manage domains or environment variables. Independent integration onboarding and live end-to-end validation are in progress.
