package com.talkdsl.generated

val ssAndroidAvailableApps: List<String> = listOf("BindToVideoPlayerPageApp", "CustomPositionBarPageApp", "CustomTransportPageApp", "MainPageApp", "PlayLibraryVideoPageApp", "PlayVideoResourcePageApp", "PlayWebVideoPageApp", "SelectWebVideoPageApp", "VideoDemosApp")

fun ssCreateMvuApp(name: String): TalkDSLMVUApp? = when (name) {
    "BindToVideoPlayerPageApp" -> BindToVideoPlayerPageApp()
    "CustomPositionBarPageApp" -> CustomPositionBarPageApp()
    "CustomTransportPageApp" -> CustomTransportPageApp()
    "MainPageApp" -> MainPageApp()
    "PlayLibraryVideoPageApp" -> PlayLibraryVideoPageApp()
    "PlayVideoResourcePageApp" -> PlayVideoResourcePageApp()
    "PlayWebVideoPageApp" -> PlayWebVideoPageApp()
    "SelectWebVideoPageApp" -> SelectWebVideoPageApp()
    "VideoDemosApp" -> VideoDemosApp()
    else -> null
}
