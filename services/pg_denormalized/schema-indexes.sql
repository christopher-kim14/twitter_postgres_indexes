SET maintenance_work_mem = '16GB';
SET max_parallel_maintenance_workers = 80;

-- 01,02,03: hashtag search (extended_tweet hashtags if present, else top-level, same as load_tweets_batch.py)
CREATE INDEX IF NOT EXISTS tweets_jsonb_hashtags_idx ON tweets_jsonb USING gin (
    (COALESCE(data->'extended_tweet'->'entities'->'hashtags', data->'entities'->'hashtags')) jsonb_path_ops
);
-- 04,05: full text search
CREATE INDEX IF NOT EXISTS tweets_jsonb_text_fts_idx ON tweets_jsonb USING gin (
    to_tsvector('english', COALESCE(data->'extended_tweet'->>'full_text', data->>'text'))
);

ANALYZE tweets_jsonb;
