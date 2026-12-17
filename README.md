# Snapshop (Markeet) — E-Commerce Android App & Admin Panel

Diploma project consisting of a PHP/MySQL REST backend + AngularJS Web Admin Panel and a native Java Android shopping app (**Snapshop**).

## Project Structure
- `admin_project/` — Web Admin Panel (HTML, CSS, AngularJS) & PHP REST API (`services/API.php`)
- `markeet-50 (1)/.../android_project/Markeet/` — Android Studio app (Java, XML, Gradle)
- `markeet-50 (1)/.../sql/snapshop_database.sql` — MySQL database export (or `database_markeet_demo.sql` for clean demo data)

## Setup & Running

### 1. Database & Admin Panel (XAMPP / Apache + MySQL)
1. Copy `admin_project/` into your Apache `htdocs/` folder (e.g., `C:\xampp\htdocs\admin_project` or `E:\xampp\htdocs\admin_project`).
2. Ensure Apache `mod_rewrite` is enabled (`services/.htaccess` routes requests to `services/API.php`).
3. Start **Apache** and **MySQL** in XAMPP Control Panel.
4. Create a database named `test` in phpMyAdmin and import `snapshop_database.sql` (or `database_markeet_demo.sql`).
5. Verify database settings in `admin_project/services/conf.php` (`$DB_SERVER`, `$DB_USER`, `$DB_PASSWORD`, `$DB_NAME`, `$SECURITY_CODE`).
6. Open `http://localhost/admin_project/` in your browser.

### 2. Android App (Android Studio)
1. Open `markeet-50 (1)/.../android_project/Markeet` in **Android Studio**.
2. Update `admin_panel_url` in `app/src/main/java/com/app/markeet/AppConfig.java`:
   - **Android Emulator:** `http://10.0.2.2/admin_project/`
   - **Physical Phone (same Wi-Fi):** `http://<YOUR_PC_IPV4>/admin_project/`
3. Ensure `security_code` in `AppConfig.java` matches `$SECURITY_CODE` in `admin_project/services/conf.php`.
4. Build and run on an emulator or physical Android device.
