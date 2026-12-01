# LostFound Backend - Foundry Campus Lost & Found

Backend uses PHP + MySQL with PDO. Put this folder in XAMPP `htdocs` as `LostFound-Backend`.

## CRUD for reports
- **Create:** `POST api/items/create.php` (logged-in user)
- **Retrieve public:** `GET api/items/list.php?scope=public` (approved reports)
- **Retrieve your reports:** `GET api/items/list.php?scope=mine` (logged-in user)
- **Retrieve all for staff:** `GET api/items/list.php?scope=manage` (staff/admin)
- **Update:** `POST api/items/update.php` with `id` and item fields (owner or staff/admin; resets status to pending review)
- **Delete:** `POST api/items/delete.php` with `id` (owner or staff/admin)

JSON fields for create/update: `item_name`, `item_type` (`lost` or `found`), `category`, `location`, `description`, `date_reported` (YYYY-MM-DD). Update also requires `id`.

API response format: `{ "success": true, "message": "...", "data": ... }`.

## Setup
1. Start Apache and MySQL in XAMPP.
2. Import `database/database.sql` in phpMyAdmin.
3. Confirm `config/database.php` uses your local MySQL credentials.
4. Serve frontend and backend from the same `http://localhost` origin, then open the frontend folder's `index.html` through Apache (not `file://`).
5. Register an account to test create/edit/delete. Staff/admin privileges are required to manage other users' reports; students can only edit/delete their own.

This is a development starter. Add CSRF protection, stronger authorization review, image-upload validation, rate limits, and production configuration before deploying publicly.
