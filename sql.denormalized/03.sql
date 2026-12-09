/*
 * Calculates the languages that use the hashtag #coronavirus
 */
SELECT
    data->>'lang' AS lang,
    count(DISTINCT data->>'id') as count
FROM tweets_jsonb
WHERE COALESCE(data->'extended_tweet'->'entities'->'hashtags', data->'entities'->'hashtags') @> '[{"text": "coronavirus"}]'
GROUP BY lang
ORDER BY count DESC,lang;
