package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("TodoListPageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "TodoListPageApp" -> TodoListPageApp()
    else -> null
}
