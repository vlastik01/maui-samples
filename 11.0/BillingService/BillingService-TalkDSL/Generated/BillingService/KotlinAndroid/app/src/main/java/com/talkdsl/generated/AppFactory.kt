package com.talkdsl.generated

val ssAndroidAvailableApps = listOf("ProductsPageApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "ProductsPageApp" -> ProductsPageApp()
    else -> null
}
