# Minimal-Todo – Test Coverage

App: [avjinder/Minimal-Todo](https://github.com/avjinder/Minimal-Todo) (Android)
Package: `com.avjindersinghsekhon.minimaltodo` · Launch activity: `com.example.avjindersinghsekhon.minimaltodo.Main.MainActivity`

## Features in scope

| Feature | What the app does (from source code) |
| --- | --- |
| Todo list | Shows saved todos; shows "You don't have any todos" when the list is empty |
| Add todo | `+` button opens Add screen: Title (required), Description, "Remind Me" switch |
| Validation | Save with empty title shows error "Please enter a Todo" |
| Reminder | Switch on → default date/time = next full hour today; date & time pickers; reminder notification |
| Edit todo | Tap a todo → same screen with saved data → save updates the item |
| Delete / Undo | Swipe a todo left or right → snackbar "Deleted Todo" with UNDO |
| Reorder | Drag a todo up / down |
| Persistence | Todos are saved locally and loaded again after restart |
| Settings | Night Mode on / off ("Night mode is on" / "Night mode is off") |
| About | Shows app version and "Contact me" |

## Test cases

| TC ID | Feature | Scenario | Steps | Expected result | Priority | Automated |
| --- | --- | --- | --- | --- | --- | --- |
| TC_MOB_01 | Todo list | Empty state on first launch | 1. Install and open app | Empty view with "You don't have any todos" | High | Yes |
| TC_MOB_02 | Add todo | Add with title only | 1. Tap `+` 2. Enter title 3. Tap save | Todo is shown in list, empty view is hidden | High | Yes |
| TC_MOB_03 | Add todo | Add with title + description | 1. Tap `+` 2. Enter title and description 3. Save 4. Open the todo | Description is saved and shown | Medium | Yes |
| TC_MOB_04 | Validation | Save without title | 1. Tap `+` 2. Tap save with empty title | Error "Please enter a Todo"; stays on Add screen; nothing is added | High | Yes |
| TC_MOB_05 | Reminder | Add with reminder | 1. Tap `+` 2. Enter title 3. Turn on "Remind Me" 4. Save | List item shows the reminder date/time | High | Yes |
| TC_MOB_06 | Add todo | Add multiple todos | 1. Add 2 todos | List shows 2 items | Medium | Yes |
| TC_MOB_07 | Edit todo | Edit title | 1. Add todo 2. Tap it 3. Change title 4. Save | List shows new title only, count unchanged | High | Yes |
| TC_MOB_08 | Delete | Swipe to delete | 1. Add todo 2. Swipe it | Snackbar "Deleted Todo"; item removed; empty view shown | High | Yes |
| TC_MOB_09 | Undo | Undo delete | 1. Delete by swipe 2. Tap UNDO | Item is restored in the list | High | Yes |
| TC_MOB_10 | Persistence | Data kept after restart | 1. Add 2 todos 2. Kill and reopen app | Both todos are still shown | High | Yes |
| TC_MOB_11 | Settings | Night mode on / off | 1. Menu > Settings 2. Tap Night Mode twice | Summary changes "Night mode is on" → "Night mode is off"; theme changes | Medium | Yes |
| TC_MOB_12 | About | About screen | 1. Menu > About | Version text "Version: x.x" is shown | Low | Yes |
| TC_MOB_13 | Reminder | Pick custom date & time | 1. Turn on reminder 2. Pick tomorrow 10:00 3. Save | List shows the selected date/time | Medium | Manual |
| TC_MOB_14 | Reminder | Reminder in the past | 1. Turn on reminder 2. Pick a past time 3. Save | Todo with a past reminder is not saved. Note: the app shows no message to the user here (source code), so report it as a usability issue if confirmed | Medium | Manual |
| TC_MOB_15 | Reminder | Notification fires | 1. Set reminder 2 min ahead 2. Wait | Notification with todo title appears; tap opens Reminder screen | High | Manual |
| TC_MOB_16 | Reminder | Snooze from reminder screen | 1. Open reminder notification 2. Choose snooze time 3. Tap Done | Reminder is moved to the snooze time | Medium | Manual |
| TC_MOB_17 | Delete | Delete todo with reminder | 1. Add todo with reminder 2. Swipe to delete | Reminder notification no longer fires | Medium | Manual |
| TC_MOB_18 | Reorder | Drag to reorder | 1. Add 3 todos 2. Drag last to top | New order is shown and kept after restart | Low | Manual |
| TC_MOB_19 | Add todo | Long title / special characters | 1. Add title with 200 chars, Thai text, emoji | Saved and displayed correctly (ellipsis in list) | Low | Manual |
| TC_MOB_20 | Add todo | Rotate screen while adding | 1. Enter title 2. Rotate device | Entered text is kept | Low | Manual |
| TC_MOB_21 | Add todo | Back without saving | 1. Tap `+` 2. Enter title 3. Press Back | Todo is not added | Medium | Manual |

Automated cases are in `tests/minimal_todo_tests.robot`. Manual cases need waiting for real time, system notifications or drag gestures, so they are kept as manual / future automation.
