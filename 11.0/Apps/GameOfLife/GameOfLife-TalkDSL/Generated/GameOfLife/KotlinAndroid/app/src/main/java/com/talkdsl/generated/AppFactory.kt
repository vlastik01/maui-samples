package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("GameOfLifeApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "GameOfLifeApp" -> GameOfLifeApp()
    else -> null
}
