// Supabase 连接配置。publishable key 是给前端公开用的，可以放在网页里；
// 真正的安全靠数据库的 RLS policy（见 schema.sql）。网站链接不要公开乱传。
window.SITE_CONFIG = {
  SUPABASE_URL: "https://tobykgctdiksiqcswopr.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_PHFUxKok3g4kcDG1hjdIkg_dpZeuEpY"
};
