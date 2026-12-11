package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("SimpleChatClientApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "SimpleChatClientApp" -> SimpleChatClientApp()
    else -> null
}
