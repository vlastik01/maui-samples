package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("FlyoutPageSampleTalkDSLApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "FlyoutPageSampleTalkDSLApp" -> FlyoutPageSampleTalkDSLApp()
    else -> null
}
