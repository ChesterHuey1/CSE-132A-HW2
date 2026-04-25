WITH loan_counts AS (
    SELECT l.no, l.type, COUNT(b.cname) AS cnt
    FROM loan l
    LEFT JOIN borrower b ON l.no = b.lno
    GROUP BY l.no, l.type
),
type_avg AS (
    SELECT type, AVG(cnt) AS avg_cnt
    FROM loan_counts
    GROUP BY type
)
SELECT lc.no
FROM loan_counts lc
JOIN type_avg ta ON lc.type = ta.type
WHERE lc.cnt > ta.avg_cnt;