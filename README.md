# 钱多多（QianDuoDuo）PWA · V0.2

个人资产快照记录工具，仅记录资产，人民币 CNY。

## 项目文件
- `index.html`：应用主页面
- `manifest.json`：PWA 安装信息
- `sw.js`：Service Worker 离线缓存
- `icon-192.png`、`icon-512.png`：应用图标
- `supabase.sql`：Supabase 数据表及 RLS 权限策略

## GitHub Pages 部署
1. 在仓库 Settings → Pages 中选择部署分支及根目录。
2. 等待 GitHub Pages 发布完成，通过 HTTPS 地址访问。
3. iPhone 使用 Safari 打开网址，点分享 → 添加到主屏幕。

## 云端登录与自动同步
- Supabase Project URL 和 Publishable Key 已内置在前端，普通用户不需要填写这两项。网页只使用 Publishable Key，不包含 service_role 或 Secret key。
- 用户在「设置 → 云端同步」输入邮箱和密码注册/登录。若项目开启邮箱验证，注册后需先完成邮箱验证再登录。
- 登录后应用自动读取云端快照：云端较新则载入云端；本机较新则上传本机；云端没有快照则首次上传本机数据。
- 登录后新增、修改、删除记录会先保存在本机，再自动同步到云端；同步状态会显示在设置页。
- 登录会话保存在当前设备，刷新后尝试恢复，并在 access token 过期时使用 refresh token 更新会话。

## 重要说明
- 当前采用整份数据快照按更新时间择新，不是逐条记录的冲突合并。多设备同时编辑可能发生覆盖，建议避免同时编辑，并定期导出 JSON 备份。
- 金额隐藏只是界面遮挡，不是加密。
- 若设备仍显示旧页面，可关闭 PWA 后重新打开；必要时清除该站点缓存。
- Supabase 数据表及 RLS 策略沿用现有 `supabase.sql`，无需因本次前端更新重建表。
