-- Bu SQL kodunu Supabase Dashboard'daki SQL Editor kısmına yapıştırın.

-- Kitaplar tablosunu oluşturun
create table books (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users not null,
  book_id text not null,
  title text not null,
  author text,
  progress float8 default 0.0,
  last_read timestamptz default now(),
  created_at timestamptz default now(),

  -- Her kullanıcı için her kitap bir kez kaydedilsin
  unique(user_id, book_id)
);

-- Row Level Security (RLS) ayarları
alter table books enable row level security;

-- Kullanıcıların sadece kendi kitaplarını görmesini sağlayın
create policy "Kullanıcılar sadece kendi kitaplarını görebilir"
  on books for select
  using ( auth.uid() = user_id );

-- Kullanıcıların sadece kendi kitaplarını eklemesini sağlayın
create policy "Kullanıcılar sadece kendi kitaplarını ekleyebilir"
  on books for insert
  with check ( auth.uid() = user_id );

-- Kullanıcıların sadece kendi kitaplarını güncellemesini sağlayın
create policy "Kullanıcılar sadece kendi kitaplarını güncelleyebilir"
  on books for update
  using ( auth.uid() = user_id );

-- Kullanıcıların sadece kendi kitaplarını silmesini sağlayın
create policy "Kullanıcılar sadece kendi kitaplarını silebilir"
  on books for delete
  using ( auth.uid() = user_id );
