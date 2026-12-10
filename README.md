# 钱多多（QianDuoDuo）PWA · V0.2

个人资产快照记录工具，仅记录资产，人民币 CNY。

## 项目文件
- `index.html`：主程序
- `manifest.json`：PWA 安装信息
- `sw.js`：Service Worker 离线缓存
- `icon-192.png`、`icon-512.png`：应用图标
- `supabase.sql`：云端数据表及 RLS 权限策略

## GitHub Pages 部署
1. 将本目录中的全部文件上传到 GitHub 仓库根目录。
2. 在仓库 Settings → Pages 中选择部署分支及根目录。
3. 等待 GitHub Pages 发布完成，通过 HTTPS 地址访问。
4. iPhone 使用 Safari 打开网址，点分享 → 添加到主屏幕。

## Supabase
当前版本已内置钱多多项目的 Project URL 和 Publishable Key，普通用户不需要填写这两项。网页只使用 Supabase Publishable Key，不包含 Secret 或 service_role key。首次使用时，在设置页输入邮箱和密码注册；完成邮箱验证后登录。登录成功后自动检查云端数据：云端没有记录时上传本机数据；云端有较新记录时下载云端数据；本机数据较新时上传本机数据。之后新增、修改、删除资产记录会自动同步。

## 注意事项
- 自动同步按数据更新时间选择较新版本，不提供多设备并发编辑的逐字段合并；请避免同时在多台设备编辑。
- 更新网页代码后如仍看到旧版，请强制刷新或重新打开 PWA。
- 金额隐藏仅是界面遮挡，不是加密。请保留 JSON 备份。
- 
