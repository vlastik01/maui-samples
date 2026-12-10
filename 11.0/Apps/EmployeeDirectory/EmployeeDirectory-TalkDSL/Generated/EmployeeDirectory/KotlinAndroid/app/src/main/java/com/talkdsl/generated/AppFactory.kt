package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("EmployeeListXamlApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "EmployeeListXamlApp" -> EmployeeListXamlApp()
    else -> null
}
