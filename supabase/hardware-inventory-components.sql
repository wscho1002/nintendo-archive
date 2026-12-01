create table public.hardware_items (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 hardware_id text not null references public.hardware_catalog(id),
 package_type text not null default '본체 단품', components text[] not null default '{}',
 condition text not null default '미확인', working_status text not null default '미확인',
 yellowing text not null default '미확인', repair_note text, price numeric check(price>=0), currency text not null default 'KRW',
 purchased_on date,purchased_from text,location_note text,note text,photo_paths text[] not null default '{}',
 created_at timestamptz not null default now(),updated_at timestamptz not null default now()
);
create index hardware_items_owner_idx on public.hardware_items(user_id,hardware_id);
create trigger touch_updated_at before update on public.hardware_items for each row execute function public.archive_touch_updated_at();
alter table public.hardware_items enable row level security;
revoke all on public.hardware_items from anon,authenticated;
grant select,insert,update,delete on public.hardware_items to authenticated;
create policy hardware_items_read on public.hardware_items for select to authenticated using ((select auth.uid())=user_id);
create policy hardware_items_insert on public.hardware_items for insert to authenticated with check ((select auth.uid())=user_id);
create policy hardware_items_update on public.hardware_items for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
create policy hardware_items_delete on public.hardware_items for delete to authenticated using ((select auth.uid())=user_id);
create table public.component_reference (
 id text primary key, hardware_id text references public.hardware_catalog(id), edition_id uuid references public.game_editions(id),
 component_name text not null, quantity integer not null default 1 check(quantity>0),
 source_url text not null check(source_url ~ '^https://'), note text,
 check(num_nonnulls(hardware_id,edition_id)=1)
);
create index component_reference_hardware_idx on public.component_reference(hardware_id);
create index component_reference_edition_idx on public.component_reference(edition_id);
alter table public.component_reference enable row level security;
revoke all on public.component_reference from anon,authenticated;
grant select on public.component_reference to anon,authenticated;
create policy component_reference_read on public.component_reference for select to anon,authenticated using(true);