Query 1: Find invalid status values in the orders table
This query finds orders where the status is not one of the valid values ('created', 'paid', 'cancelled')

SELECT * FROM orders WHERE status NOT IN ('created', 'paid', 'cancelled');

Result:
row found with status 'shipped' and amount -20.0.
The following result was found:
| 5 | shipped | -20.0 | 2025-10-12T14:00:00Z |

Query 2: Find negative or NULL amount values in the orders table
This query finds orders where the amount is less than 0 or NULL

SELECT * FROM orders WHERE amount < 0 OR amount IS NULL;

Result:
row found with negative amount -20.0 and status 'shipped'.
The following result was found:
| 5 | shipped | -20.0 | 2025-10-12T14:00:00Z |

Query 3: Detect orphan user_ids (no matching user) in the orders table
--This query checks for orders that reference a user_id that doesn't exist in the users table

SELECT o.* FROM orders o LEFT JOIN users u ON o.user_id = u.id WHERE o.user_id IS NULL OR u.id IS NULL;

Result:
4|999|paid|75.0|2025-10-11T11:20:00Z
7||created|60.0|2025-10-12T16:00:00Z

Query 4: Find duplicate or missing emails in the users table
This query checks for duplicate or NULL emails in the users table

SELECT email, COUNT(*) FROM users GROUP BY email HAVING COUNT(*) > 1 OR email IS NULL;

Result:
1 duplicate email found: bob@example.com
The following result was found:
| bob@example.com | 2 |
