# 🚀 Testing Dashboard & Attendance Features - Quick Guide

## ✅ Pre-requisites

Before testing, ensure you have:
- [ ] Flutter SDK 3.0.0+
- [ ] All dependencies installed: `flutter pub get`
- [ ] Code generation complete: `flutter pub run build_runner build --delete-conflicting-outputs`
- [ ] No build errors: `flutter analyze`

---

## 🎬 Running the App

```bash
flutter run -d chrome  # For web/desktop testing
# OR
flutter run           # For Android emulator/device
```

---

## 📋 Test Scenarios

### Scenario 1: Login & Navigate to Dashboard

**Steps:**
1. Start the app
2. See LoginScreen with phone and password fields
3. Enter credentials:
   - Phone: `+998901234567` (or just `901234567`, auto-formatted)
   - Password: `123456`
4. Click "Kirish" button
5. Wait 2 seconds (simulated network delay)

**Expected Results:**
✅ Login successful snackbar appears
✅ Navigate to DashboardScreen (Bosh sahifa)
✅ See greeting: "Salom, O'qituvchi!"
✅ See bottom navigation bar with 4 tabs

---

### Scenario 2: Dashboard Tab - View Lessons & Tasks

**Steps:**
1. On Dashboard tab (first tab is selected by default)
2. Scroll down to see all content
3. Observe lesson cards with:
   - Subject name (Matematika, Fizika, Ingliz tili)
   - Start time and duration
   - Room number and class
   - Two action buttons: "Davomat ol" and "Jurnal"
4. Scroll further to see pending tasks:
   - Count badges (12, 8, 5)
   - Task titles in Uzbek

**Expected Results:**
✅ 3 lesson cards visible with complete information
✅ 3 pending task cards visible with counts
✅ All text in Uzbek language
✅ Cards have proper Material 3 styling
✅ Icons are present and correctly colored

**Try These Actions:**
- Click "Davomat ol" → See snackbar "Davomat olish..."
- Click "Jurnal" → See snackbar "Jurnal..."
- Click on a pending task → See chevron icon responds
- Pull down screen → Loading spinner appears, data refreshes

---

### Scenario 3: Attendance Tab - Manage Student Attendance

**Steps:**
1. Click on "Davomat" tab (second tab)
2. Wait for students to load (1 second delay)
3. Observe the attendance screen:
   - Header showing "Davomat" and "7-A sinf" class name
   - Progress bar showing "0/26 (0%)"
   - Status badges: "0 Keldi", "0 Kechikdi", "0 Kelmadi"
   - Scrollable list of 26 students

**Expected Results:**
✅ All 26 students loaded and visible
✅ Progress bar at 0% initially
✅ All status badges showing 0
✅ Bottom action bar with "Qayta" and "Saqlash" buttons

---

### Scenario 4: Mark Student Present (Keldi)

**Steps:**
1. Find first student "Aliyev Alisher" in the list
2. Click the status dropdown (grey button with "○")
3. Select "Keldi" (with green check icon)
4. Observe changes

**Expected Results:**
✅ Student's status button changes to green
✅ "Keldi" label appears below student name
✅ Progress bar updates to "1/26 (4%)"
✅ "Keldi" badge updates to "1"
✅ "Saqlash" button becomes enabled (was disabled)

---

### Scenario 5: Mark Multiple Students with Different Statuses

**Steps:**
1. Mark student 2 as "Kechikdi" (Yellow - Late)
2. Mark student 3 as "Kelmadi" (Red - Absent)
3. Mark students 4-20 as "Keldi" (17 more)
4. Observe progress

**Expected Results:**
✅ Each student's status button changes color immediately
✅ Progress bar updates in real-time: "19/26 (73%)"
✅ Badge counts update:
   - Keldi: 18
   - Kechikdi: 1
   - Kelmadi: 1
✅ All colors match wireframe:
   - Green for Keldi (#10B981)
   - Yellow for Kechikdi (#F59E0B)
   - Red for Kelmadi (#EF4444)

---

### Scenario 6: Reset Attendance

**Steps:**
1. Click "Qayta" (Reset) button at the bottom
2. Observe changes

**Expected Results:**
✅ All student status buttons return to grey
✅ All status labels show "Belgilanmagan"
✅ Progress bar resets to "0/26 (0%)"
✅ All status badges return to "0"
✅ "Saqlash" button becomes disabled again

---

### Scenario 7: Save Attendance

**Steps:**
1. Mark any 5-10 students with various statuses
2. Click "Saqlash" (Save) button
3. Observe response

**Expected Results:**
✅ Button shows loading state briefly (if visible)
✅ Success snackbar appears: "Davomat saqlandi!"
✅ SnackBar has green background (AppColors.success)
✅ Screen remains on Attendance tab
✅ Student selections are retained

---

### Scenario 8: Navigation Between Tabs

**Steps:**
1. Click "Bosh sahifa" (Dashboard) tab
2. Verify dashboard content loads
3. Click "Davomat" tab
4. Verify attendance data persists
5. Click "Jadval" tab (Schedule placeholder)
6. Click "Baholar" tab (Grades placeholder)

**Expected Results:**
✅ All tabs respond immediately
✅ Dashboard content reloads each tab switch (due to BLoC)
✅ Bottom navigation shows active indicator
✅ Tabs 3 and 4 show placeholder screens with icons

---

### Scenario 9: Error Handling (Optional Test)

**How to Trigger Error (Code Modification):**
```dart
// In teacher_remote_datasource.dart, modify:
throw ServerException(
  message: 'Test error message',
  statusCode: 500,
);
```

**Expected Results:**
✅ Error screen appears with icon and message
✅ "Qayta urinish" (Retry) button appears
✅ Clicking retry reloads data
✅ All error messages in Uzbek

---

## 🎨 UI Validation Checklist

### Colors
- [ ] Primary blue (#2563EB) used for active icons/buttons
- [ ] Success green (#10B981) for "Keldi" status
- [ ] Warning yellow (#F59E0B) for "Kechikdi" status
- [ ] Error red (#EF4444) for "Kelmadi" status
- [ ] Neutral greys for inactive elements
- [ ] Light grey background for app

### Typography
- [ ] "Salom, O'qituvchi!" in displaySmall (32px)
- [ ] Section headers in titleLarge (20px)
- [ ] Body text in bodyMedium (14px)
- [ ] All text in Uzbek language

### Spacing
- [ ] 16px padding/margin for main content
- [ ] 12px spacing between cards
- [ ] 8px spacing within cards
- [ ] 24px spacing between sections

### Components
- [ ] Cards have proper border radius (12px)
- [ ] Icons are properly sized and positioned
- [ ] Buttons have proper elevation and shadows
- [ ] Progress bar is smooth and responsive
- [ ] Avatars are circular and properly sized (48x48)

---

## 🔍 State Management Validation

### DashboardBloc
- [ ] `FetchDashboardData` event triggered on screen load
- [ ] Loading state shows spinner
- [ ] Lessons and tasks loaded concurrently
- [ ] Pull-to-refresh triggers `RefreshDashboard` event
- [ ] Error state shows retry button

### AttendanceBloc
- [ ] `FetchStudentsByClass` triggered on screen load
- [ ] Students loaded with 'none' status
- [ ] `UpdateStudentStatus` updates UI immediately
- [ ] Progress calculations accurate (presentCount, lateCount, absentCount)
- [ ] `SubmitAttendance` saves data and shows success
- [ ] `ResetAttendance` clears all statuses

---

## 🚨 Common Issues & Solutions

### Issue: Build errors with generated files
**Solution:**
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

### Issue: Attendance data not loading
**Solution:**
- Wait 1-2 seconds for mock data source delay
- Check console for error messages
- Verify AttendanceBloc is registered in service_locator.dart

### Issue: Navigation not working after login
**Solution:**
- Verify main.dart uses onGenerateRoute with named routes
- Check that LoginSuccess state triggers navigation
- Verify HomeShell is properly imported

### Issue: Colors don't match wireframe
**Solution:**
- Check app_colors.dart for correct hex values
- Verify AppTheme.lightTheme uses correct colors
- Ensure no Material default colors override custom theme

---

## 📊 Performance Testing

### Check UI Responsiveness
1. Mark all 26 students quickly
2. Observe progress updates in real-time
3. No lag or stuttering should occur

### Check Memory Usage
```bash
flutter run --profile  # Profile mode for performance testing
```

### Check Network Simulation
- All datasources have 1-second delay
- Should feel responsive but not instant
- Loading indicators should appear

---

## 🐛 Debugging Tips

### Enable Detailed Logging
Check console output for:
```
[INFO] Successfully fetched today's lessons: 3
[INFO] Successfully fetched pending tasks: 3
[INFO] Successfully fetched students: 26
[INFO] Successfully submitted attendance for class: 7-A
```

### Access BLoC State in DevTools
```
flutter run --devtools
```
Then navigate to Debugger tab and inspect BLoC states.

### Print State Changes
Add logging in BLoC:
```dart
on<FetchDashboardData>((event, emit) async {
  print('DashboardBloc: Fetching dashboard data...');
  emit(const DashboardLoading());
  // ...
});
```

---

## ✅ Full Test Checklist

- [ ] App starts with LoginScreen
- [ ] Login with correct credentials succeeds
- [ ] Navigation to Dashboard occurs
- [ ] Dashboard shows 3 lessons and 3 tasks
- [ ] Dashboard pull-to-refresh works
- [ ] Attendance tab loads 26 students
- [ ] Progress bar shows 0/26 initially
- [ ] Marking students updates progress in real-time
- [ ] All status colors are correct (green/yellow/red)
- [ ] Reset button clears all selections
- [ ] Save button saves attendance successfully
- [ ] Bottom navigation switches tabs
- [ ] All text is in Uzbek language
- [ ] All UI matches Material 3 design
- [ ] No console errors or warnings
- [ ] Loading states appear appropriately
- [ ] Error handling shows proper messages

---

## 📱 Device Testing

### Android
```bash
flutter run -d <device_id>
```

### iOS
```bash
flutter run -d <device_id>
```

### Web (Chrome)
```bash
flutter run -d chrome --web-renderer canvaskit
```

### Desktop (Windows)
```bash
flutter run -d windows
```

---

## 🎉 Success Criteria

✅ All features implemented and functional
✅ Clean Architecture principles followed
✅ SOLID principles applied
✅ No build errors or warnings
✅ All tests pass
✅ UI matches design specs
✅ Mock data works as expected
✅ Navigation flows smoothly
✅ Error handling is robust

---

## 📞 Support

For issues or questions:
1. Check DASHBOARD_ATTENDANCE_IMPLEMENTATION.md for details
2. Review HOW_TO_ADD_FEATURE.md for architecture patterns
3. Check QUICK_REFERENCE.md for common tasks
4. Review PROJECT_STRUCTURE.md for design principles

---

**Last Updated:** January 28, 2026  
**Status:** ✅ Ready for Testing  
**Version:** 2.0.0

Happy Testing! 🚀
