package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("ShellTabBarSampleApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "ShellTabBarSampleApp" -> ShellTabBarSampleApp()
    else -> null
}
