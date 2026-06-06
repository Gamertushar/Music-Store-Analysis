/* 
Data Integrity and Validation Tests
These queries help verify that the database has been loaded correctly 
and that the relationships between tables are intact.
*/

-- 1. Check for Nulls in Critical Fields
-- Every invoice should have a customer and a total.
SELECT 'Invoices with NULL Customer/Total' as Test, COUNT(*) as Failures
FROM invoice
WHERE customer_id IS NULL OR total IS NULL;

-- 2. Verify Table Counts
-- Quick check to see if tables are populated.
SELECT 'employee' as Table_Name, COUNT(*) as Row_Count FROM employee
UNION ALL
SELECT 'customer', COUNT(*) FROM customer
UNION ALL
SELECT 'invoice', COUNT(*) FROM invoice
UNION ALL
SELECT 'track', COUNT(*) FROM track
UNION ALL
SELECT 'artist', COUNT(*) FROM artist;

-- 3. Check for Orphaned Records
-- Every track should belong to an album.
SELECT 'Tracks without Albums' as Test, COUNT(*) as Failures
FROM track t
LEFT JOIN album a ON t.album_id = a.album_id
WHERE a.album_id IS NULL;

-- 4. Verify Calculations
-- Check if the sum of invoice_line items matches the invoice total (approx).
-- Note: Precision might vary slightly due to rounding.
SELECT 
    i.invoice_id, 
    i.total as invoice_total, 
    SUM(il.unit_price * il.quantity) as calculated_total
FROM invoice i
JOIN invoice_line il ON i.invoice_id = il.invoice_id
GROUP BY i.invoice_id, i.total
HAVING ABS(i.total - SUM(il.unit_price * il.quantity)) > 0.01
LIMIT 5;

-- 5. Foreign Key Relationship Check
-- Every invoice_line must point to a valid track.
SELECT 'Invoice Lines with Invalid Tracks' as Test, COUNT(*) as Failures
FROM invoice_line il
LEFT JOIN track t ON il.track_id = t.track_id
WHERE t.track_id IS NULL;
