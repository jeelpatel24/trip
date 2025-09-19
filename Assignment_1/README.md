# Travel Journal Assignment - README

## Overview
This project implements a single-screen SwiftUI **Travel Journal** app that allows users to enter trip details (title, location, start date, end date, and notes) and preview them in an alert upon saving.  

The app includes:
- Live input validation  
- A live character counter for notes  
- Support for both **Light** and **Dark** modes  

---

## File Structure
- **ContentView.swift**: Contains the main UI, form logic, validation, and alert display.  
- **ViewModifiers.swift**: Defines custom view modifiers (`TitleStyle` and `CardStyle`) for styling.  
- **README.md**: This documentation file.  

---

## Form Fields and Validation Logic

The form includes the following fields:

- **Title (TextField)**  
  - Requires at least **2 characters**.  
  - Shows an error message if invalid.  

- **Location (TextField)**  
  - Requires at least **2 characters**.  
  - Shows an error message if invalid.  

- **Start Date (DatePicker)**  
  - Must be on or before the **End Date**.  
  - Shows an error if invalid.  

- **End Date (DatePicker)**  
  - Must be on or after the **Start Date**.  

- **Notes (TextEditor)**  
  - Optional field.  
  - Soft limit of **250 characters**.  
  - Displays a live counter (`currentCount/250`).  
  - Shows an error if exceeded.  

---

## Validation Details
- Validation is **live** and updates as the user types or selects dates.  
- Error messages appear in **red** below the respective fields when invalid.  
- The **Save** button is disabled (grayed out) until all validation rules pass.  
- The **Reset** button clears all fields to default values (empty strings and current date).  

---

## Alert Message Construction
When the user taps **Save**, an alert titled **"Trip Saved"** appears with:

- **Title**: The entered trip title  
- **Location**: The entered location  
- **Date Range**: Formatted using `DateFormatter` with *medium date style*  
  - Example: `Sep 18, 2025 to Sep 20, 2025`  
- **Duration**: Number of days between start and end date (minimum **1 day**) using `Calendar.dateComponents`  
- **Notes**: Truncated to **150 characters** with `"..."` appended if longer  

The alert includes an **OK** button to dismiss it.  

---

## Code Structure

- **Layout**  
  - `VStack` for vertical arrangement  
  - `HStack` for buttons  
  - `ZStack` for placeholder text in the TextEditor  
  - `ScrollView` ensures accessibility on smaller screens  

- **Custom Modifiers (ViewModifiers.swift)**  
  - `TitleStyle`: Applies large title font, bold weight, and padding  
  - `CardStyle`: Adds padding, background, rounded corners, and shadow  

- **State Management**  
  - Uses `@State` variables for form inputs and alert visibility  

- **Comments**  
  - Inline comments in `ContentView.swift` explain key logic (validation, date formatting, etc.)  

- **Light/Dark Mode**  
  - Styled to work seamlessly in both modes using system colors (`Color(.systemBackground)`)  
