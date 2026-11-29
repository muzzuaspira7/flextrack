-- FlexTrack Supabase Database Schema

-- 1. Enable UUID extension
create extension if not exists "uuid-ossp";

-- 2. Nutrition Logs Table
create table if not exists public.nutrition_logs (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users(id) on delete cascade not null,
  meal_name text not null,
  calories int not null default 0,
  protein_g numeric(6, 2) not null default 0,
  carbs_g numeric(6, 2) not null default 0,
  fats_g numeric(6, 2) not null default 0,
  logged_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);

alter table public.nutrition_logs enable row level security;

create policy "Users can manage their own nutrition logs"
on public.nutrition_logs for all
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- 3. Workout Logs Table
create table if not exists public.workout_logs (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users(id) on delete cascade not null,
  title text not null,
  exercise_name text not null,
  sets int not null default 1,
  reps int not null default 10,
  weight_kg numeric(6, 2) not null default 0,
  notes text,
  logged_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);

alter table public.workout_logs enable row level security;

create policy "Users can manage their own workout logs"
on public.workout_logs for all
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- 4. Progress Photos Table
create table if not exists public.progress_photos (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users(id) on delete cascade not null,
  storage_path text not null,
  weight_kg numeric(6, 2),
  notes text,
  taken_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);

alter table public.progress_photos enable row level security;

create policy "Users can manage their own progress photos"
on public.progress_photos for all
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
