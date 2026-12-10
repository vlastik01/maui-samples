package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("HomePageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "HomePageApp" -> HomePageApp()
    else -> null
}
