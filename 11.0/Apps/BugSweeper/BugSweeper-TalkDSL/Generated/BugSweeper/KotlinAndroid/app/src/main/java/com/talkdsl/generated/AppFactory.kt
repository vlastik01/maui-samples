package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("BugSweeperApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "BugSweeperApp" -> BugSweeperApp()
    else -> null
}
