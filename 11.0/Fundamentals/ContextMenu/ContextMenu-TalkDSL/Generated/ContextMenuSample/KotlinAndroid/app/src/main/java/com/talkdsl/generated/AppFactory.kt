package com.talkdsl.generated

val ssAndroidAvailableApps: List<String> = listOf("ContextMenuSampleApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "ContextMenuSampleApp" -> ContextMenuSampleApp()
    else -> null
}
