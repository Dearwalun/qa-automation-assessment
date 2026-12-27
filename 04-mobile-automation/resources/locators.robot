
*** Variables ***
${PACKAGE}    com.avjindersinghsekhon.minimaltodo
# Android System Permission
${NOTIFICATION_ALLOW_BUTTON}    id=com.android.permissioncontroller:id/permission_allow_button

# Home Screen
${ADD_TODO_BUTTON}       id=${PACKAGE}:id/addToDoItemFAB
${TODO_LIST}             id=${PACKAGE}:id/toDoRecyclerView
${TODO_ITEM}             id=${PACKAGE}:id/listItemLinearLayout
${TODO_TITLE}            id=${PACKAGE}:id/toDoListItemTextview
${TODO_REMINDER_TIME}    id=${PACKAGE}:id/todoListItemTimeTextView
${EMPTY_STATE}           id=${PACKAGE}:id/toDoEmptyView

# Add / Edit Todo Screen
${TITLE_INPUT}           id=${PACKAGE}:id/userToDoEditText
${SAVE_BUTTON}           id=${PACKAGE}:id/makeToDoFloatingActionButton
${CANCEL_BUTTON}         accessibility_id=Navigate up

# Reminder Settings
${REMINDER_SWITCH}       id=${PACKAGE}:id/toDoHasDateSwitchCompat
${REMINDER_DATE}         id=${PACKAGE}:id/newTodoDateEditText
${REMINDER_TIME}         id=${PACKAGE}:id/newTodoTimeEditText
${REMINDER_SUMMARY}      id=${PACKAGE}:id/newToDoDateTimeReminderTextView
${REMINDER_CONTAINER}    id=${PACKAGE}:id/toDoEnterDateLinearLayout

# Delete / Undo
${DELETE_MESSAGE}        id=${PACKAGE}:id/snackbar_text
${UNDO_BUTTON}           id=${PACKAGE}:id/snackbar_action