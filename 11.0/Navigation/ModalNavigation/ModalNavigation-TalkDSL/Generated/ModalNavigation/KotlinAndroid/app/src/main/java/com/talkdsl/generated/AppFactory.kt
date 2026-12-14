package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("DetailPageApp", "ModalNavigationApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "DetailPageApp" -> DetailPageApp()
    "ModalNavigationApp" -> ModalNavigationApp()
    else -> null
}
