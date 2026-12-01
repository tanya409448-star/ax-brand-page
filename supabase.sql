create table if not exists public.lecture_inquiries (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  org text not null check (char_length(org) between 1 and 100),
  contact_name text not null check (char_length(contact_name) between 1 and 50),
  contact text not null check (char_length(contact) between 1 and 120),
  audience text not null check (char_length(audience) between 1 and 120),
  schedule text check (char_length(schedule) <= 120),
  purpose text not null check (char_length(purpose) <= 40),
  ai_subscription text check (char_length(ai_subscription) <= 20),
  budget text check (char_length(budget) <= 80),
  message text check (char_length(message) <= 1500),
  source text check (char_length(source) <= 60),
  status text not null default '접수'
);
alter table public.lecture_inquiries enable row level security;
drop policy if exists "anon can insert inquiries" on public.lecture_inquiries;
create policy "anon can insert inquiries" on public.lecture_inquiries for insert to anon with check (status = '접수');
revoke all on public.lecture_inquiries from anon;
grant insert on public.lecture_inquiries to anon;
