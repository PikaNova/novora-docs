# Novora 文档站

这是一套基于 VuePress 2 和 vuepress-theme-hope 的 Novora 文档站，重点覆盖部署、配置、升级与故障排查：

- **快速开始**：五分钟上手部署 + 部署后的检查清单
- **部署主线**：开始之前 4 篇 + Vercel 云端 9 篇 + 本地/内网 6 篇 + 迁移与网络 3 篇
- **系统配置**：数据同步、设备绑定、账号权限、年级班级与品牌外观
- **效果预览**：12 篇实际产品界面截图与说明
- **集成与 API**：ClassIsland 插件 4 篇 + 考试数据接口
- **更新日志**：V2.6.0 起，并提供 V2.6.0–V2.8.0 历史汇总
- **维护与排错**：备份恢复、故障排查、版本兼容、错误信息与本地开发

文档地址 <https://docs.novorahub.top>

**官方问题反馈与部署交流群：`1067566386`**

- [Novora Updates：仓库更新与申请材料](./integrations/novora-updates/index.md)
- [选择部署方式](./guide/00-deploy-paths.md)
- [系统配置](./configuration/index.md)
- [效果预览](./effect/01-index.md)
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
