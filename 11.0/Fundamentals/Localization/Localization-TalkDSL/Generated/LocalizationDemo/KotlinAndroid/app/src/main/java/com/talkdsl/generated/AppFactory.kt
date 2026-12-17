package com.talkdsl.generated

val ssAndroidAvailableApps: List<String> = listOf("LocalizedPageApp", "SettingsPageApp", "LocalizationDemoApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "LocalizedPageApp" -> LocalizedPageApp()
    "SettingsPageApp" -> SettingsPageApp()
    "LocalizationDemoApp" -> LocalizationDemoApp()
    else -> null
}
