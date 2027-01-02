---
title: Novora Updates 使用文档
description: 独立 GitHub 与 Vercel 授权、更新 PR、Preview 检查和生产部署跟踪。
---

# Novora Updates 使用文档

::: info 当前尚未开放独立接入
更新日期：2027 年 1 月 2 日。本指南描述独立应用接入完成后的流程。目前仍需完成独立 Vercel 授权和项目绑定改造及真实平台联调；旧版本中要求先到 NDNS 绑定项目的入口不属于这里描述的独立流程。请勿为使用本功能而先申请 NDNS 域名。
:::

## 1. 更新前准备

- 确认你有权管理学校的 Novora、目标 GitHub 仓库和 Vercel 项目。
- 仓库保留官方共同提交历史，Vercel 项目已通过原生 Git 集成连接该仓库，并明确配置生产分支。
- 备份生产数据库和必要配置，确认恢复方式。代码回退不会撤销数据库迁移。
- 为 Preview 配置隔离测试数据库及测试服务凭据，避免构建、迁移、定时任务或邮件影响生产。
- 仓库允许更新方案使用的 merge commit；保护分支、审批和检查条件由 GitHub 执行。

## 2. 分别连接 GitHub 和 Vercel

独立入口开放后，在「设置 → 版本与更新 → GitHub 仓库更新」分别完成两次授权：

1. 安装或授权 GitHub App，仅选择要更新的仓库。
2. 点击连接 Vercel，确认应用名称为 **Novora Updates**，选择目标团队和项目。
3. 返回 Novora，核对仓库、项目和实际生产分支。仓库与项目的 Git 关联不一致时，不继续准备更新。

不向页面粘贴个人 Access Token、数据库密码或 Vercel Client Secret。应用凭据由中央服务维护者配置，学校无需申请自己的 Integration。

### Vercel 申请权限

| 资源 | 权限 | 用途 |
| --- | --- | --- |
| Integration Configuration | Read | 安装状态、团队归属与授权项目范围 |
| Projects | Read | 项目、Git 仓库关联与生产分支 |
| Deployments | Read | 与更新提交对应的 Preview 和生产部署信息 |

不申请域名、环境变量、项目写入或部署写入权限。Deployments 是资源组级读取权限，涵盖范围可能大于本服务实际调用的状态接口；本流程不主动采集构建或运行日志。权限范围依据 [Vercel API Integration 文档](https://vercel.com/docs/integrations/create-integration/vercel-api-integrations)。

GitHub App 单独申请目标仓库的 Contents 和 Pull requests 写权限及必要的仓库元数据读取能力，用于创建更新提交和 PR；Vercel 授权不赋予 GitHub 合并权限。

## 3. 准备更新 PR

核对当前版本、官方目标版本、仓库、生产分支和基线提交，确认 Preview 已隔离后，再准备更新。系统固定该次更新的官方 Release 和提交，在后台进行三方合并，生成专用更新分支与 PR，不直接推送生产分支。

没有共同历史、合并冲突、敏感文件或工作流变更时，自动处理会停止。请在 GitHub 检查差异并人工处理，不要通过反复准备任务来绕开阻断。

## 4. 检查 Preview，再确认合并

- 打开 PR 审查完整差异，再打开与当前更新提交对应的 Preview。
- 验证登录、考试展示、同步等实际使用流程，确认数据库和外部服务仍为测试环境。
- 满足仓库检查和审批要求后，回到 Novora 明确确认合并。

生产分支基线、PR 提交或项目绑定改变时需要重新核验；旧 Preview 不能代替新提交的验证。合并不绕过保护规则，不支持的合并队列或线性历史要求应按仓库流程人工处理。

## 5. 跟踪生产结果

PR 合并后，由 Vercel 项目已有的 Git 集成触发生产部署。分别核对合并结果和生产部署状态；即使平台报告 READY，管理员仍应完成学校业务验收。部署没有触发时，先检查 Vercel Git 集成、提交作者资格和项目规则。

生产失败时，按[维护与回滚文档](/guide/vercel/09-maintenance)处理；涉及数据库结构变化时应使用对应备份和恢复方案。

## 6. 结束任务或撤销授权

结束本地更新任务不会自动删除远程分支、关闭 PR 或撤销已经发生的合并；需要在 GitHub 中单独处理远程内容。已存在的 PR 仍可能被有权限的人合并，不能把结束任务当成回滚。

可在 Vercel 中移除 Novora Updates 的安装，在 GitHub 中调整或撤销对应 App 的仓库访问。需要删除服务端关联信息时，通过[支持入口](./support.md)联系维护者。NDNS 是另一套服务，撤销它不能替代撤销 Novora Updates。

[服务介绍](./index.md) · [隐私政策](./privacy.md) · [使用协议](./terms.md)
