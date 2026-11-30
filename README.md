# 尤湖沿音乐资源云

电脑、手机自适应的在线资源管理网页。公开访问者只读；管理员登录后可新增、编辑、删除资源。数据存放在 Supabase，固定网址不变，资源更新后访问者看到最新内容。

## 一次性配置（管理员）

1. 创建 Supabase 项目，进入 Project Settings → API，复制 Project URL 和 anon/public key。
2. 在 Supabase Authentication → Users 中创建管理员邮箱和密码。
3. 在 Table Editor / 用户列表中复制该管理员的 User UID。
4. 打开 SQL Editor，执行本仓库的 `database.sql`。将其中两处“替换成管理员UUID”改成真实 UID 后再执行。
5. 在本仓库添加 `config.js` 文件，内容格式参考 `config.example.js`，填入 Project URL 和 anon/public key。anon key 可公开；绝不要放 service_role key。
6. 在 GitHub 仓库 Settings → Pages 中选择 main 分支、/(root) 保存，等待部署完成。

## 日常使用

- 公开访问网站：浏览、搜索、按平台筛选资源。
- 管理员登录：使用 Supabase 中创建的管理员邮箱密码。
- 登录后可添加、编辑、删除资源；其他访客默认只能查看。
- Realtime 开启后，内容变化会自动同步到正在打开的页面。

## 说明

本项目只整理软件介绍和官方/授权下载链接，不托管未经授权的音乐文件或安装包。数据库访问由 Supabase Row Level Security 控制。请勿把 Supabase service_role 密钥放进前端。
