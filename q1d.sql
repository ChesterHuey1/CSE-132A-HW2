SELECT c.name
FROM customer c
JOIN borrower b ON c.name = b.cname
JOIN loan l ON b.lno = l.no
GROUP BY c.name
HAVING COUNT(DISTINCT l.type) = (
    SELECT COUNT(DISTINCT type)
    FROM loan
);