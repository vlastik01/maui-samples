package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("LoginPageApp", "MainPageApp", "SignUpPageApp", "LoginNavigationApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "LoginPageApp" -> LoginPageApp()
    "MainPageApp" -> MainPageApp()
    "SignUpPageApp" -> SignUpPageApp()
    "LoginNavigationApp" -> LoginNavigationApp()
    else -> null
}
