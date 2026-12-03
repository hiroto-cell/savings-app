-- Supabase の SQL Editor に貼り付けて「Run」
create table if not exists public.savings_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.savings_state enable row level security;
create policy "own row select" on public.savings_state for select using (auth.uid() = user_id);
create policy "own row insert" on public.savings_state for insert with check (auth.uid() = user_id);
create policy "own row update" on public.savings_state for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
