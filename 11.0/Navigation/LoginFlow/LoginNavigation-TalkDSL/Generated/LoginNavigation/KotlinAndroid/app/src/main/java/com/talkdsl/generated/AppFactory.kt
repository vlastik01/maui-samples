package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("LoginNavigationApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "LoginNavigationApp" -> LoginNavigationApp()
    else -> null
}
