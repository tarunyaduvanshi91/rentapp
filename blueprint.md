# 📱 Rent Collect App – Complete Plan

## 🎯 App Purpose

A mobile app to **manage properties, rooms, tenants, rent collection, and receipts**, with monthly billing and balance tracking.

---

## 🎨 UI Analysis from Video

Based on the provided video, the app has a **clean, card-based rent collection flow**.

### Overall Design Language

*   **Material-style UI**
*   Light background
*   Rounded cards
*   Clear typography (similar to Poppins / Roboto)
*   Color-coded payment status (Paid / Due / Partial)

---

## 💻 Screen Layout from the Video

### A. Home / Take Rent Screen (Main Focus)

**Top Section**

*   App title / Property name
*   Month selector (← Jan 2026 →)
*   Calendar-style month switch

**Filter Section**

*   Chips / Tabs:
    *   `All`
    *   `Paid`
    *   `Partial`
    *   `Not Paid`
*   Active filter highlighted with accent color

**Room / Tenant List (Scrollable)**
Each item is shown as a **card**:

**Card Contents**

*   Room Name (e.g. Room 101)
*   Tenant Name
*   Monthly Rent
*   Paid Amount
*   Due Amount (highlighted in red if unpaid)
*   Status badge:
    *   ✅ Paid
    *   ⚠️ Partial
    *   ❌ Not Paid

**Expandable Behavior**

*   Tap card → expands
*   Shows:
    *   Rent calculation
    *   Previous balance
    *   Current payment input
    *   Remaining balance

### B. Rent Entry (Expandable Card)

Inside expanded card:

*   Previous Due
*   Current Month Rent
*   Total Payable
*   Input field: “Enter Paid Amount”
*   Auto-calculation:
    *   Remaining balance
*   Action buttons:
    *   **Save Payment**
    *   **Generate Receipt**

### C. Bottom Navigation (Visible in video)

Bottom Nav with icons:

*   🏠 Rooms
*   📊 Stats
*   🧾 Utility / Receipts

---

## ✨ Features Identified from the Video

### Core Features

✔ Month-wise rent tracking
✔ Room-wise payment status
✔ Partial payment support
✔ Auto due calculation
✔ Expandable rent detail view
✔ Clean filter system

### UX Features

✔ Minimal taps to collect rent
✔ Visual status indicators
✔ Fast month switching
✔ Card-based interaction

---

## 🚀 Enhancements You Can Add (Strong Recommendations)

### 🔹 1. Smart Dashboard (Upgrade)

Add a top dashboard summary:

*   Total Expected Rent
*   Total Collected
*   Total Due
*   Collection % (progress bar)

### 🔹 2. Tenant History Drawer

Tap tenant name → open bottom sheet:

*   Payment history
*   Receipts list
*   Outstanding balance trend

### 🔹 3. Auto Reminder System

*   WhatsApp reminder button on unpaid cards
*   Scheduled monthly reminder
*   Message template auto-filled

### 🔹 4. Receipt Enhancements

*   QR code on receipt
*   Property logo
*   Digital signature
*   Watermark: “Paid / Unpaid”

### 🔹 5. Advanced Filters

Add:

*   Overdue (>30 days)
*   High due amount
*   Recently paid

### 🔹 6. Offline-first Mode

*   Allow rent entry without internet
*   Sync when online

---

## 📋 Suggested Screen List (Final App Structure)

1.  Splash Screen
2.  Property List
3.  Room List
4.  **Take Rent (Main Screen – from video)**
5.  Expanded Rent Detail
6.  Receipt Preview
7.  Receipt PDF
8.  Stats & Reports
9.  Tenant Profile
10. Settings

---

## 🛠️ Tech Stack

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

## 📈 Phase-wise Development Plan

### Phase 1 (MVP)

*   [x] Add Property
*   [x] Add Room
*   [x] Add Tenant
*   [x] Take Rent
*   [x] Generate Receipt

### Phase 2

*   [x] Dashboard
*   [ ] Filters & Reports
*   [ ] WhatsApp Receipt Sharing
*   [x] PDF Receipt Generation

### Phase 3

*   [ ] Multi-user
*   [ ] Cloud Backup
*   [ ] Export Reports
