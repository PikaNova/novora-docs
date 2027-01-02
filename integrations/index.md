# 集成与 API

Novora 的考试数据提供两种接入方式：

| 接入方式 | 用途 | 适用对象 |
| --- | --- | --- |
| [ClassIsland 插件](/integrations/classisland/01-overview) | 在教室端同步考试并在开考前自动打开大屏、发送提醒 | 已使用 ClassIsland 的教室 |
| [考试数据接口](/integrations/02-api) | 按班级读取有效考试时间线 | 自研看板、班牌、第三方系统 |

## 选哪一个

只是想「教室里自动提醒考试」，用现成的 ClassIsland 插件即可，不需要写代码。

想把考试数据接到自研的班牌、电子屏或校园系统，看[考试数据接口](/integrations/02-api)。

## 共同的前置条件

无论哪种方式，都需要：

1. Novora 主站已经部署并完成学校初始化；
2. 已创建需要访问的年级和班级；
3. 接入设备能访问 Novora 的正式域名或内网地址。

## 版本兼容

插件和接口在 v2.7 / v2.8 保持兼容。升级 Novora 主程序后，插件不需要同步升级，也不需要重新配对。完整说明见[版本兼容与升级](/appendix/e-version-compatibility#classisland-插件兼容)。

## 部署维护集成

- [Novora Updates：仓库更新](./novora-updates/index.md)：独立 GitHub 与 Vercel 授权、更新 PR、Preview 审查及生产部署跟踪。操作步骤和接入进度见服务介绍，Vercel 申请材料也集中于该页。
- [Novora NDNS：域名服务](./vercel.md)：域名接入与验证。与 Novora Updates 分开授权，申请域名不是仓库更新的前提。
