-- Chay sau schema ban dau. RPC cong khai khong tra dap an.
create or replace function public.get_public_campaign(p_code text)
returns table(id uuid,name text,description text,public_code text)
language sql stable security definer set search_path=''
as $$ select c.id,c.name,c.description,c.public_code from public.campaigns c where upper(c.public_code)=upper(trim(p_code)) and c.is_published=true $$;
create or replace function public.get_public_puzzles(p_campaign_id uuid)
returns table(id uuid,title text,puzzle_type text,content text,image_url text,hint text,points integer,sort_order integer)
language sql stable security definer set search_path=''
as $$ select p.id,p.title,p.puzzle_type,p.content,p.image_url,p.hint,p.points,p.sort_order from public.puzzles p join public.campaigns c on c.id=p.campaign_id where p.campaign_id=p_campaign_id and p.is_active=true and c.is_published=true order by p.sort_order $$;
revoke all on function public.get_public_campaign(text) from public;revoke all on function public.get_public_puzzles(uuid) from public;
grant execute on function public.get_public_campaign(text) to anon,authenticated;grant execute on function public.get_public_puzzles(uuid) to anon,authenticated;
