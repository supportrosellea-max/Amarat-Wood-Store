-- Amarat Wood Store: starter Supabase schema
create table if not exists public.product_categories (
  id uuid primary key default gen_random_uuid(), name text not null unique, sort_order int not null default 0
);
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(), category_id uuid references public.product_categories(id) on delete set null,
  name text not null, description text not null default '', image_urls text[] not null default '{}',
  specifications jsonb not null default '{}'::jsonb, price numeric(12,2), show_price boolean not null default false,
  is_available boolean not null default true, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.gallery_images (
  id uuid primary key default gen_random_uuid(), image_url text not null, caption text not null default '', sort_order int not null default 0, created_at timestamptz not null default now()
);
create table if not exists public.enquiries (
  id uuid primary key default gen_random_uuid(), customer_name text not null, phone text not null default '',
  enquiry_type text not null default 'general', message text not null, created_at timestamptz not null default now()
);
-- Enable RLS. Public visitors can read active catalogue/gallery; only authenticated admins should write.
alter table public.product_categories enable row level security;
alter table public.products enable row level security;
alter table public.gallery_images enable row level security;
alter table public.enquiries enable row level security;
create policy "Public can read categories" on public.product_categories for select using (true);
create policy "Public can read available products" on public.products for select using (is_available = true);
create policy "Public can read gallery" on public.gallery_images for select using (true);
create policy "Public can submit enquiries" on public.enquiries for insert with check (true);
-- Add admin-only write policies after defining an admin role/claim for your Supabase Auth users.
-- Do not enable unrestricted public INSERT/UPDATE/DELETE on products or gallery.
