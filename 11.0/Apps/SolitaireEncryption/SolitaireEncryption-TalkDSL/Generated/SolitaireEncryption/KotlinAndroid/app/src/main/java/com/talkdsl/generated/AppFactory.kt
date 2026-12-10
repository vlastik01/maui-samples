package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("SolitairePageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "SolitairePageApp" -> SolitairePageApp()
    else -> null
}
