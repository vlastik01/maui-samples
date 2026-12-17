package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("ClassHierarchyApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "ClassHierarchyApp" -> ClassHierarchyApp()
    else -> null
}
