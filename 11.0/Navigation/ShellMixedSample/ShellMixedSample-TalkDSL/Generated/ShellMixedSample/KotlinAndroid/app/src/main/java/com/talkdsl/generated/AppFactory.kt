package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("ShellMixedSampleApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "ShellMixedSampleApp" -> ShellMixedSampleApp()
    else -> null
}
