package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("PassingDataApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "PassingDataApp" -> PassingDataApp()
    else -> null
}
