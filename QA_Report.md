Report created by: Laiba

Test Plan
The purpos=se of this test was to validate the data in the orders.db database, review the API responses in api_samples.json, and inspect the backend logs to identify potential issues.

Steps followed:
1. Ran SQL queries on orders.db to check for invalid statuses, negative or null amounts, orphan user_ids, and duplicate/missing emails in the users table.
2. Compared the simulated API responses from api_samples.json with the data in the database to identify anny mismatches.
3. Inspected logs to correlateb errors or warnings with database//API issues.

---
5+ Issues Found
1. Invalid Status:
   - Order with id = 4 has an invalid user_id = 999, which doesn't exist in the users table.].
2. Negative Amount:
   - Order with id = 5 has a negative amount (-20.0), which is invalid.
3. Missing user_id:
   - Order with id = 7 is missing a user_id.
4. Duplicate Email:
   - Duplicate email bob@example.com found in the users table.
5. Extra Field in API:
   - Order id = 7 contains an extra field discount, which is not present in the database schema.

---
Bug Reports

Bug Report 1: Invalid user_id (Order 4)
- Description: The order with id = 4 has a user_id = 999 that does not exist in the users table.
- Steps to Reproduce:
  1. Query the orders table for order id = 4.
  2. Verify the user_id field.
- Expected: user_id should match a valid user in the users table.
- Actual: user_id = 999, which doesn't exist in users.
- Severity: High
- Recommendation: Validate the user_id before inserting or update it to a valid user_id.

Bug Report 2: Negative Amount (Order 5)
- Description: The order with id = 5 has a negative amount (-20.0), which is invalid.
- Steps to Reproduce:
  1. Query the orders table for order id = 5.
  2. Verify the amount field.
- Expected: amount should be a positive number.
- Actual: amount = -20.0
- Severity: Medium
- Recommendation: Update the amount field to a positive value.

---

Regression Checklist
-  Verify that the user_id issue in Order 4 is fixed and matches a valid user in the users table.
- Check that the negative amount issue in Order 5 is resolved, and the amount is a positive number.
-  Ensure that the user_id is populated for Order 7.
- Confirm that the duplicate email issue for bob@example.com is fixed.
- Ensure that the discount field in Order 7 is handled correctly (if necessary, remove it).

---
Log Inspection Findings

During the log inspection, the following errors and warnings were found:

1. Order 4 - user_id_not_found=999:
   - Log Entry:
     
     WARN request_id=abc125 path=/orders/4 method=GET user_id_not_found=999
     
   - Issue: Invalid user_id = 999. No matching user found in the users table.
   - Recommendation: Validate the user_id before inserting the data.

2. Order 5 - err=validate_status amount=-20:
   - Log Entry:
     
     ERROR request_id=abc126 path=/orders/5 method=GET err=validate_status amount=-20
     
   - Issue: Negative amount = -20. This is an invalid value.
   - Recommendation: Update the amount to a positive value.

3. Order 2 - err=amount_mismatch expected=200 got=250:
   - Log Entry:
     
     ERROR request_id=abc128 path=/orders/2 method=GET err=amount_mismatch expected=200 got=250
     
   - Issue: Amount mismatch — the expected amount was 200, but the actual value was 250.
   - Recommendation: Ensure consistency between the database and API values for amount.

4. Order 7 - found_extra_field name=discount:
   - Log Entry:
     
     WARN request_id=abc130 path=/orders method=GET note=found_extra_field name=discount
     
   - Issue: Extra discount field in the API response, which is not present in the database schema.
   - Recommendation: Remove the discount field from the API response or handle it properly in the database.



