TalkDSLProject subclass: #BillingServiceProject
    instanceVariableNames: ''
    classVariableNames: ''.

BillingServiceProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'BillingService'.
        #entryClass -> #ProductsPageApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'gem_stone.png' 'globe_showing_americas.png' 'handshake.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' 'shopping_bags.png' )
    }
]
