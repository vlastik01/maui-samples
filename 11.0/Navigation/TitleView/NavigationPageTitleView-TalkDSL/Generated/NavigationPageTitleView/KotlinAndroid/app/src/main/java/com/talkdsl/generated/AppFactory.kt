package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("NavigationPageTitleViewApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "NavigationPageTitleViewApp" -> NavigationPageTitleViewApp()
    else -> null
}
