package io.sofluffy.ferret_system

import android.content.ContentProvider
import android.content.ContentValues
import android.database.Cursor
import android.database.MatrixCursor
import android.net.Uri

/**
 * Answers a computer this phone is plugged into with its Ferret device id:
 * `adb shell content query --uri content://<package>.identity`. Without it
 * a computer can only guess which paired phone is on the cable from the
 * model name, and two phones of the same model look alike.
 */
class IdentityProvider : ContentProvider() {
    override fun onCreate(): Boolean = true

    override fun query(
        uri: Uri,
        projection: Array<out String>?,
        selection: String?,
        selectionArgs: Array<out String>?,
        sortOrder: String?,
    ): Cursor {
        val deviceId = context?.let { SystemPrefs(it).deviceId }
        return cursorOf(deviceId)
    }

    override fun getType(uri: Uri): String? = null

    override fun insert(uri: Uri, values: ContentValues?): Uri? = null

    override fun delete(uri: Uri, selection: String?, selectionArgs: Array<out String>?): Int = 0

    override fun update(
        uri: Uri,
        values: ContentValues?,
        selection: String?,
        selectionArgs: Array<out String>?,
    ): Int = 0

    companion object {
        const val DEVICE_ID = "device_id"

        /** One row with [deviceId], or none before Ferret has started once. */
        fun cursorOf(deviceId: String?): MatrixCursor {
            val cursor = MatrixCursor(arrayOf(DEVICE_ID))
            if (deviceId != null) {
                cursor.addRow(arrayOf(deviceId))
            }

            return cursor
        }
    }
}
