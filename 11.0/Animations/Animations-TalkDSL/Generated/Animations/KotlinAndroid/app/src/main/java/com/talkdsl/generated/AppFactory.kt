package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("CustomAnimationPageApp", "EasingsPageApp", "FadePageApp", "AnimationsApp", "RotatePageApp", "ScalePageApp", "TranslatePageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "CustomAnimationPageApp" -> CustomAnimationPageApp()
    "EasingsPageApp" -> EasingsPageApp()
    "FadePageApp" -> FadePageApp()
    "AnimationsApp" -> AnimationsApp()
    "RotatePageApp" -> RotatePageApp()
    "ScalePageApp" -> ScalePageApp()
    "TranslatePageApp" -> TranslatePageApp()
    else -> null
}
