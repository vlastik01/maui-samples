package com.classhierarchy.app

val ssAndroidAvailableApps: List<String> = listOf("ClassHierarchyApp")

fun ssCreateMvuApp(name: String): MvuApp? = when (name) {
    "ClassHierarchyApp" -> ClassHierarchyApp()
    else -> null
}
