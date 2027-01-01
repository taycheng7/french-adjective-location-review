-- 法文複習 app 的作答紀錄
-- 用法：Supabase → SQL Editor → 貼上全部 → Run。重複執行不會刪除資料。

-- 每答一題存一筆
create table if not exists public.answers (
  id          uuid primary key,
  user_id     uuid not null default auth.uid() references auth.users (id) on delete cascade,
  question_id text not null check (question_id ~ '^[a-z]{2,10}-[0-9]{2,3}$'),
  correct     boolean not null,
  answered_at timestamptz not null default now()
);
create index if not exists answers_user on public.answers (user_id, question_id, answered_at desc);

-- 權限：每個人只能看、新增、刪除自己的紀錄
alter table public.answers enable row level security;

drop policy if exists "read own" on public.answers;
create policy "read own" on public.answers for select to authenticated
  using (user_id = (select auth.uid()));

drop policy if exists "add own" on public.answers;
create policy "add own" on public.answers for insert to authenticated
  with check (user_id = (select auth.uid()));

drop policy if exists "delete own" on public.answers;
create policy "delete own" on public.answers for delete to authenticated
  using (user_id = (select auth.uid()));

-- 使用者只能填這三欄；user_id 和時間由資料庫決定，不能修改舊紀錄
revoke all on public.answers from anon, authenticated;
grant select, delete on public.answers to authenticated;
grant insert (id, question_id, correct) on public.answers to authenticated;

-- 每題的統計。security_invoker 讓這個 view 也遵守上面的權限
create or replace view public.my_progress with (security_invoker = true) as
  select question_id,
         count(*)::int                                     as tries,
         (count(*) filter (where correct))::int            as right_count,
         (array_agg(correct order by answered_at desc))[1] as last_correct
  from public.answers
  where user_id = (select auth.uid())
  group by question_id;

revoke all on public.my_progress from anon, authenticated;
grant select on public.my_progress to authenticated;
