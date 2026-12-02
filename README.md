# Personal Planner

![Setup](screenshot.jpeg)

An interactive Flutter planner created for Laboratory Activity 4. The app lets
the user create a task, choose its priority, review it on a summary screen, and
mark it as completed.

## Features

- Required title validation with `Form` and `TextFormField`
- Description input managed by `TextEditingController`
- Low, Medium, and High priority dropdown with matching colors
- Form reset from the app bar or bottom action
- Data passed to the summary screen with `Navigator.push`
- Return to editing with `Navigator.pop`
- Completion confirmation and dynamic status using `setState`
- Responsive, scrollable Material 3 layout

## Run the project

```sh
flutter pub get
flutter run
```

Run the automated widget tests with:

```sh
flutter test
```
