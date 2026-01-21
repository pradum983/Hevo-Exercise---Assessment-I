-- Row count checks
SELECT COUNT(*) FROM PG_CUSTOMERS;
SELECT COUNT(*) FROM PG_ORDERS;
SELECT COUNT(*) FROM PG_FEEDBACK;

-- Username validation
SELECT email, username
FROM CUSTOMERS_USERNAME_EXTRACTION
LIMIT 10;

-- Order events validation
SELECT event_type, COUNT(*)
FROM ORDER_EVENTS
GROUP BY event_type;
