package io.sofluffy.ferret_system

import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertFalse
import kotlin.test.assertNull
import kotlin.test.assertTrue

internal class TaskerRequestTest {
    private val secret = "install-secret"

    private fun values(vararg extra: Pair<String, String?>) = mapOf(
        TaskerRequest.KEY_SECRET to secret,
        TaskerRequest.KEY_COMMAND to "ring",
        TaskerRequest.KEY_DEVICE to "MacBook",
        *extra,
    )

    @Test
    fun aBundleMadeHereBecomesAnAction() {
        val action = TaskerRequest.toAction(values(), secret)

        assertEquals("script.run", action?.id)
        assertEquals("ring", action?.data?.get("command"))
        assertEquals("MacBook", action?.data?.get("device"))
    }

    @Test
    fun aBundleWithoutTheSecretIsIgnored() {
        assertNull(TaskerRequest.toAction(values(TaskerRequest.KEY_SECRET to null), secret))
        assertNull(TaskerRequest.toAction(values(TaskerRequest.KEY_SECRET to "guess"), secret))
    }

    @Test
    fun anUnknownCommandIsIgnored() {
        assertNull(TaskerRequest.toAction(values(TaskerRequest.KEY_COMMAND to "shell"), secret))
    }

    @Test
    fun lockAndMediaAreCommandsToo() {
        val lock = TaskerRequest.toAction(values(TaskerRequest.KEY_COMMAND to "lock"), secret)
        val media = TaskerRequest.toAction(
            values(TaskerRequest.KEY_COMMAND to "media", TaskerRequest.KEY_VALUE to "toggle"),
            secret,
        )

        assertEquals("lock", lock?.data?.get("command"))
        assertEquals("media", media?.data?.get("command"))
        assertEquals("toggle", media?.data?.get("value"))
    }

    @Test
    fun ringingNeedsADevice() {
        assertNull(TaskerRequest.toAction(values(TaskerRequest.KEY_DEVICE to " "), secret))
    }

    @Test
    fun sendingTextMayGoToEveryDevice() {
        val action = TaskerRequest.toAction(
            values(
                TaskerRequest.KEY_COMMAND to "clipboard_send",
                TaskerRequest.KEY_DEVICE to "",
                TaskerRequest.KEY_VALUE to "hello",
            ),
            secret,
        )

        assertEquals("hello", action?.data?.get("value"))
    }

    @Test
    fun aWidgetMakesTheSameRequestWithoutTheSecret() {
        val action = TaskerRequest.command("ring", "mac-id", "MacBook")

        assertEquals("script.run", action.id)
        assertEquals("ring", action.data["command"])
        assertEquals("mac-id", action.data["device"])
        assertEquals("widget", action.data["source"])
        assertEquals("MacBook", action.data["device_name"])
    }

    @Test
    fun taskerCanNotClaimToBeAWidget() {
        val action = TaskerRequest.toAction(
            values(TaskerRequest.KEY_DEVICE to "Mac") + ("source" to "widget"),
            secret,
        )

        assertNull(action?.data?.get("source"))
    }

    @Test
    fun aWidgetsRequestIsToldApartFromTaskers() {
        val widget = TaskerRequest.command("ring", "id", "MacBook")
        val tasker = TaskerRequest.toAction(values(), secret)

        assertTrue(TaskerRequest.isWidgetRequest(widget))
        assertFalse(tasker?.let(TaskerRequest::isWidgetRequest) ?: true)
    }
}
