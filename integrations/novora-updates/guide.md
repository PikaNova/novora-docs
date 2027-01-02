---
title: Novora Updates 使用文档
description: 从双授权、准备更新 PR 到 Preview 验收、确认合并和生产部署跟踪。
---

# Novora Updates 使用文档

本指南适用于通过 GitHub 仓库部署到 Vercel 的学校。使用前先查看[接入进度](./index.md)；入口位于「设置 → 版本与更新」。本地部署请使用[本地更新与维护](/guide/local/06-maintenance)。

## 1. 备份数据，隔离 Preview

- 确认你有权管理学校的 Novora、目标 GitHub 仓库和 Vercel 项目。
- 学校仓库与官方源保留共同提交历史；Vercel 项目已通过原生 Git 集成连接该仓库，并明确配置生产分支。
- 备份生产数据库和必要配置，确认恢复方式。代码回退不会撤销数据库迁移。
- 为 Preview 配置隔离测试数据库及测试服务凭据，避免构建、迁移、定时任务或邮件影响生产。页面中的隔离确认是管理员声明，服务不会读取或验证数据库凭据。
- 仓库允许更新方案使用的 merge commit；保护分支、审批和检查条件由 GitHub 执行。

## 2. 分别授权 GitHub 和 Vercel

1. 在「版本与更新」连接 **Novora Updates GitHub App**，仅授权需要维护的仓库，再选择该仓库作为更新目标。旧 GitHub App 安装不会自动转移。
2. 连接 **Novora Updates Vercel Integration**，完成平台授权后返回页面刷新，再选择部署项目。
3. 核对仓库、项目和实际生产分支。仓库与项目的 Git 关联不一致时，先修正绑定，不继续准备更新。

两次授权互相独立，不需要先申请 NDNS 域名或绑定 NDNS Vercel 项目。不要向页面粘贴个人 Access Token、数据库密码或 Client Secret；应用凭据由中央服务维护者配置，学校无需申请自己的 Integration。

### 两个平台分别获得哪些权限

| 应用与资源 | 权限 | 用途 |
| --- | --- | --- |
| GitHub · Contents | Read / Write | 读取共同历史，准备并推送更新分支 |
| GitHub · Pull requests | Read / Write | 创建和核验 PR，发起明确确认后的合并 |
| GitHub · Metadata | Read | 核验授权仓库信息 |
| Vercel · Integration Configuration | Read | 核验安装状态、团队归属与授权范围 |
| Vercel · Projects | Read | 读取项目、Git 关联与生产分支 |
| Vercel · Deployments | Read | 核对当前更新的 Preview 和生产部署 |

Vercel 不申请域名、环境变量、项目写入或部署写入权限。Deployments 是资源组级读取权限，涵盖范围可能大于实际调用的状态接口；本流程不主动采集构建或运行日志。权限范围依据 [Vercel API Integration 文档](https://vercel.com/docs/integrations/create-integration/vercel-api-integrations)。

## 3. 准备官方正式版的更新 PR

刷新连接和版本，核对官方目标版本、仓库、生产分支与基线提交。确认 Preview 已隔离后，点击「准备更新 PR」。

服务只选择官方正式 Release，不追随开发分支。该次任务固定 Release 和提交，在后台进行三方合并，保留不冲突的学校定制，生成专用更新分支与 PR，不直接推送生产分支。

没有共同历史、合并冲突、敏感文件或工作流变更时，自动处理会停止。请在 GitHub 检查差异并人工处理，不要反复准备任务来绕开阻断。

## 4. 验收当前提交的 Preview，再确认合并

1. 打开 PR 审查完整差异，确认学校定制和必要配置未被意外改变。
2. 打开与本次 PR head 提交对应的 Preview，检查登录、考试展示、同步和数据保存等实际流程，确认使用隔离资源。
3. 满足仓库必需检查和审批要求后，回到 Novora 点击「确认更新并部署」，核对目标版本和生产分支，再明确确认。

Preview 未就绪、查询失败或状态过期时，不应继续确认。生产基线、PR 提交或项目绑定改变后，旧 Preview 不能代替新提交的核验；按页面提示重新准备与预览。

合并不绕过仓库保护规则。不支持的合并队列或线性历史要求，需按仓库流程人工处理。

## 5. 确认生产已生效，再验收业务

PR 合并后，由项目已有的 Vercel Git 集成触发生产部署。依次确认：

- **PR 已合并**：更新代码进入目标生产分支。
- **构建成功（READY）**：对应部署构建完成。
- **当前生产已生效（live）**：项目生产入口已切换到本次合并结果对应的部署。

随后打开学校生产地址，刷新实际运行版本，检查登录、数据读取、保存和主要业务。生产失败时，按[维护与回滚文档](/guide/vercel/09-maintenance)处理；涉及数据库结构变化时使用对应备份与恢复方案。

### 遇到阻断时先检查什么

| 现象 | 下一步 |
| --- | --- |
| 找不到仓库或项目 | 核对新应用的授权范围、当前用户仓库写权限和项目 Git 关联 |
| 更新准备被阻断 | 查看错误码和 PR 差异，人工处理冲突、共同历史或敏感路径问题 |
| Preview 或生产部署未触发 | 检查 Vercel Git 集成、提交作者资格和项目规则 |
| PR 已合并但运行版本没变 | 核对生产 Deployment、当前 production target 和实际访问地址 |

仍无法处理时，按[支持页面](./support.md)提供最少必要的脱敏信息。

## 6. 结束任务、断开连接或撤销授权

- **结束本次更新**：停止 Novora 对该任务的后续合并，不删除远程分支、不关闭 PR，也不撤销已发生的合并。远程内容需在 GitHub 单独处理。
- **断开更新连接**：停用 Novora 中的 Vercel 更新连接，不等于卸载平台应用；重新授权或更换项目后不能沿用旧任务，请先结束再准备。
- **撤销平台权限**：在 Vercel 移除 Novora Updates 安装，在 GitHub 调整或撤销 Novora Updates App 的仓库访问。NDNS 是另一套授权，不能代替这里的撤权。

需要删除中央服务中的关联或任务信息时，联系[支持与反馈](./support.md)，保存与删除范围见[隐私政策](./privacy.md)。

「重新部署现有代码」使用 Deploy Hook 重新构建当前仓库内容，不会同步官方新版代码，也不能替代上述更新流程。

[服务介绍与申请资料](./index.md) · [支持与反馈](./support.md) · [隐私政策](./privacy.md) · [使用协议 / EULA](./terms.md)
