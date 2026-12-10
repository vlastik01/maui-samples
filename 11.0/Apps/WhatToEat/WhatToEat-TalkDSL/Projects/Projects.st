TalkDSLProject subclass: #WhatToEatProject
    instanceVariableNames: ''
    classVariableNames: ''.

WhatToEatProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'WhatToEat'.
        #entryClass -> #StartingPageApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'balanced.png' 'breakfast.png' 'cookbook.png' 'dessert.png' 'dinner.png' 'drinks.png' 'gluten_free.png' 'icon.png' 'keto.png' 'kosher.png' 'lunch.png' 'search.png' 'snack.png' 'tab_about.png' 'tab_feed.png' 'vegan.png' 'vegetarian.png' )
    }
]
