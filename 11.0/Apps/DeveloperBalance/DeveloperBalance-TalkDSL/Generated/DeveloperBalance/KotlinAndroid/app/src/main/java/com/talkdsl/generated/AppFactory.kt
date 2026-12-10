package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("DeveloperBalanceApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "DeveloperBalanceApp" -> DeveloperBalanceApp()
    else -> null
}
