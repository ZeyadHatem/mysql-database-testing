-- ID: TC-FN-01
-- Title: inventory_in_stock() says "not in stock" for every copy that is rented out now
-- Type: Function
-- Expect: no rows

SELECT r.inventory_id
FROM rental r
WHERE r.return_date IS NULL
  AND inventory_in_stock(r.inventory_id) = 1;
