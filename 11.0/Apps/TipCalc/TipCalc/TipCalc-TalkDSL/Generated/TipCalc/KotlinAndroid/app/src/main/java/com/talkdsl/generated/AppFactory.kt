package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("TipCalcPageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "TipCalcPageApp" -> TipCalcPageApp()
    else -> null
}
