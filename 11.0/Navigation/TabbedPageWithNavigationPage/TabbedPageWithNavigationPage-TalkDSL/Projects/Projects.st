TalkDSLProject subclass: #TabbedPageWithNavigationPageProject
    instanceVariableNames: ''
    classVariableNames: ''.

TabbedPageWithNavigationPageProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'TabbedPageWithNavigationPage'.
        #entryClass -> #TabbedPageWithNavigationPageApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' 'schedule.png' 'schedule.svg' 'settings.png' 'settings.svg' 'today.png' 'today.svg' )
    }
]
