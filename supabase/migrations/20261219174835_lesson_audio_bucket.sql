-- Read-aloud audio: one small MP3 per spoken sentence, made once by scripts/audio and uploaded with the secret key.
-- Public read (students play the files); no insert/update/delete policy, so only the service role can write.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('lesson-audio', 'lesson-audio', true, 1048576, array['audio/mpeg'])
on conflict (id) do update set public = true, file_size_limit = 1048576, allowed_mime_types = array['audio/mpeg'];
