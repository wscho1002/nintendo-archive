create table public.hardware_catalog (
 id text primary key check (id ~ '^[a-z0-9][a-z0-9-]*$'),
 platform_id text not null references public.platforms(id),
 category text not null check (category in ('console','controller','accessory')),
 model_family text not null,
 name_ko text not null,
 name_ja text not null,
 variant_kind text not null check (variant_kind in ('base','color','special','bundle','revision')),
 region text not null default 'JP' check (region in ('JP','KR','US','EU','OTHER')),
 model_code text,
 product_code text,
 release_date date,
 release_precision text check (release_precision in ('day','month','year')),
 color_hex text check (color_hex is null or color_hex ~ '^#[0-9A-Fa-f]{6}$'),
 image_url text check (image_url is null or image_url ~ '^https://'),
 image_status text not null default 'missing' check (image_status in ('missing','linked','verified')),
 source_urls text[] not null check (cardinality(source_urls)>0),
 note text,
 created_at timestamptz not null default now(),
 check ((release_date is null) = (release_precision is null)),
 check ((image_url is null and image_status='missing') or (image_url is not null and image_status<>'missing'))
);
create index hardware_catalog_platform_idx on public.hardware_catalog(platform_id,category,model_family);
alter table public.hardware_catalog enable row level security;
revoke all on public.hardware_catalog from anon,authenticated;
grant select on public.hardware_catalog to anon,authenticated;
create policy hardware_catalog_public_read on public.hardware_catalog for select to anon,authenticated using (true);
