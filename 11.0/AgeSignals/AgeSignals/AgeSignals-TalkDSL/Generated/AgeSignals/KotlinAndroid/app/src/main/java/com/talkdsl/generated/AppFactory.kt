package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("AgeSignalsApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "AgeSignalsApp" -> AgeSignalsApp()
    else -> null
}
