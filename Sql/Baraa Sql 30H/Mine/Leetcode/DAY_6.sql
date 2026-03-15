-- 3451. Find Invalid IP Addresses
CREATE TABLE #logs (
    log_id INT,
    ip VARCHAR(255),
    status_code INT
)


insert into #logs (log_id, ip, status_code) values ('1', '12.168.1.1', '200')
insert into #logs (log_id, ip, status_code) values ('2', '256.1.2.3', '404')
insert into #logs (log_id, ip, status_code) values ('3', '192.168.001.1', '200')
insert into #logs (log_id, ip, status_code) values ('4', '192.168.1.1', '200')
insert into #logs (log_id, ip, status_code) values ('5', '192.168.1', '500')
insert into #logs (log_id, ip, status_code) values ('6', '256.1.267.300', '404')
insert into #logs (log_id, ip, status_code) values ('7', '192.168.001.1', '200')
Truncate table #logs

INSERT INTO #logs (log_id, ip, status_code)
VALUES
(1, '95.118.75.115',   502),
(2, '66.36.109.557',   200),
(3, '64.7.141.75',     200),
(4, '230.223.71.131',  500),
(5, '249.219.186.220', 502),
(6, '60.177.134.229',  403),
(7, '225.227.90',      500),
(8, '91.182.129.190',  301);


SELECT
    ip,
    COUNT(ip) AS invalid_count
FROM #logs
WHERE EXISTS (        
            SELECT
                1
            FROM (
                   SELECT 
                        value,
                        COUNT(value) OVER() AS TotalOctate 
                    FROM STRING_SPLIT(ip, '.')
                 )t
            WHERE CAST(value AS INT) > 255
                  OR t.TotalOctate != 4
                  OR value LIKE '0%'
            )
GROUP BY ip
ORDER BY COUNT(ip) DESC, ip DESC


