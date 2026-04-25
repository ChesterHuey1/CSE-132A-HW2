SELECT l.type AS loanType
FROM loan l
LEFT JOIN borrower b ON l.no = b.lno
GROUP BY l.type
HAVING COUNT(b.cname) = (
    SELECT MIN(cnt)
    FROM (
        SELECT COUNT(b2.cname) AS cnt
        FROM loan l2
        LEFT JOIN borrower b2 ON l2.no = b2.lno
        GROUP BY l2.type
    ) t
);