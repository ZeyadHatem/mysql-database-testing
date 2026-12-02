-- ID: TC-INT-02
-- Title: Every rental points to a copy (inventory) that exists
-- Type: Integrity (orphan records)
-- Expect: no rows

SELECT r.rental_id, r.inventory_id
FROM rental r
LEFT JOIN inventory i ON i.inventory_id = r.inventory_id
WHERE i.inventory_id IS NULL;
