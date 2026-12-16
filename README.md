<h1 align="center">Forms and Navigation</h1>

<p align="center">A Flutter app with a validated sign-up form, bottom tabs and a course list that opens a detail page.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/MOBPROG-Lab%2003-8A2BE2" alt="MOBPROG Lab 03">
  <img src="https://img.shields.io/badge/status-done-brightgreen" alt="status done">
</p>

<p align="center">
  <img src="https://media.tenor.com/EZy-3Txy0CwAAAAM/miku-miku-hatsune.gif" width="300">
</p>

## Author

| | |
|---|---|
| **Name** | Arnold Dela Cruz |
| **Section** | BSIT251D |
| **Course** | MOBPROG, Mobile App Development (Flutter) |
| **Exercise** | Lab 03: Forms and Navigation |

## What it does

- Takes sign-up details in a `Form` with five `TextFormField`s
- Checks each field with its own top-level validator function
- Shows a spinner for one second, then an "Account created" `SnackBar`
- Has a Material 3 `NavigationBar` with Courses, Search and Profile tabs
- Opens a course with `context.push('/courses/:id')` using `go_router`
- Shows "Course not found" when the id is unknown
- Asks for confirmation with an `AlertDialog` before Enroll and Sign out

## Sample output
<p align="center">
  <img src="https://i.imgur.com/Xi9JHsJ.png" width="200">
  <img src="https://i.imgur.com/L5RgYUf.png" width="200">
  <img src="https://i.imgur.com/oTPnL2Z.png" width="200">
  <img src="https://i.imgur.com/2ZoZsxH.png" width="200">
  <img src="https://i.imgur.com/Ao2LpcJ.png" width="200">
  <img src="https://i.imgur.com/Kh8ReVe.png" width="200">

  
</p>
