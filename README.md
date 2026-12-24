# MATT THU AMAZING
React + Vite + Supabase. Admin tao chuong trinh va mat thu; nguoi choi truy cap `/?mission=MA_CODE`.

## Supabase
1. Chay `supabase-extra.sql` trong SQL Editor sau schema ban dau.
2. Tao Storage bucket `puzzle-images` va policy upload admin / public read theo huong dan truoc.
3. Tao user trong Authentication > Users, cap `profiles.role='admin'` bang SQL.
4. Lay Project URL va anon/publishable key trong Project Settings > API. KHONG dung service_role key o frontend.

## GitHub + Vercel
Upload toan bo file trong thu muc nay vao repository. Import repository tren Vercel. Build command `npm run build`, Output Directory `dist`. Them env vars `VITE_SUPABASE_URL` va `VITE_SUPABASE_ANON_KEY`, sau do Deploy.
