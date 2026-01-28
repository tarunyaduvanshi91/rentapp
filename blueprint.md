# RentGet Blueprint

## Overview

RentGet is a mobile application designed to simplify property and rent management. It allows users to manage their properties, rooms, and tenants, as well as track rent payments and expenses.

## Features

### Property and Room Management

*   **Add, Edit, and View Properties:** Users can add their properties with details such as name, address, and an image.
*   **Add, Edit, and View Rooms:** For each property, users can add and manage individual rooms, specifying the room name, type (e.g., Single, Double), rent amount, and electricity unit rate. The room details screen is being updated to include more fields.

### Rent Calculation

*   **Dynamic Rent Calculation:** The "Take Rent" feature allows users to enter the number of electricity units consumed. The total rent is then automatically calculated by adding the base rent and the electricity charges (units * rate).
*   **Real-time Updates:** The rent receipt is updated in real-time as the user inputs the electricity units, providing immediate feedback.

## Project Structure

```
lib/
├── providers/
│   ├── room_provider.dart
│   └── property_provider.dart
├── rooms/
│   ├── room.dart
│   ├── add_edit_room_page.dart
│   └── room_list_page.dart
├── rent/
│   ├── take_rent_page.dart
│   └── take_rent_room_list_page.dart
├── property/
│   ├── property.dart
│   ├── property_listing_page.dart
│   ├── property_menu_page.dart
│   └── add_property_page.dart
├── tenants/
│   └── tenant.dart
├── stats/
│   └── stats_page.dart
├── utility/
│   └── utility_page.dart
├── home_page.dart
└── main.dart
```
## UI and Styling

*   **Theme:** The app uses a `deepPurple` primary color swatch with the `Lato` font from Google Fonts for a clean and modern look.
*   **Components:** The UI is built with standard Material Design components, including `Card`, `ListTile`, `TextField`, and `ElevatedButton`.
*   **Layout:** The app uses a bottom navigation bar for top-level navigation between properties, stats, and utilities.

## Navigation

1.  **Home Page:** The app opens to the `HomePage`, which displays a list of properties.
2.  **Property Menu:** Tapping on a property navigates to the `PropertyMenuPage`, which provides options to "Take Rent," view "Rooms," and other actions.
3.  **Take Rent:**
    *   From the `PropertyMenuPage`, the user can tap "TAKE RENT" to go to the `TakeRentRoomListPage`.
    *   This page lists all rooms in the selected property, and the user can search for a specific room.
    *   Tapping on a room navigates to the `TakeRentPage`.
4.  **Rooms:**
    *   From the `PropertyMenuPage`, the user can tap "ROOMS" to go to the `RoomListPage`.
    *   This page displays a list of all rooms, and the user can add a new room or edit an existing one.
    *   Tapping "Add Room" or an existing room opens the `AddEditRoomPage`.
5.  **Add Property:**
    *   From the `PropertyListingPage` (or similar property listing screen), tapping the "Add Property" button navigates to the `AddPropertyPage`.

## Current Task: Implement "Add A Place" Screen

**Plan:**

1.  **Create `lib/property/add_property_page.dart`:** Implement a new Flutter page named `AddPropertyPage` to match the provided screenshot.
2.  **Scaffold and AppBar:**
    *   Set up a `Scaffold` with an `AppBar`.
    *   Include a back arrow icon.
    *   Set the title to "Add A Place" with a subtitle "Property".
    *   Add a "Save" button to the `AppBar`.
3.  **Tab Bar:**
    *   Implement a `TabBar` within the `AppBar`'s `bottom` property, with tabs for "Place Info" and "Rent Receipt". "Place Info" should be the default selected tab.
4.  **Collapsible Sections:**
    *   Use `ExpansionTile` or similar widgets to create collapsible sections for "Place Details" and "Owner Details".
5.  **"Place Details" Section Fields:**
    *   **"Select Icon & Type":** A custom input widget showing "House" with an icon and an arrow, simulating a selection.
    *   **"Place Name *":** A `TextFormField` with a hint "Enter A Unique Place Name" and a character counter (0/25).
    *   **"Address":** A `TextFormField` for the address with a character counter (0/130).
    *   **"Take Rent Of *":** Radio buttons for "Previous Month (Post-Paid Mode)" and "Current Month (Pre-Paid Mode)", along with an info icon.
6.  **"Owner Details" Section Fields:**
    *   **"Owner Name":** A `TextFormField`.
    *   **"Mobile No":** A `TextFormField` with a hint "You can Add 2 No's".
    *   **"Email ID":** A `TextFormField`.
    *   **"WebSite":** A `TextFormField`.
7.  **Save Button Functionality:**
    *   Implement a `_saveForm` method in `AddPropertyPage`.
    *   Add a `GlobalKey<FormState>` to manage the form state.
    *   Wrap the form fields within a `Form` widget, associating it with the `GlobalKey`.
    *   Connect the `onPressed` handler of the "Save" button in the `AppBar` to call the `_saveForm` method. This method will handle validation, data extraction, and navigation.
8.  **Styling:**
    *   Apply appropriate colors, padding, font styles, and rounded corners to visually match the provided screenshot. Leverage existing styles from `lib/style.dart` where suitable, and define new styles as needed for specific components.
9.  **State Management for Properties:**
    *   Implement state management for properties using `provider`.
    *   Create `lib/providers/property_provider.dart` with a `ChangeNotifier` to hold a list of `Property` objects and methods to add properties.
    *   Update `main.dart` to provide this `PropertyProvider`.
    *   Modify `PropertyListingPage` to consume properties from the provider using `Provider.of<PropertyProvider>(context)`.
    *   Modify `AddPropertyPage` to add new properties to the provider using `Provider.of<PropertyProvider>(context, listen: false).addProperty(newProperty)`.

## Current Task: Update "Edit Room" Screen

**Plan:**

1.  **Update `lib/rooms/room.dart`:** Add new fields to the `Room` class to store the additional details from the new "Edit Room" screen design.
    *   `colorSeparator`
    *   `roomType`
    *   `roomRemarks`
    *   `rentCalculationMethod`
    *   `electricityType`
    *   `meterNo`
    *   `perUnitCost`
    *   `meterReading`
    *   `waterPlan`
    *   `furnishingType`
    *   `roomSize`
    *   `floor`
2.  **Update `lib/rooms/add_edit_room_page.dart`:** Redesign the UI of the page to match the provided screenshot. This will involve:
    *   Using `ExpansionTile` or similar widgets for collapsible sections.
    *   Adding `TextFormField`, `DropdownButtonFormField`, and `RadioListTile` widgets for the new fields.
    *   Structuring the form with appropriate layouts (`Card`, `Column`, `Row`, `Padding`).
3.  **Update `lib/rent/take_rent_page.dart`:** Modify the rent calculation logic.
    *   The page will now use the `meterReading` stored in the `Room` object as the "last reading".
    *   The user will input the "current reading" to calculate the units consumed.

## Current Task: Fix `Property` Class Fields and Test

**Plan:**

1.  **Update `lib/property/property.dart`:** Add `ownerName`, `mobileNo`, `emailId`, and `website` as nullable `String?` fields to the `Property` class.
2.  **Update `lib/property/property.dart`:** Ensure all fields (including the newly added ones) are included in the constructor with appropriate `required` or optional status.
3.  **Update `lib/property/add_property_page.dart`:** In the `_saveForm` method, ensure that all the `TextEditingController` values (`_ownerNameController.text`, `_mobileNoController.text`, etc.) are passed to the `Property` constructor for the corresponding new fields.
4.  **Update `lib/providers/property_provider.dart`:** Update the constructor calls for the dummy `Property` objects in `_properties` to include `rentMode` and the new nullable fields (e.g., `ownerName: null`, `mobileNo: null`).
5.  **Re-run Tests:** Execute unit tests to ensure all compilation errors are resolved and existing tests pass.
6.  **Create Web Build:** If tests pass, proceed with creating the Flutter web build.