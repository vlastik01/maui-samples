TalkDSLProject subclass: #ShellTabBarSampleProject
    instanceVariableNames: ''
    classVariableNames: ''.

ShellTabBarSampleProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'ShellTabBarSample'.
        #entryClass -> #ShellTabBarSampleApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' 'tab_four.png' 'tab_four.svg' 'tab_one.png' 'tab_one.svg' 'tab_three.png' 'tab_three.svg' 'tab_two.png' 'tab_two.svg' )
    }
]
