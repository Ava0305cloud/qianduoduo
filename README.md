# 钱多多（QianDuoDuo）PWA · V0.1

个人资产快照记录工具。仅记录资产，人民币 CNY。数据先保存在浏览器 IndexedDB；配置 Supabase 后可手动进行云端上传/下载。

## 项目文件

- `index.html`：应用主页面
- `manifest.json`：PWA 安装信息
- `sw.js`：Service Worker 离线缓存
- `icon-192.png`、`icon-512.png`：应用图标
- `supabase.sql`：云端数据表及 RLS 权限策略

## GitHub Pages 部署

1. 将本目录中的全部文件和图片上传到 GitHub 仓库根目录（不要只上传 `index.html`）。
2. 在仓库 Settings → Pages 中选择部署分支及根目录并保存。
3. 等待 GitHub Pages 发布完成，通过 HTTPS 地址访问。
4. iPhone 使用 Safari 打开网址，点分享 → 添加到主屏幕。

PWA 安装及 Service Worker 离线缓存需要 HTTPS（localhost 开发环境除外）。首次联网打开应用后，浏览器会缓存应用外壳；资产数据保存在该浏览器的 IndexedDB 中。

## Supabase 云端配置

1. 创建一个独立的 Supabase 项目。
2. 打开 SQL Editor，执行 `supabase.sql` 全部内容。
3. 在 Supabase Project Settings → API 中复制 Project URL 和 publishable/anon key。
4. 在钱多多「设置 → 云端同步」中填写 URL、key、邮箱和密码，注册或登录。
5. 首次登录后，明确选择「上传本地数据」或「下载云端数据」。上传会以本机数据覆盖该账号云端数据；下载会以云端数据覆盖本机数据。请先备份，避免覆盖需要保留的数据。

## 重要说明与当前限制

- 本版本的云同步是手动单向覆盖，不是实时双向合并；不要在多台设备同时编辑后分别上传。
- 当前登录会话仅保存在页面内存中，刷新页面后需要重新登录。
- 本地 IndexedDB 数据不会自动跨浏览器或跨设备同步。
- 金额隐藏只是界面遮挡，不是加密。请勿在公用设备保存敏感数据。
- 正式使用前请先用测试账号验证注册、登录、上传、下载和 RLS 隔离；不要把 Supabase `service_role` key 放进网页，只使用 publishable/anon key。
- 当前版本未实现自动冲突解决、自动定时同步或多币种。
