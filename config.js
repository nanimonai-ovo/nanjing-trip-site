// 复制这个文件为 config.js，把下面两个值换成你 Supabase 项目的真实值。
// 在 Supabase 后台：Project Settings → API 里能找到 Project URL 和 anon public key。
// anon key 本来就是给前端公开用的，可以放在网页里；真正的安全靠数据库的 RLS policy（见 schema.sql）。
window.SITE_CONFIG = {
  SUPABASE_URL: "你的SUPABASE_URL",
  SUPABASE_ANON_KEY: "你的SUPABASE_ANON_KEY"
};
