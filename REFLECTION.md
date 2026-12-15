# LAB 03 – REFLECTION

### 1. Why should validators be top-level functions and independently testable?

Validators should be separate functions so the code is easier to read and fix. We can also test them one by one to make sure they work correctly.

### 2. What is the difference between `go()` and `push()`?

`go()` takes us to another page, while `push()` opens a new page on top of the current page. With `push()`, we can go back to the previous page using the Back button.

### 3. What happens when the user taps outside an AlertDialog?

The dialog closes, but the student will not be enrolled. Enrollment only happens when the user clicks the Confirm button.


