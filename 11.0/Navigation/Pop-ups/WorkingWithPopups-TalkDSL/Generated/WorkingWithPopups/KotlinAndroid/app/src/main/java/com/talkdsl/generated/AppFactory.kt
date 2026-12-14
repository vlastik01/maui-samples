package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("WorkingWithPopupsApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "WorkingWithPopupsApp" -> WorkingWithPopupsApp()
    else -> null
}
