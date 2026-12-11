package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("DashboardPageApp", "EmptyPageApp", "HomePageApp", "SettingsPageApp", "PointOfSaleShellApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "DashboardPageApp" -> DashboardPageApp()
    "EmptyPageApp" -> EmptyPageApp()
    "HomePageApp" -> HomePageApp()
    "SettingsPageApp" -> SettingsPageApp()
    "PointOfSaleShellApp" -> PointOfSaleShellApp()
    else -> null
}
