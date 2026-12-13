package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("MigratedFlyoutApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "MigratedFlyoutApp" -> MigratedFlyoutApp()
    else -> null
}
