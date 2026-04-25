DELETE FROM borrower
WHERE lno IN (
    SELECT no
    FROM loan
    WHERE type = 'jumbo mortgage'
);

DELETE FROM customer
WHERE name IN (
    SELECT cname
    FROM borrower
    WHERE lno IN (
        SELECT no
        FROM loan
        WHERE type = 'jumbo mortgage'
    )
);

DELETE FROM loan
WHERE type = 'jumbo mortgage';