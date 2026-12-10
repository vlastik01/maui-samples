package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("StartingPageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "StartingPageApp" -> StartingPageApp()
    else -> null
}
