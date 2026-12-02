# Laboratory Activity 4 Reflection

## 1. What is the role of `setState()` in Flutter, and how did you use it?

`setState()` tells Flutter that data owned by a `StatefulWidget` has changed and
that the affected interface should be rebuilt. I used it when the selected
priority changes, when the form is reset, and when a task becomes completed.

## 2. How does Flutter handle user input in the application?

The application accepts input through `TextFormField` widgets. A
`TextEditingController` reads and manages the title and description, while a
`DropdownButtonFormField` handles the priority. The form validator checks the
title before the task can be saved.

## 3. What is the purpose of `Navigator.push()` and `Navigator.pop()`?

`Navigator.push()` adds the summary screen to the navigation stack and passes
the created task to it. `Navigator.pop()` removes the summary screen and returns
the user to the existing creation screen, where the entered values remain
available for editing.

## 4. Why is form validation important in mobile development?

Validation prevents missing or invalid information from entering the app's
workflow. It gives the user a clear message near the relevant field and avoids
showing an incomplete task on the summary screen.

## 5. What difficulties did you encounter, and how did you resolve them?

The main challenge was keeping state on the correct screen. The task form state
stays on the creation screen, while completion state belongs to the summary
screen. Separating the app into a task model and two focused `StatefulWidget`
screens made the data flow predictable and allowed each interaction to be
tested independently.
