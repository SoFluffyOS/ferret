# Glance makes the widgets' ActionCallback classes by name, by reflection,
# so they keep their names and no-argument constructors when an app using
# this plugin shrinks its code.
-keep class * implements androidx.glance.appwidget.action.ActionCallback {
    <init>();
}

# WorkManager (which Glance uses) opens its Room database by creating the
# generated class by name. Keep its constructor even if an old Room's own
# rules come along.
-keep class * extends androidx.room.RoomDatabase {
    <init>();
}
