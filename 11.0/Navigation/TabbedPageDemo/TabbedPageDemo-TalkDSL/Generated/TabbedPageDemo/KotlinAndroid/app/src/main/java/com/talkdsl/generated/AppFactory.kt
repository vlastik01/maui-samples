package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("TabbedPageDemoPageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "TabbedPageDemoPageApp" -> TabbedPageDemoPageApp()
    else -> null
}
