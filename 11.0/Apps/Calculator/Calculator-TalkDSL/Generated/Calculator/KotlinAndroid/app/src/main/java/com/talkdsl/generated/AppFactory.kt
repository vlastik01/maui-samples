package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("CalculatorApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "CalculatorApp" -> CalculatorApp()
    else -> null
}
