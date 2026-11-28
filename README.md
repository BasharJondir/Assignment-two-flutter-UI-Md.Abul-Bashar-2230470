# Assignment 2 - Flutter UI

A complete, high-fidelity Flutter implementation of the Assignment 2 mobile app based on the Figma design.

## Student Information
- **Student Name:** Md.Abul Bashar
- **Avatar Initials:** AB
- **Student ID:** 2230470
- **Email:** 2230470@iub.edu.bd
- **Phone:** 01770327013
- **Department:** Computer Science and Engineering (CSE)
- **Semester:** 12th Semester

---

## App Overview & Architecture

The application implements a 4-page student productivity and course management experience using Flutter Material 3 with full **Light Mode and Dark Mode support**.

### Navigation & Theme
- Bottom navigation is powered by `PageView` + `PageController`.
- **Dynamic Theme Management:** The Dark Mode toggle in the Profile Preferences instantly switches the entire application between Light Theme and Dark Theme via `themeModeNotifier`.
- Navigation bar styling dynamically adjusts to both themes with tailored active pills, high-contrast typography, and crisp borders.

---

## Pages Implemented

### 1. Page 1: Home (`HomeScreen`)
- Header with avatar (`AB`), greeting (`"Good morning,"`), and name (`"Md.Abul Bashar"`).
- Notification icon button with badge dot.
- Responsive weekly calendar strip (Mon 9 - Sun 15) highlighting Friday 13.
- Today's Study Goal gradient card (`"2h 15m of 3h"`, 75% progress track, streak info).
- Due Soon task cards with vertical priority indicator bars (High & Medium) and a `"See all"` quick-navigation link.
- Horizontally scrollable timetable cards (`CSE 464`, `MAT 212`, `CSE 303`).

### 2. Page 2: Tasks (`TasksScreen`)
- Real-time search filter for tasks and courses.
- Grouped sections: `TODAY · FRI, 13 NOV` and `TOMORROW · SAT, 14 NOV`.
- Interactive checkboxes with instant completion toggle and strikethrough styling.
- Urgency indicators (`11:59 PM` in red) and priority pills (`High`, `Medium`, `Low`).
- Floating Action Button (FAB) with an "Add New Task" bottom sheet modal.

### 3. Page 3: Profile (`ProfileScreen`)
- Student identity card with initials `AB`, name, and student ID.
- Personal details card:
  - Student ID: `2230470`
  - Email: `2230470@iub.edu.bd`
  - Phone: `01770327013`
  - Department: `Computer Science and Engineering (CSE)`
  - Semester: `12th Semester`
- Preferences card:
  - Notifications toggle switch
  - Study reminder time picker
  - **Dark mode toggle switch (fully functional across the entire app)**
- Log out button with confirmation dialog.

### 4. Page 4: Progress (`ProgressScreen`)
- Week selector card (`"This week · 9 to 15 Nov"`).
- Summary cards: Studied (`9h 21m`), Tasks done (`14`), Streak (`6 days`).
- Weekly goal card with 78% progress bar and performance badge (`+18% vs last week`).
- Course progress cards: **CSE 464** (72%), **CSE 303** (58%), **MAT 212** (84%).

---

## How to Run

1. Open terminal and navigate to the project directory:
   ```powershell
   cd "C:\Users\basha\OneDrive\Desktop\Assignment 2 Mobile App"
   ```

2. Run tests:
   ```powershell
   flutter test
   ```

3. Launch in Chrome:
   ```powershell
   flutter run -d chrome
   ```
