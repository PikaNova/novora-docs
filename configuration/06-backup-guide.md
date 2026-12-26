# 备份配置向导

这是Novora全量备份系统的配置向导，你可以查看配置向导与流程。

**配置入口** ：系统设置——数据与维护

## 0. Vercel特殊步骤

Vercel需要独立配置 **CRON_SECRET** 与 **Vercel Cron** 

1. **配置自动备份环境变量**：点击**自动备份**，复制生成的密钥
2. 在**Vercel**的Novora项目界面右侧导航栏进入**Environment-variables**
3. 将密钥填入新变量，Key：CRON_SECRET，Value为刚才生成的密钥，保存为Secret
4. 重新部署版本

![备份配置向导-1](\pictures\backup-1.png)

## 1. 配置加密密钥

直接点击“**生成并下载密钥**”按钮，会自动配置密钥并下载，下载的密钥注意保存，若丢失可以在同一界面再次下载

::: tip 注意保存密钥
密钥文件为恢复时必须验证的文件，丢失文件则无法恢复
:::

## 2. 配置Github仓库推送

1. 在 **Github** 创建一个新仓库，名称示例为“**novora-backup**”
   注意仓库权限必须为 **Private**，公开仓库无法使用
2. 进入设置的 **Developer Settings** 创建一个新的 **Fine-grained  tokens**

![备份配置向导-2](\pictures\backup-2.png)

| 字段 | 设置/示例 | 说明 |
| --- | --- | --- |
| Token name | novora-backup | 示例名称 |
| Description | To backup novora datas. | 示例描述 |
| Expiration | 90Days | 推荐大于30天，省得经常更换 |
| Repository access | Only select repositories，并选择你的备份仓库 | 仅授权备份仓库 |
| Permissions | 只添加 Contents，权限改为 Read and write | 只给备份所需权限 |

3. 复制刚生成的 **Token** ，并回到Novora的设置页面填入 **Fine-grained token** 
4. 填写仓库为“**用户名/仓库名称**”
5. 完事后点击测试连接，如无误则可点击自动推送并保存

## 3. 配置邮件附件推送

::: tip 配置前提
需要已经配置好邮件发件功能，若未配置请前往配置
:::

填写需要推送的邮箱地址即可

## 4. 测试与日常备份

全部填写完毕后可测试第一次备份，备份成功即为正常
后续可以来当前界面检查自动备份

---

若出现配置问题请进群反馈