/*
 * Calculates the hashtags that are commonly used with the hashtag #coronavirus
 */
SELECT
    tag,
    count(*) as count
FROM (
    SELECT DISTINCT
        data->>'id' AS id_tweets,
        '#' || (jsonb_array_elements(COALESCE(data->'extended_tweet'->'entities'->'hashtags', data->'entities'->'hashtags'))->>'text') AS tag
    FROM tweets_jsonb
    WHERE COALESCE(data->'extended_tweet'->'entities'->'hashtags', data->'entities'->'hashtags') @> '[{"text": "coronavirus"}]'
) t
GROUP BY (1)
ORDER BY count DESC,tag
LIMIT 1000;
