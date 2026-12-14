package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("MainPageApp", "SecondPageApp", "PassingDataApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "MainPageApp" -> MainPageApp()
    "SecondPageApp" -> SecondPageApp()
    "PassingDataApp" -> PassingDataApp()
    else -> null
}
