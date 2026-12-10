package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("WordPuzzleApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "WordPuzzleApp" -> WordPuzzleApp()
    else -> null
}
