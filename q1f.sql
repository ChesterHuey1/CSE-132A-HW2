SELECT c1.name AS name1, c2.name AS name2
FROM customer c1
JOIN customer c2 ON c1.name < c2.name
WHERE NOT EXISTS (
    SELECT 1
    FROM borrower b1
    WHERE b1.cname = c1.name
    AND NOT EXISTS (
        SELECT 1
        FROM borrower b2
        WHERE b2.cname = c2.name
        AND b2.lno = b1.lno
    )
)
AND NOT EXISTS (
    SELECT 1
    FROM borrower b1
    WHERE b1.cname = c2.name
    AND NOT EXISTS (
        SELECT 1
        FROM borrower b2
        WHERE b2.cname = c1.name
        AND b2.lno = b1.lno
    )
);