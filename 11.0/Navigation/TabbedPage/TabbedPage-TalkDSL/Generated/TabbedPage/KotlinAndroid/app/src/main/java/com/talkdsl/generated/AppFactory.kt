package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("AppTabbedPageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "AppTabbedPageApp" -> AppTabbedPageApp()
    else -> null
}
