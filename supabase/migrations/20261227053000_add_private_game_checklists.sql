create table public.game_checklists (
 user_id uuid not null references auth.users(id) on delete cascade,
 user_game_id uuid not null references public.user_games(id) on delete cascade,
 checklist text not null check (checklist='black2'),
 revision uuid not null default gen_random_uuid(),
 progress jsonb not null default '{}'::jsonb check(jsonb_typeof(progress)='object' and octet_length(progress::text)<=12000000),
 updated_at timestamptz not null default now(),
 primary key(user_id,user_game_id,checklist)
);
create index game_checklists_game_idx on public.game_checklists(user_game_id);
alter table public.game_checklists enable row level security;
revoke all on public.game_checklists from public,anon,authenticated;
grant select,insert on public.game_checklists to authenticated;
grant update(progress,revision,updated_at) on public.game_checklists to authenticated;
create policy own_checklists on public.game_checklists for all to authenticated
using (user_id=(select auth.uid()) and exists(select 1 from public.user_games g where g.id=user_game_id and g.user_id=(select auth.uid())))
with check (user_id=(select auth.uid()) and exists(select 1 from public.user_games g where g.id=user_game_id and g.user_id=(select auth.uid())));