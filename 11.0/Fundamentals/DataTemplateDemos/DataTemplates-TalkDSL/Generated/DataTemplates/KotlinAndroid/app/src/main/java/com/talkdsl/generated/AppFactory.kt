package com.talkdsl.generated

val ssAndroidAvailableApps: List<String> = listOf("MainPageApp", "WithDataTemplatePageApp", "WithDataTemplatePageFromTypeApp", "WithDataTemplateSelectorPageApp", "WithoutDataTemplatePageApp", "DataTemplatesApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "MainPageApp" -> MainPageApp()
    "WithDataTemplatePageApp" -> WithDataTemplatePageApp()
    "WithDataTemplatePageFromTypeApp" -> WithDataTemplatePageFromTypeApp()
    "WithDataTemplateSelectorPageApp" -> WithDataTemplateSelectorPageApp()
    "WithoutDataTemplatePageApp" -> WithoutDataTemplatePageApp()
    "DataTemplatesApp" -> DataTemplatesApp()
    else -> null
}
