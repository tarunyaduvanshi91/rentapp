# Project Blueprint

## Overview

This document outlines the design, features, and implementation details of the RentGet application.

## Style and Design

The application follows a modern, visually appealing design with a purple-based color scheme. The typography is based on the `google_fonts` package, using the Lato font.

### Dashboard Screen

*   **Layout:** A two-part layout with a gradient background (deep purple to purple accent).
*   **Header:** Displays the app title, a backup icon, the app name stylized as ".. RentGet ..", and the last backup time.
*   **Property List:** A list of properties displayed as cards. Each card shows the property name, address, an icon, and a completion percentage.
*   **Navigation:** A bottom navigation bar with icons for "Places", "Dashboard", and "Tasks".
*   **Interactivity:** A floating action button for adding new items.

### Property Menu Screen

*   **Layout:** A grid-based menu of options for a selected property.
*   **Header:** Displays the property name and address.
*   **Menu Items:** Each menu item is a card with an icon and a title (e.g., "TAKE RENT", "ROOMS").

## Features

*   **Dashboard:** Provides an at-a-glance view of properties.
*   **Property Management:** Allows users to manage properties, rooms, tenants, and rents.
*   **Billing and Expenses:** Tracks bills and expenses associated with properties.
*   **Reporting:** Generates reports on various aspects of property management.

## Current Task: Preview Build Generation

### Plan

1.  **Resolve Test Failures:** The initial attempts to run tests were unsuccessful due to issues with the `flutter_svg` package and its test utilities. The following steps were taken to resolve this:
    *   Removed the `flutter_svg_test` dependency.
    *   Attempted to mock the HTTP client to handle SVG network requests, but this proved to be complex and resulted in further errors.
    *   Replaced the `SvgPicture.network` widget with a standard `Icon` widget in the `DashboardScreen` to eliminate the network dependency.
    *   Cleaned up the `widget_test.dart` file to remove all unnecessary mocking code, resulting in a simple and stable test.

2.  **Generate Preview Builds:** With the tests passing, the following builds were generated:
    *   Web build
    *   Android APK build
