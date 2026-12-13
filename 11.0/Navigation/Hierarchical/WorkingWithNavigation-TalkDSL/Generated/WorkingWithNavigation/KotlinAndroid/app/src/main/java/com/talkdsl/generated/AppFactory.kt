package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("Page1XamlApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "Page1XamlApp" -> Page1XamlApp()
    else -> null
}
