cd ~/Pictures/campus_app
cat > README.md << 'EOF'
<h1 align="center">Campus App</h1>

<p align="center">A Flutter app with a validated sign-up form, bottom tabs and a course list that opens a detail page.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/MOBPROG-Lab%2003-8A2BE2" alt="MOBPROG Lab 03">
  <img src="https://img.shields.io/badge/status-done-brightgreen" alt="status done">
</p>

<p align="center">
  <img src="https://64.media.tumblr.com/8c2c217d7bd6b177c12149a4b2921f00/4e3e095f686f9c60-65/s500x750/5a28bfaa3508b5fda1bff9988daf47217e773c33.gif" width="300">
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
  <img src="screenshots/signup.png" width="200">
  <img src="screenshots/tabs.png" width="200">
  <img src="screenshots/detail.png" width="200">
  <img src="screenshots/dialog.png" width="200">
</p>
EOF
