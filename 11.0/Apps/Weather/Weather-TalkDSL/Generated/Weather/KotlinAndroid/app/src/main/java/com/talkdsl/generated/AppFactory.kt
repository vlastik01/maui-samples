package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("WeatherApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "WeatherApp" -> WeatherApp()
    else -> null
}
