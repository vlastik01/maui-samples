TalkDSLProject subclass: #TabbedPageDemoProject
    instanceVariableNames: ''
    classVariableNames: ''.

TabbedPageDemoProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'TabbedPageDemo'.
        #entryClass -> #TabbedPageDemoPageApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' 'monkeyicon.png' 'monkey_face.png' 'orangutan.png' 'speak_no_evil_monkey.png' )
    }
]
