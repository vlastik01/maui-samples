package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("CatsPageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "CatsPageApp" -> CatsPageApp()
    else -> null
}
