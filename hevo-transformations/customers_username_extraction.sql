SELECT
  id,
  first_name,
  last_name,
  email,
  SUBSTRING(email, 1, POSITION('@' IN email) - 1) AS username,
  address
FROM PG_CUSTOMERS