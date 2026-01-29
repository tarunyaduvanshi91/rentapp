# RentApp Blueprint

## Overview

This document outlines the design, features, and development plan for the RentApp application. The goal is to create a modern, visually appealing, and user-friendly mobile application for browsing and renting properties.

## Style and Design

*   **Theme:** The application uses a Material 3 theme with a custom color scheme, supporting both light and dark modes.
*   **Typography:** The `google_fonts` package provides consistent and elegant text styles (Oswald for headings, Open Sans for body).
*   **Layout:** The layout is clean, with ample whitespace and intuitive navigation. Interactive elements have subtle shadows and glow effects.

## Features Implemented

*   **Theme Toggle:** A user-facing switch to toggle between light, dark, and system theme modes.
*   **Core Project Setup:** A new, clean Flutter project has been created, and a successful build has been achieved.

## Current Plan: Feature Development

1.  **Add `go_router`:** The `go_router` package will be added for robust and declarative navigation.
2.  **Create Data Model:** A `Property` model will be created to represent the data for each rental property.
3.  **Implement Property List Screen:** A new screen will be developed to display a list of rental properties using dummy data.
4.  **Implement Property Detail Screen:** A new screen will be created to show detailed information for a selected property.
5.  **Configure Routing:** The `go_router` will be configured to handle navigation between the home screen, property list, and property detail screens.
