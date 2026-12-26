# Novora 文档站

这是一套基于 VuePress 2 和 vuepress-theme-hope 的文档站，内容以 Novora **V2.8.5** 为基准，包含：

- **快速开始**：五分钟上手部署 + 部署完的第一个小时 + 开发者入门 + 术语表
- **部署主线**：开始之前 4 篇 + Vercel 云端 9 篇 + 本地/内网 6 篇 + 迁移与网络 3 篇
- **功能使用**：新功能速览 + 功能总览 + 六个模块 + 10 篇操作与专题
- **管理员手册**：4 个角色 + 学期清单 + 主题 + 教室设备运维
- **常见问题**：快问快答 + 5 篇主题 FAQ
- **集成与 API**：ClassIsland 插件 4 篇 + 考试数据接口
- **场景演练**：第一次全校上线 / 考试当天 / 假期与开学
- **更新日志**：V2.6.0 起，并提供 V2.6.0–V2.8.0 历史汇总
- **附录**：故障排查、本地开发、ClassIsland 速查、Functions 区域、版本兼容、错误信息对照表

文档地址 <https://docs.novorahub.top>

**官方问题反馈与部署交流群：`1067566386`**

- [选择部署方式](./guide/00-deploy-paths.md)
- [V2.8.5 更新日志](./changelog/v2.8.5.md)
- [创建 Vercel Deploy Hook 并填写环境变量](./guide/vercel/04-environment.md#创建-deploy-hook正式部署必做)
- [Vercel 日常维护与回滚](./guide/vercel/09-maintenance.md)
- [本地更新与维护](./guide/local/06-maintenance.md)
- [版本兼容与升级](./appendix/e-version-compatibility.md)
- [更新日志](./changelog.md)

## 本地运行

```bash
npm install
npm run docs:dev
```

浏览器打开终端显示的本地地址，VuePress 默认通常为 `http://localhost:8080`。

## 生产构建

```bash
npm run build
```

构建结果位于 `.vuepress/dist`。如需在本地检查生产构建：

```bash
npm run docs:preview
```

## 部署到 Vercel

仓库已包含 `vercel.json`，会固定使用以下配置：

```text
Build Command: npm run build
Output Directory: .vuepress/dist
```

将仓库导入 Vercel 后直接部署即可。如果旧项目部署成功后显示 Vercel 404，请执行：

1. 把本仓库新增的 `vercel.json` 和 `package.json` 提交到 GitHub；
2. 打开 Vercel 项目的 **Settings → Build and Deployment**；
3. 确认 Output Directory 是 `.vuepress/dist`，不是 `dist`；
4. 回到 **Deployments**，对最新提交执行 Redeploy；
5. 重新部署时可取消使用旧 Build Cache。

本地构建完成后会在 `.vuepress/dist` 生成静态站点。

## 文档配置

文档内容位于仓库根目录；站点配置在 `.vuepress/config.ts`，首页布局在 `index.md`。Vercel 部署输出目录由 `vercel.json` 固定为 `.vuepress/dist`。
