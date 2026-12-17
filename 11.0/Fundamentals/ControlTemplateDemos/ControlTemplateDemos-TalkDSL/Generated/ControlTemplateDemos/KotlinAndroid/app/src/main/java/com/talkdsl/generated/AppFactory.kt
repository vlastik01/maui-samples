package com.talkdsl.generated

val ssAndroidAvailableApps: List<String> = listOf("AccessTemplateElementPageApp", "BindToViewModelPageApp", "ContentPresenterPageApp", "ControlTemplateStylePageApp", "MainPageApp", "RelativeSourceBindingCardViewPageApp", "ReplaceTemplateCardViewPageApp", "TemplateBindingCardViewPageApp", "ControlTemplateDemosApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "AccessTemplateElementPageApp" -> AccessTemplateElementPageApp()
    "BindToViewModelPageApp" -> BindToViewModelPageApp()
    "ContentPresenterPageApp" -> ContentPresenterPageApp()
    "ControlTemplateStylePageApp" -> ControlTemplateStylePageApp()
    "MainPageApp" -> MainPageApp()
    "RelativeSourceBindingCardViewPageApp" -> RelativeSourceBindingCardViewPageApp()
    "ReplaceTemplateCardViewPageApp" -> ReplaceTemplateCardViewPageApp()
    "TemplateBindingCardViewPageApp" -> TemplateBindingCardViewPageApp()
    "ControlTemplateDemosApp" -> ControlTemplateDemosApp()
    else -> null
}
