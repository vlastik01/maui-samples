"Phone MapPage is a WebView. Live keeps the shared stand-in."
MapPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ WebView new
        source: ((model at: #webSource) asString);
        yourself
]
