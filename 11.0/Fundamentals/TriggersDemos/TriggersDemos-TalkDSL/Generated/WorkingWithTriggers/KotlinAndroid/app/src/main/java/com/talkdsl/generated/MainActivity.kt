package com.talkdsl.generated

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.SystemBarStyle
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.windowInsetsPadding
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import android.content.Context

/** Host Application context for Platforms/Android Kotlin bridges. */
object TalkDSLAndroid {
    @JvmField
    @Volatile
    var hostContext: Context? = null
}

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge(
            statusBarStyle = SystemBarStyle.light(
                android.graphics.Color.TRANSPARENT,
                android.graphics.Color.TRANSPARENT
            ),
            navigationBarStyle = SystemBarStyle.light(
                android.graphics.Color.TRANSPARENT,
                android.graphics.Color.TRANSPARENT
            )
        )
        TalkDSLAndroid.hostContext = applicationContext
        try {
            TalkDSLDevInspector.connect(hostIp = intent?.getStringExtra("inspectorHost") ?: "10.0.2.2")
        } catch (_: Throwable) {
        }
        setContent {
            MaterialTheme {
                TalkDSLRoot(entryApp = "WorkingWithTriggersApp")
            }
        }
    }
}


@Composable
fun TalkDSLRoot(entryApp: String) {
    val idiomPhone = LocalConfiguration.current.smallestScreenWidthDp < 600
    TalkDSLIdiom.isPhone = idiomPhone
    val cfg = LocalConfiguration.current
    // HOST_PARITY: ScreenMetrics
    TalkDSLScreen.width = cfg.screenWidthDp
    TalkDSLScreen.height = cfg.screenHeightDp
    TalkDSLScreen.orientation = if (cfg.screenWidthDp >= cfg.screenHeightDp) "landscape" else "portrait"
    TalkDSLScreen.sizeClass = if (cfg.screenWidthDp < 600) "compact" else if (cfg.screenWidthDp < 840) "medium" else "expanded"
    TalkDSLScreen.platform = "Android"
    val app = remember(idiomPhone) { ssCreateMvuApp(entryApp) }
    if (app == null) {
        Text("No MVU app named '$entryApp'")
        return
    }
    val store = remember(idiomPhone) { TalkDSLMVUStore(app) }
    var model by remember(idiomPhone) { mutableStateOf(store.model) }
    var tree by remember(idiomPhone) { mutableStateOf(store.render()) }
    val mainHandler = remember { android.os.Handler(android.os.Looper.getMainLooper()) }

    fun refresh() {
        model = store.model
        tree = store.render()
        TalkDSLAnimationBus.flush()
        TalkDSLSwipeBus.flush()
    }

    // Cmd delay: / OfMsg / Task complete on worker threads — subscribe so Compose refreshes.
    // Cmd animate: queues animationKey targets; Cmd swipe:to: scrubs keyed horizontal carousels.
    DisposableEffect(store) {
        TalkDSLAnimateHook.handler = { key -> TalkDSLAnimationBus.request(key) }
        TalkDSLSwipeHook.handler = { key, pos ->
            TalkDSLSwipeBus.request(key, pos)
            mainHandler.post { TalkDSLSwipeBus.flush() }
        }
        val unsubscribe = store.subscribe { nextModel, nextTree ->
            mainHandler.post {
                model = nextModel
                tree = nextTree ?: store.render()
                TalkDSLAnimationBus.flush()
                TalkDSLSwipeBus.flush()
            }
        }
        onDispose {
            TalkDSLAnimateHook.handler = null
            TalkDSLSwipeHook.handler = null
            unsubscribe()
            store.dispose()
        }
    }

    // HOST_PARITY: ResponsiveStackResizePatch
    LaunchedEffect(cfg.screenWidthDp, cfg.screenHeightDp) {
        tree = store.render()
    }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .windowInsetsPadding(WindowInsets.navigationBars)
    ) {
        Box(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth()
        ) {
            if (app.usesComposeView()) {
                CompositionLocalProvider(LocalTalkDSLStatusInset provides true) {
                    app.ComposeView(model) { msg: Any? -> store.dispatch(msg) }
                }
            } else {
                val root = tree
                if (root != null) {
                    CompositionLocalProvider(LocalTalkDSLStatusInset provides true) {
                        TalkDSLNavPageHost(root) { refresh() }
                    }
                }
            }
        }
        // Debug model strip omitted — keep MAUI-like chrome.
    }
}

