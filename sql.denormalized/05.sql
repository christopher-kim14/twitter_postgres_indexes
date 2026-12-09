/*
 * Calculates the hashtags that are commonly used for English tweets containing the word "coronavirus"
 */
SELECT
    tag,
    count(*) AS count
FROM (
    SELECT DISTINCT
        data->>'id' AS id_tweets,
        tags.tag
    FROM tweets_jsonb
    CROSS JOIN LATERAL (
        SELECT '#' || (jsonb_array_elements(COALESCE(data->'extended_tweet'->'entities'->'hashtags', data->'entities'->'hashtags'))->>'text') AS tag
        UNION ALL
        SELECT '$' || (jsonb_array_elements(COALESCE(data->'extended_tweet'->'entities'->'symbols', data->'entities'->'symbols'))->>'text') AS tag
    ) tags
    WHERE to_tsvector('english',COALESCE(data->'extended_tweet'->>'full_text', data->>'text'))@@to_tsquery('english','coronavirus')
      AND data->>'lang'='en'
) t
GROUP BY tag
ORDER BY count DESC,tag
LIMIT 1000
;
