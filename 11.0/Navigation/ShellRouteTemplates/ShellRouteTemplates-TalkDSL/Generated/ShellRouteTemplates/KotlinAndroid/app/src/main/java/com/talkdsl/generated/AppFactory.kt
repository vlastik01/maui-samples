package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("ShellRouteTemplatesApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "ShellRouteTemplatesApp" -> ShellRouteTemplatesApp()
    else -> null
}
