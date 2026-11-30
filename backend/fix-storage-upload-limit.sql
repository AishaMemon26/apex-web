-- Run this once in Supabase SQL Editor to fix existing projects.
-- Keep in sync with the 15 MB client-side upload limit in js/admin-auth.js.
update storage.buckets
set file_size_limit = 15728640,
    allowed_mime_types = array['image/jpeg','image/png','image/webp']
where id = 'media';
