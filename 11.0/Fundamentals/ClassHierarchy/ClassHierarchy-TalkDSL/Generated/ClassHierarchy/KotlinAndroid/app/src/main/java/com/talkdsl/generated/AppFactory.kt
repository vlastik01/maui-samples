package com.talkdsl.generated

val ssAndroidAvailableApps: List<String> = listOf("ClassHierarchyApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "ClassHierarchyApp" -> ClassHierarchyApp()
    else -> null
}
