TalkDSLProject subclass: #ClassHierarchyProject
    instanceVariableNames: ''
    classVariableNames: ''.

ClassHierarchyProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'ClassHierarchy'.
        #entryClass -> #ClassHierarchyApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' )
    }
]
