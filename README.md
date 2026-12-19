# 南京跨年三连演 · 共享行程网站

一个手机优先的单页网站：行程时间轴 + 共享记账 + 「大家想去的店」收集区 + 本地打包清单。
朋友打开同一个链接，就能一起填记账、丢店的链接和照片，互相看得到。

- `index.html` — 网站本体（样式和逻辑都在这一个文件里）
- `config.js` — 填 Supabase 连接信息（现在是占位符，没填时网站是演示模式，数据只存自己手机）
- `config.example.js` — config 模板
- `schema.sql` — 数据库建表脚本

## 第一步：注册 Supabase 并建表（存共享数据，免费）

1. 打开 https://supabase.com ，用 GitHub 账号或邮箱注册（密码自己保管，不要发给任何人）。
2. 新建一个 Project，名字随便填（如 `nanjing-trip`），地区选离中国近的（如 Singapore），数据库密码自己设好记牢。
3. 等项目建好（约一两分钟），左侧菜单进 **SQL Editor** → **New query**。
4. 把本目录 `schema.sql` 的全部内容粘贴进去，点 **Run**。看到成功提示就建好 `expenses` 和 `places` 两张表了。
5. 左侧菜单进 **Project Settings → API**，找到 **Project URL** 和 **anon public** key，复制出来。
6. 打开本目录的 `config.js`，把 `你的SUPABASE_URL` 换成 Project URL，`你的SUPABASE_ANON_KEY` 换成 anon public key，保存。

> anon key 是设计给前端公开用的，放网页里没问题。真正的权限控制靠 `schema.sql` 里的 RLS policy。
> 本站的 policy 是「拿到链接的人都能读写」，适合朋友小圈子，**链接不要公开乱传**，表里也不要放敏感信息。

## 第二步：部署到 Cloudflare Pages（拿公开链接，免费）

1. 打开 https://dash.cloudflare.com 注册账号（可用邮箱注册，密码自己保管）。
2. 左侧菜单 **Workers & Pages** → **Create** → **Pages** → **Upload assets**（直接上传文件，不用连 GitHub）。
3. 项目名随便填（如 `nanjing-trip`），把本目录的 `index.html` 和 `config.js` 两个文件拖进去上传，点 **Deploy**。
4. 部署完成会给一个 `https://nanjing-trip.pages.dev` 这样的链接，这就是发给朋友的链接。

之后改了行程或配置，重复第 3 步重新上传即可，链接不变。

> 提醒：Cloudflare 和 Supabase 都是国外平台，国内打开可能慢一点。先让朋友试开一次，实在慢再考虑换方案。

## 本地预览（可选）

在本目录运行：

```bash
python3 -m http.server 8000
```

浏览器打开 http://localhost:8000 就能看。没填 config 时是演示模式，记账和店只存在本机浏览器里。

## 功能说明

- **记账**：车费/住宿/吃饭/喝酒/其他，填金额、谁付的、备注，自动加总，可删。门票不用记。
- **大家想去的店**：店名 + 链接（大众点评/小红书/地图）+ 照片链接或直接选照片上传（会自动压缩）+ 添加人 + 备注，可删。
- **出门带什么**：预列 13 件，可打勾、可增删，只存在自己手机上，不共享。
