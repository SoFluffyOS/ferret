# Glance makes the widgets' ActionCallback classes by name, by reflection,
# so they keep their names and no-argument constructors when an app using
# this plugin shrinks its code.
-keep class * implements androidx.glance.appwidget.action.ActionCallback {
    <init>();
}
