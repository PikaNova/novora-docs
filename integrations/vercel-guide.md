---
title: 使用 Novora NDNS
description: 连接 Vercel Integration、绑定 Project 并查看 Novora 部署状态。
---

# 使用 Novora NDNS

Novora NDNS 通过 Vercel Integration 连接学校自己的 Vercel Project。授权和项目选择都从 Novora 发起。

## 开始之前

你需要：

- 一个已经部署并可以访问的 Novora 实例；
- Novora 管理员权限；
- 一个可以管理目标 Vercel Project 的账号；
- 已确认需要绑定的 Vercel Team 和 Project。

## 连接 Vercel

1. 打开 Novora，进入 **设置 → NDNS**。
2. 点击 **连接 Vercel Integration**。
3. 在 Vercel 页面登录，并选择允许访问的账号、团队或项目。
4. 按页面提示完成授权。
5. 返回 Novora，刷新 NDNS 页面，确认状态显示为“已连接”。

不要手动打开旧的回调地址。授权失败后，从 Novora 重新点击“连接 Vercel Integration”。

## 绑定 Project

1. 在 NDNS 页面刷新项目列表。
2. 选择目标 Vercel Project。
3. 确认项目名称和所属 Team 正确。
4. 点击绑定并等待结果。

绑定完成后，Novora 会保存项目关联，用于后续的域名接入和部署状态查询。

## 查看部署与域名状态

在 NDNS 页面可以查看与当前 Project 相关的：

- 最近部署状态；
- 构建事件；
- 域名绑定和验证状态；
- HTTPS 接入结果；
- 失败原因和可重试操作。

Vercel API、DNS 传播和证书签发存在外部等待时间。页面显示“已提交”不代表域名已经可以访问，请以最终验证结果为准。

## 撤销授权

如需停止连接，可以在 Vercel 账号设置中撤销 Novora NDNS 的授权。撤销后，Novora 将无法继续读取该授权范围内的项目和部署信息。

如需重新连接，请回到 Novora 的 NDNS 页面重新发起授权。

## 常见问题

### 看不到目标 Project

检查授权时是否选择了正确的 Vercel Team，以及是否把目标 Project 包含在授权范围内。

### 授权失败

不要重复使用旧的授权链接。回到 Novora，重新点击“连接 Vercel Integration”。

### 已连接但无法绑定

确认当前账号拥有目标 Project 的管理权限，并检查该 Project 是否仍在已授权的 Team 中。

### 域名还不能访问

先检查 Vercel 域名验证、DNS 记录、HTTPS 状态和 DNS 传播情况。必要时等待一段时间后刷新状态。

## 支持

反馈问题时，请提供错误码、发生阶段、时间和脱敏后的页面路径。不要发送 Cookie、Authorization、Access Token、Client Secret 或完整的环境变量。

- [Novora 官方部署文档首页](/)
- 支持邮箱：`novora_service@163.com`
- 官方部署与问题反馈群：`1067566386`
