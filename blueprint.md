# 📱 Rent Collect App – Complete Plan

## 🎯 App Purpose

A mobile app to **manage properties, rooms, tenants, rent collection, and receipts**, with monthly billing and balance tracking.

---

## 💡 Current Progress

*   **Property Management:** Add and view properties.
*   **Room Management:** Add and view rooms within a property.
*   **Tenant Management:** Add and view tenants.
*   **Bill Generation:** Generate a bill for an occupied room with a detailed breakdown of charges.
*   **Basic Navigation:** Bottom navigation bar to switch between Properties, Tenants, and Dashboard.
*   **Dashboard:** Basic dashboard with stats on total properties, total rooms, available rooms, and occupied rooms.
*   **State Management:** Implemented a `RoomProvider` to manage the list of rooms and share it across the app.
*   **PDF Generation:** The app can now generate and save PDF receipts.
*   **Search and Filter:** The `RoomListPage` now has a search bar to filter rooms by tenant name or room name.
*   **Share Receipt:** The app can now share the generated PDF receipt via WhatsApp or other messaging apps.

### Features Implemented

*   **Property List Page:** Displays a list of properties with their name and address.
*   **Room List Page:** Displays a list of rooms for a selected property, including room name, type, rent, and tenant name. It also includes a search bar to filter rooms by tenant name or room name.
*   **Take Rent Page:**
    *   Displays a list of rooms with their rent details.
    *   Calendar to switch between months.
    *   Filter chips to filter rooms based on their payment status (All, Paid Fully, Paid Partially, Not Paid).
    *   Expandable card to show detailed rent calculation when a new reading is entered.
    *   Bottom navigation bar to switch between Rooms, Stats, and Utility.
*   **Receipt Generation:**
    *   Generated receipt page with detailed bill breakdown.
    *   Download receipt as a PDF.
    *   Share receipt via WhatsApp or other messaging apps.

---

## 🎨 UI/UX Design

*   **Modern and Intuitive:** The app will have a clean and modern design, with a focus on user experience.
*   **Responsive:** The app will be responsive and adapt to different screen sizes.
*   **Colors:** The app will use a color palette based on the screenshots provided by the user.
*   **Typography:** The app will use the Poppins font from Google Fonts for a clean and readable look.
*   **Icons:** The app will use Material Design icons to enhance the user's understanding of the app's features.

---

## 🧩 Core Modules (High Level)

1.  **Property Management**
2.  **Room Management**
3.  **Tenant Management**
4.  **Take Rent (Rent Collection)**
5.  **Receipt / Bill Generation**
6.  **Dashboard & Stats**
7.  **Settings & Utilities**

---

## 1️⃣ Property Module

### Features

*   Add Property
*   Edit / Delete Property
*   View Property Details

### Property Fields

*   Property Name
*   Address
*   Owner Name
*   Mobile Number
*   Email (optional)
*   Electricity Rate (₹/unit)
*   Water Charges (monthly)
*   WiFi / Other Charges
*   Bill Generation Day

📌 **Each property contains multiple rooms**

---

## 2️⃣ Room Management Module

### Features

*   List Available Rooms
*   Add New Room
*   Edit Room Details
*   Room Availability Status

### Room Fields

*   Room No / Name (A-1, A-2, etc.)
*   Floor (optional)
*   Rent Amount
*   Deposit Amount
*   Electricity Meter No
*   Previous Meter Reading
*   Room Status
    *   🟢 Available
    *   🔴 Occupied

📌 **Room → Assigned to one tenant at a time**

---

## 3️⃣ Tenant Management Module

### Features

*   Add Tenant
*   Assign Tenant to Room
*   Update Tenant
*   Vacate Tenant

### Tenant Fields

*   Tenant Name
*   Mobile Number
*   ID Proof (optional)
*   Move-in Date
*   Room Assigned
*   Deposit Paid

---

## 4️⃣ Take Rent Module (Main Screen like your screenshot)

### Rent Listing Screen

Shows **all rooms with rent status**:

*   Room No
*   Tenant Name
*   Old Balance
*   Current Month Rent
*   Electricity Units Used
*   Paid Amount
*   Pending Amount

### Filters

*   All Rooms
*   Paid Fully
*   Paid Partially
*   Not Paid

### Search

*   Search by room name or tenant name.

### Rent Calculation Includes

*   Room Rent
*   Electricity Charges
*   Water Bill
*   WiFi / Internet
*   House Cleaning
*   Old Balance

📌 **Auto total calculation (like your screenshot)**

---

## 5️⃣ Take Rent – Collect Rent Flow

### Steps

1.  Select Property
2.  Select Room
3.  Enter:
    *   Current Meter Reading
    *   Paid Amount
    *   Payment Mode (Cash / UPI / Bank)
4.  App auto-calculates:
    *   Units Consumed
    *   Electricity Amount
    *   Total Bill
    *   Balance Due
5.  Click **Generate Receipt**

---

## 6️⃣ Receipt / Bill Generation Module

### Receipt Features (as per screenshot)

*   Property Details
*   Bill No (Auto Increment)
*   Month & Date
*   Room No & Tenant Name
*   Item-wise Charges:
    *   Rent
    *   Electricity
    *   Water
    *   Internet
    *   Cleaning
    *   Old Balance
*   Grand Total
*   Paid Amount
*   Balance Due

### Receipt Actions

*   View Receipt
*   Download PDF
*   Share via WhatsApp
*   Print (optional)

### Implementation

The receipt is generated as a PDF using the `pdf` and `path_provider` packages. The `generatePdf` function in `lib/receipts/pdf_generator.dart` creates the PDF and saves it to the device's temporary directory. The `share_plus` package is used to share the generated PDF file.

📌 **Anytime generate receipt for any month**

---

## 7️⃣ Dashboard & Stats

### Dashboard Shows

*   Total Properties
*   Total Rooms
*   Available Rooms
*   Occupied Rooms
*   Total Rent Collected
*   Pending Amount

### Implementation

The dashboard is implemented using a `DashboardPage` widget. The stats are calculated based on the list of rooms provided by the `RoomProvider`.

### Monthly Stats

*   Month-wise collection
*   Tenant-wise pending dues

---

## 8️⃣ Utility & Settings Module

### Utilities

*   Electricity Unit Rate
*   Fixed Charges Setup
*   Payment Modes
*   Receipt Format Settings

### App Settings

*   Currency
*   Language
*   Backup / Restore
*   Export Reports (PDF / Excel)

---

## 🔐 User Roles (Optional – Future)

*   Owner
*   Manager
*   Accountant

---

## 🛠️ Tech Stack (Suggested)

### Mobile App

*   **Android First**
    *   Flutter

### Backend

*   Firebase

### PDF Generation

*   `pdf`
*   `path_provider`
*   `share_plus`

### State Management

*   Provider

---

## 🚀 Phase-wise Development Plan

### Phase 1 (MVP)

*   [x] Add Property
*   [x] Add Room
*   [x] Add Tenant
*   [x] Take Rent
*   [x] Generate Receipt

### Phase 2

*   [x] Dashboard
*   [x] Filters & Reports
*   [x] WhatsApp Receipt Sharing
*   [x] PDF Receipt Generation

### Phase 3

*   [ ] Multi-user
*   [ ] Cloud Backup
*   [ ] Export Reports

---
