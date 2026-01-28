# Phase 4 Testing Guide - Nutrition Module

## Overview

This guide provides step-by-step instructions for testing all Nutrition Module features across student and teacher portals.

---

## Prerequisites

- Application running successfully
- No compilation errors
- Bottom navigation shows 5 tabs (including "Ovqat")
- User logged in and on home screen

---

## Test Section 1: Student Portal - Meal Upload

### Test 1.1: Verify Upload Screen UI

**Steps:**
1. Tap "Ovqat" tab in bottom navigation
2. Verify role indicator shows "O'quvchi" (Student) in AppBar
3. Observe 2 tabs: "Yuklash" (Upload) and "Tarix" (History)
4. Yuklash tab should be active

**Expected Results:**
- [ ] Ovqat tab opens nutrition feature
- [ ] Role shows "O'quvchi"
- [ ] Upload tab displays with form elements
- [ ] Large camera placeholder visible (250px gray box with icon)
- [ ] Gallery button labeled "Galereyadan tanlash" visible
- [ ] Dropdown for "Ovqat turi" visible
- [ ] Text field for "Izoh" visible
- [ ] Submit button "Davom etish" visible but disabled

---

### Test 1.2: Meal Type Selection

**Steps:**
1. Tap the "Ovqat turi" dropdown
2. Observe the three options
3. Select "Nonushta" (Breakfast)

**Expected Results:**
- [ ] Dropdown opens showing 3 options:
  - [ ] Nonushta
  - [ ] Tushlik
  - [ ] Kechki ovqat
- [ ] Selected option displays in dropdown
- [ ] Submit button "Davom etish" becomes ENABLED (blue)

---

### Test 1.3: Submit Button Behavior

**Steps:**
1. Verify dropdown is empty (click another option then back to dropdown default)
2. Observe submit button is disabled
3. Select any meal type
4. Observe submit button is enabled

**Expected Results:**
- [ ] Empty dropdown → button disabled (gray)
- [ ] Meal type selected → button enabled (blue)
- [ ] Button text is "Davom etish"

---

### Test 1.4: Optional Comment Field

**Steps:**
1. Keep meal type selected
2. Tap comment field "Izoh"
3. Type a comment: "Chegara masala va sabzavot"
4. Verify text input works

**Expected Results:**
- [ ] Comment field accepts text
- [ ] Text displays while typing
- [ ] Field is optional (can submit without comment)
- [ ] Field can hold multiple lines

---

### Test 1.5: Successful Meal Upload

**Steps:**
1. Ensure meal type is selected (e.g., "Tushlik")
2. Type comment: "Chegara masala va sabzavot" (or leave empty)
3. Tap "Davom etish" button
4. Wait for 2-3 seconds (simulated upload delay)
5. Observe success message

**Expected Results:**
- [ ] Loading spinner appears while uploading
- [ ] 2-second delay simulates network request
- [ ] Green snackbar appears: Success message
- [ ] Form resets (dropdown clears, comment clears)
- [ ] Submit button returns to disabled state
- [ ] Can upload another meal immediately

---

### Test 1.6: Error Handling

**Steps:**
1. (No error scenarios in mock - would happen with real network)
2. Test is for future API integration

**Expected Results:**
- [ ] Error snackbar would show if upload failed
- [ ] Form would NOT reset on error
- [ ] Can retry submission

---

## Test Section 2: Student Portal - Meal History

### Test 2.1: Load Meal History

**Steps:**
1. Tap "Tarix" (History) tab
2. Wait for history to load
3. Observe list of meal submissions

**Expected Results:**
- [ ] History tab becomes active
- [ ] Loading spinner shows briefly
- [ ] List displays all student's meals
- [ ] Meals appear as cards with information

---

### Test 2.2: Verify Meal Card Information

**Steps:**
1. Look at any meal card in the list
2. Verify each card contains:
   - Student meal information
   - Status and visual indicators

**Expected Results:**
- [ ] Card shows meal type (bold, blue text)
- [ ] Card shows date and time (gray, smaller text)
- [ ] Card shows status badge with color:
  - [ ] Pending (Gray): "Kutilmoqda"
  - [ ] Approved (Green): "Tasdiq"
  - [ ] Rejected (Red): "Qayt"
- [ ] Card shows meal image
- [ ] Card shows comment (if provided)
- [ ] Card shows rejection reason (if rejected)

---

### Test 2.3: Status Badge Colors

**Steps:**
1. Look for meals with different statuses in history
2. Verify color coding:
   - Pending meals (gray)
   - Approved meals (green)
   - Rejected meals (red)

**Expected Results:**
- [ ] Pending status: Gray badge labeled "Kutilmoqda"
- [ ] Approved status: Green badge labeled "Tasdiq"
- [ ] Rejected status: Red badge labeled "Qayt"

---

### Test 2.4: View Rejection Reason

**Steps:**
1. Find a meal with rejected status
2. Look for rejection reason section

**Expected Results:**
- [ ] Rejection reason displays below status
- [ ] Red-colored container/box
- [ ] Shows reason text (e.g., "Taom sifati yomon")
- [ ] Visible for rejected meals only

---

### Test 2.5: View Comment

**Steps:**
1. Find a meal that has a comment
2. Observe comment section

**Expected Results:**
- [ ] Comment displays in gray pill-shaped container
- [ ] Shows below meal image
- [ ] Text is readable

---

### Test 2.6: Empty State

**Steps:**
1. (Mock data always has meals, but for future:)
2. If no meals in history

**Expected Results:**
- [ ] Shows empty state message
- [ ] Restaurant icon displayed
- [ ] "Hali ovqat yuklangan yo'q" message

---

### Test 2.7: Pull to Refresh

**Steps:**
1. Swipe down from top of list
2. Wait for refresh

**Expected Results:**
- [ ] Refresh indicator shows
- [ ] List reloads
- [ ] New meals appear if uploaded recently

---

## Test Section 3: Role Switching

### Test 3.1: Locate Swap Button

**Steps:**
1. Look at AppBar (top of screen)
2. Find swap icon button (🔄) on the right

**Expected Results:**
- [ ] Swap button visible in AppBar
- [ ] Button shows refresh/swap icon
- [ ] Button is clickable

---

### Test 3.2: Switch to Teacher View

**Steps:**
1. Tap swap button (🔄)
2. Wait for transition
3. Observe screen changes

**Expected Results:**
- [ ] Role indicator changes to "O'qituvchi" (Teacher)
- [ ] Toast notification appears: "O'qituvchi ko'rinishi"
- [ ] Upload/History tabs disappear
- [ ] Food monitoring screen displays
- [ ] Shows list of pending meals

---

### Test 3.3: Verify Teacher View Layout

**Steps:**
1. In teacher view, observe screen content
2. Look for key elements

**Expected Results:**
- [ ] Pending meals list visible
- [ ] Shows student names
- [ ] Shows meal types
- [ ] Shows timestamps
- [ ] Shows approval/rejection buttons

---

### Test 3.4: Switch Back to Student View

**Steps:**
1. Tap swap button again (🔄)
2. Wait for transition

**Expected Results:**
- [ ] Role indicator changes back to "O'quvchi"
- [ ] Toast notification appears: "O'quvchi ko'rinishi"
- [ ] Upload/History tabs reappear
- [ ] Previously active tab is restored
- [ ] Data preserved (meals still visible)

---

### Test 3.5: Multiple Switches

**Steps:**
1. Switch student → teacher
2. Switch teacher → student
3. Switch student → teacher
4. Repeat 2-3 times

**Expected Results:**
- [ ] Each switch works smoothly
- [ ] No errors on repeated switching
- [ ] Role indicator always correct
- [ ] Data always loads properly
- [ ] State is maintained

---

## Test Section 4: Teacher Portal - Food Monitoring

### Test 4.1: Load Monitoring Screen

**Steps:**
1. Swap to teacher view ("O'qituvchi")
2. Observe screen

**Expected Results:**
- [ ] Food monitoring screen loads
- [ ] List shows pending meals
- [ ] Shows "Ovqat monitoringi" context
- [ ] Loading spinner briefly visible

---

### Test 4.2: Verify Pending Meal Cards

**Steps:**
1. Look at any meal card in pending list
2. Verify all information present

**Expected Results:**
- [ ] Card shows student name (bold, large)
- [ ] Card shows meal type (blue, smaller)
- [ ] Card shows time/date (right-aligned)
- [ ] Card shows meal image
- [ ] Card shows comment (if provided)
- [ ] Two action buttons: "Tasdiqlash" and "Qaytarish"

---

### Test 4.3: Approve Meal Flow

**Steps:**
1. Find a pending meal
2. Tap "Tasdiqlash" (blue approve button)
3. Observe dialog
4. Tap "Tasdiqlash" again in dialog
5. Wait for 1-2 seconds

**Expected Results:**
- [ ] Confirmation dialog appears
- [ ] Shows student name and meal type
- [ ] Dialog has "Tasdiqlash" and "Bekor qilish" buttons
- [ ] Tap confirm → meal approved
- [ ] Green snackbar appears: "Ovqat tasdiqlandi"
- [ ] Meal disappears from pending list
- [ ] List auto-refreshes

---

### Test 4.4: Reject Meal Flow

**Steps:**
1. Find a pending meal
2. Tap "Qaytarish" (outline reject button)
3. Observe rejection dialog
4. See text field for reason

**Expected Results:**
- [ ] Rejection dialog appears
- [ ] Shows student name and meal type
- [ ] Text field for "Qaytarish sababi" (rejection reason) visible
- [ ] Reject button is DISABLED (gray) - reason field empty

---

### Test 4.5: Rejection with Reason

**Steps:**
1. In rejection dialog, type reason
2. Example: "Taom sifati yomon" (Poor food quality)
3. Observe button state change
4. Tap "Qaytarish" button

**Expected Results:**
- [ ] Typing in reason field works
- [ ] Reject button becomes ENABLED (red) when reason entered
- [ ] Tap confirm → meal rejected
- [ ] Red snackbar appears: Success message
- [ ] Meal disappears from pending list
- [ ] List auto-refreshes
- [ ] Reason saved with meal

---

### Test 4.6: Verify Rejected Meal in History

**Steps:**
1. Swap back to student view
2. Go to history tab
3. Find a rejected meal
4. Look for rejection reason

**Expected Results:**
- [ ] Rejected meal shows in student history
- [ ] Status badge shows "Qayt" (red)
- [ ] Rejection reason visible
- [ ] Shows reason text: "Taom sifati yomon"

---

### Test 4.7: Empty Pending List

**Steps:**
1. Approve/reject all pending meals
2. Return to monitoring screen (tab out and back)

**Expected Results:**
- [ ] Empty state displays
- [ ] "Hamma ovqatlar ko'rib chiqildi" message shows
- [ ] Check mark icon displayed
- [ ] No error message

---

## Test Section 5: Complete Workflow

### Test 5.1: Full Student → Teacher Workflow

**Steps:**
1. **Student uploads meal:**
   - Go to Yuklash tab
   - Select Nonushta (Breakfast)
   - Add comment: "Palov va sabzavot"
   - Tap "Davom etish"
   - Wait for success

2. **Switch to teacher:**
   - Tap swap button
   - See meal in pending list

3. **Teacher approves:**
   - Tap "Tasdiqlash"
   - Confirm in dialog
   - See success message

4. **Check in student history:**
   - Swap back to student
   - Go to Tarix (History) tab
   - Verify meal shows as "Tasdiq" (green)

**Expected Results:**
- [ ] Upload succeeds with snackbar
- [ ] Meal appears in teacher's pending list within 1 second
- [ ] Approval dialog works
- [ ] Approval snackbar appears
- [ ] Meal now in student's history as approved

---

### Test 5.2: Full Rejection Workflow

**Steps:**
1. **Student uploads new meal:**
   - Yuklash tab
   - Select Tushlik (Lunch)
   - No comment
   - Submit

2. **Teacher rejects:**
   - Swap to teacher view
   - Find new pending meal
   - Tap "Qaytarish"
   - Type reason: "Katta semiz oziq"
   - Tap "Qaytarish"

3. **Check in student history:**
   - Swap to student
   - Go to history
   - Find rejected meal
   - Verify rejection reason

**Expected Results:**
- [ ] Rejection dialog requires reason
- [ ] Rejection succeeds
- [ ] Meal shows as rejected in student history
- [ ] Reason visible to student

---

### Test 5.3: Multiple Meals Workflow

**Steps:**
1. Upload 3 different meals as student
2. Switch to teacher
3. Approve 1 meal
4. Reject 1 meal with reason
5. Leave 1 meal pending
6. Switch back to student
7. Check history

**Expected Results:**
- [ ] All meals appear in history
- [ ] Status badges correct
- [ ] Approved meal: green
- [ ] Rejected meal: red with reason
- [ ] Pending meal: gray
- [ ] No errors during workflow

---

## Test Section 6: Error Scenarios

### Test 6.1: Network Error Simulation

**Note:** Mock datasource doesn't simulate errors, but watch for:

**Steps:**
1. Try to upload with no meal type selected
2. Verify form validation

**Expected Results:**
- [ ] Cannot submit without meal type
- [ ] Button remains disabled
- [ ] No error message (just disabled state)

---

## Test Section 7: Performance & UX

### Test 7.1: Upload Speed

**Steps:**
1. Upload a meal
2. Note the loading time

**Expected Results:**
- [ ] 2-second simulated delay
- [ ] Loading spinner shows
- [ ] Success snackbar appears
- [ ] Form resets

---

### Test 7.2: History Load Speed

**Steps:**
1. Enter history tab
2. Note loading time

**Expected Results:**
- [ ] Brief loading indicator
- [ ] 1-second simulated delay (shorter than upload)
- [ ] List displays quickly
- [ ] No freezing or lag

---

### Test 7.3: Dialog Animations

**Steps:**
1. Open approval dialog
2. Open rejection dialog
3. Observe smooth transitions

**Expected Results:**
- [ ] Dialogs appear smoothly
- [ ] Dismiss is smooth
- [ ] No jank or stutter

---

### Test 7.4: Snackbar Display

**Steps:**
1. Complete any action (upload, approve, reject)
2. Observe snackbar

**Expected Results:**
- [ ] Snackbar appears at bottom
- [ ] Shows for 2-3 seconds
- [ ] Message is clear
- [ ] Color matches action (green for success, red for errors)

---

## Test Section 8: Localization Verification

### Test 8.1: All Labels in Uzbek

**Verify all text is in Uzbek Cyrillic:**
- [ ] Ovqat (Nutrition tab)
- [ ] Yuklash (Upload tab)
- [ ] Tarix (History tab)
- [ ] Galereyadan tanlash (Gallery button)
- [ ] Ovqat turi (Meal type)
- [ ] Izoh (Comment)
- [ ] Davom etish (Submit)
- [ ] Nonushta (Breakfast)
- [ ] Tushlik (Lunch)
- [ ] Kechki ovqat (Dinner)
- [ ] Kutilmoqda (Pending)
- [ ] Tasdiq (Approved)
- [ ] Qayt (Rejected)
- [ ] Tasdiqlash (Approve)
- [ ] Qaytarish (Reject)
- [ ] O'quvchi (Student)
- [ ] O'qituvchi (Teacher)

**Expected Results:**
- [ ] All text in Uzbek
- [ ] No English text in UI
- [ ] No untranslated strings

---

## Test Summary Checklist

### Must Pass (Critical)
- [ ] Student can upload meals
- [ ] History displays correctly
- [ ] Role switching works
- [ ] Teacher can approve meals
- [ ] Teacher can reject meals with reason
- [ ] Rejection reason appears in student history
- [ ] No compilation errors
- [ ] No crashes

### Should Pass (Important)
- [ ] Status badges color-coded
- [ ] Dates/times formatted correctly
- [ ] Snackbars appear appropriately
- [ ] Dialogs work smoothly
- [ ] Empty states display

### Nice to Have
- [ ] Pull-to-refresh works
- [ ] Loading animations smooth
- [ ] Transitions smooth
- [ ] All Uzbek text correct

---

## Test Data Reference

### Mock Student Data
```
1. Aliyev Alisher - 3 meals
   - Nonushta (approved, 2 days ago)
   - Tushlik (pending, 1 day ago)
   - Kechki ovqat (approved, 4 hours ago)

2. Karimova Mehriban - 2 meals
   - Nonushta (rejected, 1 day ago) - Reason: "Taom sifati yomon"
   - Tushlik (pending, 2 hours ago)

3. Ismoilov Javohir - 2 meals
   - Nonushta (approved, 3 days ago)
   - Tushlik (pending, now)

4. Salimova Zarina - 2 meals
   - Kechki ovqat (approved, 12 hours ago)
   - Nonushta (pending, 1 day ago)

5. Abdullayev Mirza - 1 meal
   - Tushlik (pending, 30 minutes ago)
```

### Test Expectations
- Pending meals: 5
- Approved meals: 4
- Rejected meals: 1

---

## Troubleshooting

### Issue: Upload button always disabled

**Solution:**
- Ensure meal type is selected from dropdown
- Check dropdown opens with 3 options
- Select one option before tapping submit

### Issue: History shows no meals

**Solution:**
- May not be student whose data is in mock list
- Try uploading new meal first
- Check loading spinner appeared

### Issue: Swap button not visible

**Solution:**
- Look in AppBar (top right)
- Ensure on Nutrition (Ovqat) tab
- Check icon is small rotate/swap symbol

### Issue: Dialog not appearing

**Solution:**
- Ensure button tap registered
- Wait a moment for animation
- Check app is not frozen

### Issue: Snackbar too fast to read

**Solution:**
- Snackbar shows for 2-3 seconds
- Read it quickly or check logs
- Try action again to see message

---

## Sign-Off

When all tests pass:
1. ✅ Mark Phase 4 as tested
2. ✅ Note any issues found
3. ✅ Prepare for Phase 5 or production

---

**Testing Duration:** 30-45 minutes for full test suite
**Difficulty:** Beginner-friendly (no special setup needed)
**Environment:** Simulator or Physical device
**Tester:** Any team member

---

**Status:** Ready for Testing
**Version:** 1.0
**Last Updated:** Phase 4 Completion
