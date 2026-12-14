package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("ShellFlyoutSampleApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "ShellFlyoutSampleApp" -> ShellFlyoutSampleApp()
    else -> null
}
