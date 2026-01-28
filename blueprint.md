## Current Task: Remove Dummy Data and Integrate Local SQLite Database

**Plan:**

1.  **Remove Dummy Data from `PropertyProvider`**:
    *   Modified `lib/providers/property_provider.dart`:
        *   Removed the initial hardcoded list of `Property` objects.
        *   Introduced a `_loadProperties()` method that fetches properties from the `PLACE_TABLE` in the SQLite database.
        *   Called `_loadProperties()` in the `PropertyProvider`'s constructor.
        *   Updated the `addProperty` method to insert into the `PLACE_TABLE` and then reload the properties from the database. **(COMPLETED)**
2.  **Integrate `Property` Model with Database**:
    *   Updated the `Property` class in `lib/property/property.dart`:
        *   Removed fields (`imageUrl`, `rentMode`, `ownerName`, `mobileNo`, `emailId`, `website`) that are not present in the current `PLACE_TABLE` schema.
        *   Added `toDatabaseMap()` and `fromDatabaseMap()` methods for easy conversion between `Property` objects and database `Map`s, aligning with the `PLACE_TABLE` schema (`id`, `place_name`, `address`, `created_at`). **(COMPLETED)**
3.  **Update `AddPropertyPage`**:
    *   Modified the `_saveForm()` method:
        *   Converted the `Property` object into a `Map` that matches the `PLACE_TABLE` schema.
        *   Called `Provider.of<PropertyProvider>(context, listen: false).addProperty(newProperty)` to save the new property to the database via the provider. **(COMPLETED)**
4.  **Remove Dummy Data from `RoomProvider` (if applicable)**:
    *   **Completed:** Updated the `Room` model in `lib/rooms/room.dart` to match the `ROOM_TABLE` schema (`id`, `place_id`, `room_name`, `rent_amount`). This involved temporarily removing fields not present in the `ROOM_TABLE` and adding `toDatabaseMap()` and `fromDatabaseMap()` methods.
    *   **Completed:** Updated `lib/database/database_helper.dart` by adding `getRooms()` and `insertRoom()` methods.
    *   **Next:** Modify `lib/providers/room_provider.dart` to remove dummy data and integrate with `ROOM_TABLE` for loading and saving rooms via `DatabaseHelper`. The `updateRoom` method should be removed.
5.  **Remove Dummy Data from `PropertyListingPage`**:
    *   Ensure that `PropertyListingPage` is fully dependent on `PropertyProvider` for its data and does not contain any local dummy `Property` lists. **(COMPLETED - image removed)**
6.  **Address UI Compilation Errors due to Model Simplification**:
    *   **Completed**: Update `PropertyListingPage`: Remove `property.imageUrl` usage and replace it with a generic `Icon(Icons.home)`.
    *   **In Progress**: Update `TakeRentRoomListPage`, `RoomListPage`, `TakeRentPage`, `AddEditRoomPage`:
        *   Remove all references to fields that were removed from the `Room` class (e.g., `roomType`, `lastMeterReading`, `perUnitCost`, `colorSeparator`, `roomRemarks`, `meterNoName`, `waterPlan`, `furnishingType`, `roomSize`, `floor`).
        *   Remove all calls to the `copyWith` method of `Room`.
        *   Remove references to `RentCalculationMethod` enum and related logic.
        *   Simplify `AddEditRoomPage` to only allow editing of `name`, `rent`, and `placeId` (if applicable).
    *   **Completed**: Fix compilation errors in `lib/rooms/room_list_page.dart` by updating `AddEditRoomPage` navigation calls to pass the required `placeId`. Update the `RoomListPage` constructor to accept a `placeId` and pass it down to `AddEditRoomPage`.

**Previous Tasks Completed:**

*   **Database Schema Alignment**: `_onCreate` method in `lib/database/database_helper.dart` has been updated to precisely match the fields, names, and relationships described in the latest "DATABASE RELATIONSHIP & STRUCTURE" text.
*   **Foreign Key Integrity**: `ON DELETE CASCADE` is maintained for foreign key relationships where appropriate.
*   **Basic CRUD Operations**: An example for inserting data into `PLACE_TABLE` (`insertPlace`) and fetching all places (`getPlaces`) has been provided in `DatabaseHelper`.
*   **Compilation Fixes**:
    *   The `google_fonts` import path in `main.dart` has been corrected.
    *   The `instance` getter has been re-introduced in `DatabaseHelper`.
*   **Fix database initialization error in tests**: Add `sqflite_common_ffi` as a dev dependency. Configure `test/unit_test.dart` and `test/widget_test.dart` to initialize `sqfliteFfiInit()` and set `databaseFactory = databaseFactoryFfi;` before running tests that interact with the database.