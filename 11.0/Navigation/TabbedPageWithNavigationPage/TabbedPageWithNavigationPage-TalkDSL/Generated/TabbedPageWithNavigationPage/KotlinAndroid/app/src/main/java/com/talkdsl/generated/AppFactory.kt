package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("TabbedPageWithNavigationPageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "TabbedPageWithNavigationPageApp" -> TabbedPageWithNavigationPageApp()
    else -> null
}
