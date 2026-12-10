package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("RpnCalculatorApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "RpnCalculatorApp" -> RpnCalculatorApp()
    else -> null
}
