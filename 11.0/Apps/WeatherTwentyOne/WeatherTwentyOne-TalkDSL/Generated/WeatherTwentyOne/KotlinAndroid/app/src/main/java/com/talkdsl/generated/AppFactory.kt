package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("FavoritesPageApp", "HomePageApp", "MapPageApp", "SettingsPageApp", "WeatherShellApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "FavoritesPageApp" -> FavoritesPageApp()
    "HomePageApp" -> HomePageApp()
    "MapPageApp" -> MapPageApp()
    "SettingsPageApp" -> SettingsPageApp()
    "WeatherShellApp" -> WeatherShellApp()
    else -> null
}
