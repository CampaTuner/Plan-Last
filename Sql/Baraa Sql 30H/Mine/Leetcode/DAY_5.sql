-- DAY5
-- 3374. First Letter Capitalization II
USE leetcode
CREATE TABLE user_content (
    content_id INT,
    content_text VARCHAR(255)
)
Truncate table user_content
insert into user_content (content_id, content_text) values ('1', 'HELLO WORLD OF SQL')
insert into user_content (content_id, content_text) values ('2', 'tTHEhe QUICK-brown fFOXox')
insert into user_content (content_id, content_text) values ('3', 'MORDERN-day DATA SCIENCE')
insert into user_content (content_id, content_text) values ('4', 'WEB-based FRONT-end DEVELOPMENT')

WITH CTE_First_letter_cap AS
(
    SELECT 
        content_id,
        CAST(UPPER(SUBSTRING(content_text, 1, 1)) + LOWER(SUBSTRING(content_text, 2, LEN(content_text))) AS VARCHAR(255)) AS content_text,
        PATINDEX('%[ -]%', content_text) AS pos
    FROM user_content
    UNION ALL
    SELECT 
        content_id,
        CAST(STUFF(content_text, pos+1, 1, UPPER(SUBSTRING(content_text,pos+1,1)))  AS VARCHAR(255))AS content_text,
        CASE 
            WHEN PATINDEX('%[ -]%', SUBSTRING(content_text, pos+1, LEN(content_text))) = 0 THEN 0
            ELSE PATINDEX('%[ -]%', SUBSTRING(content_text, pos+1, LEN(content_text))) + pos
        END AS pos
    FROM CTE_First_letter_cap
    WHERE pos > 0
)

SELECT
    cflc.content_id,
    uc.content_text AS original_text,
    cflc.content_text AS converted_text
FROM CTE_First_letter_cap AS cflc
LEFT JOIN user_content AS uc
ON cflc.content_id = uc.content_id
WHERE pos = 0
ORDER BY cflc.content_id
