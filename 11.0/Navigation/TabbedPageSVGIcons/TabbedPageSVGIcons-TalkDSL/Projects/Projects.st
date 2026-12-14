TalkDSLProject subclass: #TabbedPageSVGIconsProject
    instanceVariableNames: ''
    classVariableNames: ''.

TabbedPageSVGIconsProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'TabbedPageSVGIcons'.
        #entryClass -> #TabbedPageSVGIconsApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'android.png' 'android.svg' 'apple.png' 'apple.svg' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' 'windows.png' 'windows.svg' )
    }
]
