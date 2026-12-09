SET maintenance_work_mem = '16GB';
SET max_parallel_maintenance_workers = 80;

-- 01,02,03: find tweets with a given tag
CREATE INDEX IF NOT EXISTS tweet_tags_tag_id_tweets_idx ON tweet_tags (tag, id_tweets);
-- 02,05: find all tags of a given tweet
CREATE INDEX IF NOT EXISTS tweet_tags_id_tweets_tag_idx ON tweet_tags (id_tweets, tag);
-- 03: join to tweets to get lang
CREATE INDEX IF NOT EXISTS tweets_id_tweets_lang_idx ON tweets (id_tweets, lang);
-- 04,05: full text search
CREATE INDEX IF NOT EXISTS tweets_text_fts_idx ON tweets USING gin (to_tsvector('english', text));

ANALYZE tweets;
ANALYZE tweet_tags;
