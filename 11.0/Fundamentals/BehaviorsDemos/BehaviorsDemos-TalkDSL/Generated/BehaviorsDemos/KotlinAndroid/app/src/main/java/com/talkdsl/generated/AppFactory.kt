package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("AttachedNumericValidationPageApp", "EventToCommandBehaviorPageApp", "BehaviorsDemosApp", "NumericValidationPageApp", "NumericValidationStylePageApp", "PlatformBehaviorPageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "AttachedNumericValidationPageApp" -> AttachedNumericValidationPageApp()
    "EventToCommandBehaviorPageApp" -> EventToCommandBehaviorPageApp()
    "BehaviorsDemosApp" -> BehaviorsDemosApp()
    "NumericValidationPageApp" -> NumericValidationPageApp()
    "NumericValidationStylePageApp" -> NumericValidationStylePageApp()
    "PlatformBehaviorPageApp" -> PlatformBehaviorPageApp()
    else -> null
}
