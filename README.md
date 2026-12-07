# Isopods

### Team Members:

- **Sydney Wyman:** food inventory screen (US2), filtering by food type (US4), repository folder structure
- **Caleb Sarmiento:** Add Food form (US1), expiration date picker (US6)
- **Farouk Boudjemaa:** build setup, tests, and CI, sorting (US9), editing expiration dates (US8), demo data script
- **Everyone:** README and documentation

## Project Purpose
The purpose of our project is to build a system that lets users keep track of expiration dates for their food to help them reduce waste. Users will log food items in the app and enter or scan the expiration date to attach alongside the entry. The system will store each logged food item and notify the user when expiration dates are near and when they are expired. By providing this functionality, our system will solve the problem of keeping track of many expiration dates to avoid waste.

## Implementation Details

### Tech Stack

| **Layer**                | **Technology**                        | **Justification**                                                                                                                                                                                                                                                                |
|--------------------------|---------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Language(s)              | Java (backend), TypeScript (frontend) | Our team has the most experience with Java, so we can build the backend logic quickly. TypeScript has type checking like Java, which will help us keep the code and data consistent between the client and server.                                                               |
| Frontend                 | React Native (Expo)                   | We have some experience making UIs with React. This also allows us to easily test and package the app for both iOS and Android. React Native builds our ‘UserInterface’ subsystem, and Expo’s camera access supports the ‘CameraRollHandler’ for attaching photos to food items. |
| Backend                  | Javalin                               | There is very minimal setup to launch a server and the code is regular Java, so it will be familiar to work with.                                                                                                                                                                |
| Database                 | PostgreSQL                            | Serves as our ‘FoodInventoryDatabase’ subsystem, giving us one central database so data stays consistent. Since the client can only reach it through the backend, it supports DG3 (Security). For now, food items are stored in memory until PostgreSQL is connected.           |
| APIs / External Services | Expo Push Notification Service        | Expo’s push notification service allows us to easily send expiration reminders to both iOS and Android.                                                                                                                                                                          |
| Deployment / Housing     | Railway                               | The backend server and database can be hosted on a free tier, so the whole team can access the deployment. Expo already handles building the mobile app for us.                                                                                                                  |
| Build & Testing | Maven, JUnit, GitHub Actions | Maven builds the backend and runs its JUnit tests. GitHub Actions runs the build and tests on every pull request into `main`. |

### Subsystem Decomposition

<img width="1123" height="631" alt="image" src="https://github.com/user-attachments/assets/b27c5b5b-0c01-41b4-9652-ed94e48c5a4a" />

### Subsystem File Structure

- ExternalServices: `backend/src/main/java/isopods/data/externalservices/ExternalServices.java`
- FoodInventoryDatabase: `backend/src/main/java/isopods/data/foodinventorydatabase`
- FoodInventoryViewer: `backend/src/main/java/isopods/logic/foodinventoryviewer`
- FoodItemAdder: `backend/src/main/java/isopods/logic/fooditemadder`
- RecipeViewer: `backend/src/main/java/isopods/logic/recipeviewer`
- UserInterface: `mobile/src/userinterface`

### Deployment Diagram

<img width="1122" height="462" alt="Sprint_4_UML drawio" src="https://github.com/user-attachments/assets/1b776f74-2020-45d1-a15c-65779f9f5c69" />


## Installation Instructions

### Prerequisites
- [Git](https://git-scm.com/downloads)
- Java 25 or newer
- [Node.js](https://nodejs.org/) 22.13 or newer
- One way to open the app: a phone with the SDK 58 version of Expo Go, an Android emulator, or the iOS Simulator

### Running the backend
1. Clone this repository and open a terminal in `Isopods_CS1530/backend`.
2. Build the backend and run its tests with `.\mvnw.cmd verify` on Windows or `./mvnw verify` on Mac/Linux.
3. Start the server and console with `.\mvnw.cmd compile exec:java` on Windows or `./mvnw compile exec:java` on Mac/Linux, and leave this terminal open. The food inventory list is served at http://localhost:7070/api/items. Add `?sort=asc` or `?sort=desc` to sort it by expiration date. Send `PATCH /api/items/{id}` with `{"expirationDate": "2026-12-01"}` to change an item's expiration date.
4. In the same terminal, use `add <name> <food type> <storage location> <expiration year> <expiration month> <expiration day> <path to image (this is optional)>` to add food items. Names can't contain spaces (use `greek-yogurt`). Food types: `produce`, `meat`, `seafood`, `dairy-eggs`, `bread-bakery`, `grains-pasta`, `canned-jarred`, `condiments-sauces`, `snacks`, `sweets`, `beverages`, `other`. Example: `add milk dairy-eggs refrigerator 2026 12 5`
5. Use `view` to see a list of all food items.

Food items are stored in memory, so they are cleared when the server stops.

### Running the mobile app
1. Start the backend (steps above) and leave it running.
2. Open a second terminal in `Isopods_CS1530/mobile` and run `npm install`, then `npx expo start`.
3. Open the app in one of these ways:
    - **On a phone:** Install **Expo Go** from the App Store or Google Play. Your phone and computer must be on the same Wi-Fi network. Then scan the QR code shown by `npx expo start`.
   - **Android emulator:** Start an emulator from Android Studio's Device Manager, run `adb reverse tcp:7070 tcp:7070` so it can reach the backend, then press `a` in the Expo terminal.
   - **iOS Simulator (Mac only, requires Xcode):** Press `i` in the Expo terminal.

### Loading demo data
To load sample data, start the backend, then run `powershell -ExecutionPolicy Bypass -File .\demo.ps1` from `backend/` in a second terminal. This only works on Windows.

## Current Functionality

**Add Food (US1):** The app's home screen has a floating action button in the bottom right-hand corner labeled "+ Add Food" that when pressed, displays the "Add Food" form. This form has input fields for the new food item's name, options for food type, options for storage location, and a calendar input for the expiration date. Once all fields are filled, the user can confirm by pressing the "Confirm" button or press the "Cancel" button to go back. If the user doesn't fill out all the fields, or filled a field incorrectly, the form highlights those fields with a red outline and displays a message underneath the field.

**View Food Inventory (US2):** The app's home screen lists every saved food item with its
name, food type, storage location, expiration date, and a placeholder image. Each item shows
a status badge with a label, an icon, and a color: Fresh (green), Expiring Soon (orange, within 3 days), or Expired (red).
Pull down to refresh the list.

**Filter by Food Type (US4):** Tap **Filter** above the list to choose one or more food types
(e.g., Dairy & Eggs and Meat). The list then shows only items of those types, and the button shows
how many filters are active. If nothing matches, the screen says so and offers to clear the filter.
Tap **Clear** to show all items again.

**Enter Expiration Date Manually (US6):** The "Add Food" form allows the user to keep track of food item expiration dates by entering it using an intuitive calendar UI to select a valid and exact day, month, and year.

**Edit Expiration Date (US8):** Tapping a food item opens a date picker to choose a new expiration date. On iPhone, a calendar appears with "Save" and "Cancel" buttons; on Android, the system date dialog opens. After saving, the item's date and its Fresh / Expiring Soon / Expired badge update. Canceling leaves the date unchanged.

**Sort by Expiration Date (US9):** Tap **Sort by date** on the right of the filter bar to show the soonest-expiring items first. Tap again for latest first, and once more to return to the original order. Sorting only changes the order shown, not the saved items.


## Generative AI Usage Disclaimers

### We used Generative AI to:
- check our Deployment Diagram
- create the Food Inventory Screen
- help write the code for the food filters
- create the Add Food form UI
- help write the code for the add food functionality
- help write the code for sorting and editing expiration dates
