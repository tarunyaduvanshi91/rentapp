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
│   └── room_provider.dart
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
│   └── property_menu_page.dart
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
