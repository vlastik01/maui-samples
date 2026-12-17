package com.talkdsl.generated

val ssAndroidAvailableApps: List<String> = listOf("AdaptiveTriggerDemoPageApp", "CompareStateTriggerDemoPageApp", "DataTriggerXamlApp", "DeviceStateTriggerDemoPageApp", "EnterExitActionXamlApp", "EventTriggerXamlApp", "MainPageApp", "MultiTriggerXamlApp", "OnClickEventTriggerXamlApp", "OrientationStateTriggerDemoPageApp", "PropertyTriggerXamlApp", "StateTriggerDemoPageApp", "WorkingWithTriggersApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "AdaptiveTriggerDemoPageApp" -> AdaptiveTriggerDemoPageApp()
    "CompareStateTriggerDemoPageApp" -> CompareStateTriggerDemoPageApp()
    "DataTriggerXamlApp" -> DataTriggerXamlApp()
    "DeviceStateTriggerDemoPageApp" -> DeviceStateTriggerDemoPageApp()
    "EnterExitActionXamlApp" -> EnterExitActionXamlApp()
    "EventTriggerXamlApp" -> EventTriggerXamlApp()
    "MainPageApp" -> MainPageApp()
    "MultiTriggerXamlApp" -> MultiTriggerXamlApp()
    "OnClickEventTriggerXamlApp" -> OnClickEventTriggerXamlApp()
    "OrientationStateTriggerDemoPageApp" -> OrientationStateTriggerDemoPageApp()
    "PropertyTriggerXamlApp" -> PropertyTriggerXamlApp()
    "StateTriggerDemoPageApp" -> StateTriggerDemoPageApp()
    "WorkingWithTriggersApp" -> WorkingWithTriggersApp()
    else -> null
}
