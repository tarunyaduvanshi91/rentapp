## Current Task: Implement Local SQLite Database

**Plan:**

1.  **Modify `lib/database/database_helper.dart`**: Update the `_onCreate` method to precisely match the fields, names, and relationships described in the latest "DATABASE RELATIONSHIP & STRUCTURE" text. This will involve:
    *   **PLACE_TABLE**: Remove `image_url`, `rent_mode`, `owner_name`, `mobile_no`, `email_id`, `website`.
    *   **TENANT_TABLE**: Add `active` field.
    *   **TAKE_RENT_TABLE**: Remove `due_date`, `receipt_image_path`.
    *   **BILL_TABLE**: Change field from `due_date` to `bill_month`.
    *   **UTILITY_TABLE**: Change `utility_type` to `utility_name`, `date` to `start_reading` and `end_reading`.
    *   **EXTRA_TABLE**: Change `item` to `description`.
    *   **PLACE_EXPENSE_TABLE**: Change `expense_type` to `expense_title`.
    *   **NOTIFICATION_TABLE**: Change `date` to `created_at`.
    *   **APP_SETTINGS_TABLE**: Change `setting_name` to `setting_key`.
    *   Ensure correct data types (INTEGER PRIMARY KEY AUTOINCREMENT, TEXT, REAL) and foreign key constraints as per the given schema.
    *   **Fix `DatabaseHelper.instance`**: Reintroduce `static final DatabaseHelper instance = DatabaseHelper._internal();` to make the `instance` getter accessible.
2.  **Ensure `ON DELETE CASCADE`**: Maintain `ON DELETE CASCADE` for foreign key relationships where appropriate, as it's a good practice for ensuring data integrity when parent records are deleted.
3.  **CRUD Operations**: Provide methods for basic CRUD operations, starting with an example for inserting data into `PLACE_TABLE`.
4.  **Fix `lib/main.dart` compilation errors**:
    *   Correct the `google_fonts` import path from `package:google_fonts/google_fonts.h` to `package:google_fonts/google_fonts.dart`.
    *   Verify the usage of `GoogleFonts.latoTextTheme` (it should be fine after the import fix).