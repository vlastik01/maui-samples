package com.talkdsl.generated

val ssAndroidAvailableApps: List<String> = listOf("XaminalsApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "XaminalsApp" -> XaminalsApp()
    else -> null
}
