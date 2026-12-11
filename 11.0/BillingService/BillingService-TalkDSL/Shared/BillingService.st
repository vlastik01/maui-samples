"Migrated from MAUI ProductsPage.xaml + ProductsViewModel + BaseBillingService"
SmalltalkMVUApp subclass: #ProductsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ProductsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    "OnAppearing loads the catalog. The first load waits 2 seconds, which is the shimmer."
    ^ #{
        #products -> #( ).
        #isLoading -> true.
        #confirmId -> ''.
        #notice -> ''.
        #isDarkTheme -> false
    } withCmd: (Cmd delay: 2000 msg: #catalogReady)
]

ProductsPageApp >> sampleProducts [
    ^ #(
        #{ #id -> 'Team_license'. #name -> 'Team License'. #description -> 'Team licenses offer the best value to get started'. #price -> '$300.99'. #image -> 'handshake.png'. #isOwned -> true }
        #{ #id -> 'Global_license'. #name -> 'Global License'. #description -> 'Get Our Entire Product Line for Free'. #price -> '$600.99'. #image -> 'globe_showing_americas.png'. #isOwned -> false }
        #{ #id -> 'Unlimited_license'. #name -> 'Unlimited License'. #description -> 'Cover everyone for one low, annual fee'. #price -> '$700.99'. #image -> 'gem_stone.png'. #isOwned -> false }
    )
]

ProductsPageApp >> product: id in: products [
    | found |
    found := products select: [ :p | (p at: #id) = id ].
    (found size = 0) ifTrue: [ ^ nil ].
    ^ found at: 1
]

ProductsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #catalogReady -> [
            | next |
            next := model at: #isLoading putImmutable: false.
            next at: #products putImmutable: (self sampleProducts)
        ].
        #loadProducts -> [
            | next |
            next := model at: #isLoading putImmutable: true.
            next := next at: #notice putImmutable: ''.
            next := next at: #products putImmutable: #( ).
            next withCmd: (Cmd delay: 2000 msg: #catalogReady)
        ].
        #purchase -> [
            | id product |
            id := (msg at: #value) asString.
            product := self product: id in: (model at: #products).
            (product == nil) ifTrue: [ ^ model ].
            ((product at: #isOwned) == true) ifTrue: [ ^ model ].
            ((model at: #isLoading) == true) ifTrue: [ ^ model ].
            model at: #confirmId putImmutable: id
        ].
        #confirmNo -> [
            model at: #confirmId putImmutable: ''
        ].
        #confirmYes -> [
            | id next |
            id := (model at: #confirmId) asString.
            next := model at: #confirmId putImmutable: ''.
            next := next at: #isLoading putImmutable: true.
            next withCmd: (Cmd delay: 400 msg: #{ #type -> #purchaseFinished. #value -> id })
        ].
        #purchaseFinished -> [
            | next |
            "Live has no Play Billing or StoreKit session. The page says a store-signed build is required."
            next := model at: #isLoading putImmutable: false.
            next at: #notice putImmutable: 'Purchase failed. Buying needs a store-signed build and a test account.'
        ].
        #restorePurchases -> [
            | next |
            ((model at: #isLoading) == true) ifTrue: [ ^ model ].
            next := model at: #isLoading putImmutable: true.
            next := next at: #notice putImmutable: ''.
            next withCmd: (Cmd delay: 400 msg: #restoreFinished)
        ].
        #restoreFinished -> [
            | next |
            next := model at: #isLoading putImmutable: false.
            next at: #notice putImmutable: 'Failed to restore purchases. Live has no store session.'
        ].
        #switch_Toggled -> [
            model at: #isDarkTheme putImmutable: ((msg at: #value) == true)
        ].
        #_ -> [ model ]
    }
]

ProductsPageApp >> shimmerCard [
    ^ Card new
        padding: 16;
        cornerRadius: 18;
        borderThickness: 1;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
        add: (HorizontalStack new
            spacing: 12;
            add: (Card new width: 64; height: 64; cornerRadius: 18; borderThickness: 0; backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#2A2737}'; yourself);
            add: (VerticalStack new
                spacing: 10;
                alignment: #center;
                add: (Card new width: 140; height: 16; cornerRadius: 8; borderThickness: 0; backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#2A2737}'; yourself);
                add: (Card new height: 12; cornerRadius: 6; borderThickness: 0; backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#2A2737}'; yourself);
                add: (Card new width: 100; height: 10; cornerRadius: 5; borderThickness: 0; backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#2A2737}'; yourself);
                yourself);
            yourself);
        yourself
]

ProductsPageApp >> productCard: item dispatch: dispatch [
    | owned |
    owned := (item at: #isOwned) == true.
    ^ Card new
        padding: 16;
        cornerRadius: 18;
        borderThickness: 1;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
        borderColor: (owned ifTrue: [ '#16A34A' ] ifFalse: [ '{AppThemeBinding Light=#E3E0EC, Dark=#353146}' ]);
        add: (VerticalStack new
            spacing: 14;
            add: (HorizontalStack new
                spacing: 12;
                add: (Card new
                    padding: 10;
                    width: 64;
                    height: 64;
                    cornerRadius: 18;
                    borderThickness: 0;
                    backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                    add: (Image new source: ((item at: #image) asString); width: 44; height: 44; yourself);
                    yourself);
                add: (VerticalStack new
                    spacing: 2;
                    alignment: #center;
                    add: (Label new text: ((item at: #name) asString); fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: ((item at: #description) asString); fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (Label new text: ((item at: #id) asString); fontSize: 12; fontFamily: 'InterMedium'; color: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}'; yourself);
                    yourself);
                yourself);
            add: (DockPanel new
                spacing: 12;
                add: (Card new
                    padding: '12,6';
                    cornerRadius: 12;
                    borderThickness: 0;
                    backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                    alignment: #start;
                    add: (Label new text: ((item at: #price) asString); fontSize: 17; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}'; yourself);
                    yourself);
                add: (Button new
                    text: (owned ifTrue: [ 'Owned' ] ifFalse: [ 'Buy now' ]);
                    padding: '20,12';
                    cornerRadius: 14;
                    minimumWidth: 120;
                    alignment: #end;
                    opacity: (owned ifTrue: [ 0.45 ] ifFalse: [ 1 ]);
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    fontSize: 16;
                    fontFamily: 'InterSemiBold';
                    onTap: (owned ifTrue: [ nil ] ifFalse: [ [ dispatch value: #{ #type -> #purchase. #value -> ((item at: #id) asString) } ] ]);
                    yourself);
                yourself);
            yourself);
        yourself
]

ProductsPageApp >> catalog: model dispatch: dispatch [
    | products loading |
    products := model at: #products.
    loading := (model at: #isLoading) == true.
    ((products size = 0) and: [ loading ]) ifTrue: [
        ^ VerticalStack new
            spacing: 12;
            add: (self shimmerCard);
            add: (self shimmerCard);
            add: (self shimmerCard);
            yourself
    ].
    (products size = 0) ifTrue: [
        ^ VerticalStack new
            spacing: 12;
            padding: '24,32';
            add: (Image new source: 'shopping_bags.png'; width: 96; height: 96; alignment: #center; yourself);
            add: (Label new text: 'Store unavailable'; fontSize: 22; fontFamily: 'InterSemiBold'; alignment: #center; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'The billing service could not load any products. Make sure the device is signed in to Google Play or the App Store, then try again.'; fontSize: 16; fontFamily: 'InterRegular'; alignment: #center; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            add: (Button new
                text: 'Refresh';
                padding: '20,12';
                cornerRadius: 14;
                alignment: #center;
                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                fontFamily: 'InterSemiBold';
                fontSize: 16;
                onTap: [ dispatch value: #loadProducts ];
                yourself);
            yourself
    ].
    ^ products inject: (VerticalStack new
        spacing: 12;
        add: (Label new text: 'AVAILABLE LICENSES'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; yourself);
        yourself) into: [ :column :item |
        column add: (self productCard: item dispatch: dispatch)
    ]
]

ProductsPageApp >> confirmCard: model dispatch: dispatch [
    | product |
    product := self product: ((model at: #confirmId) asString) in: (model at: #products).
    (product == nil) ifTrue: [ ^ Spacer new height: 0; yourself ].
    ^ Card new
        padding: 16;
        cornerRadius: 18;
        borderThickness: 1;
        rowWeight: 0;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
        add: (VerticalStack new
            spacing: 12;
            add: (Label new text: 'Confirm Purchase'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: ('Purchase ' , ((product at: #name) asString) , ' for ' , ((product at: #price) asString) , '?'); fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            add: (HorizontalStack new
                spacing: 12;
                add: (Button new
                    text: 'No';
                    padding: '20,12';
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                    foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                    fontFamily: 'InterSemiBold';
                    fontSize: 16;
                    onTap: [ dispatch value: #confirmNo ];
                    yourself);
                add: (Button new
                    text: 'Yes';
                    padding: '20,12';
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    fontFamily: 'InterSemiBold';
                    fontSize: 16;
                    onTap: [ dispatch value: #confirmYes ];
                    yourself);
                yourself);
            yourself);
        yourself
]

ProductsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | page loading notice confirmId |
    loading := (model at: #isLoading) == true.
    notice := (model at: #notice) asString.
    confirmId := (model at: #confirmId) asString.
    page := VerticalStack new
        equalChildren: true;
        spacing: 16;
        padding: '20,16,20,20';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        backgroundColor: '{AppThemeBinding Light=#F6F5FA, Dark=#0F0E14}';
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new text: 'IN-APP PURCHASES'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; yourself);
            add: (Label new text: 'License marketplace'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Buy a license through Google Play Billing or StoreKit, or restore the ones you already own.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        yourself.
    (notice = '') ifFalse: [
        page add: (Card new
            padding: '14,10';
            cornerRadius: 12;
            borderThickness: 1;
            rowWeight: 0;
            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            add: (Label new text: notice; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself)
    ].
    (confirmId = '') ifFalse: [
        page add: (self confirmCard: model dispatch: dispatch)
    ].
    page add: (ScrollView new
        rowWeight: 1;
        backgroundColor: #transparent;
        add: (VerticalStack new
            spacing: 12;
            add: (self catalog: model dispatch: dispatch);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                borderThickness: 1;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                add: (Label new text: 'Sample catalog: until you create Team_license, Global_license, and Unlimited_license in Google Play Console or App Store Connect, names and prices come from the sample list and Team License starts as owned. Buying needs a store-signed build and a test account.'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            yourself);
        yourself).
    page add: (Button new
        text: 'Restore purchases';
        padding: '20,12';
        cornerRadius: 14;
        rowWeight: 0;
        alignment: #stretch;
        minimumWidth: 48;
        opacity: (loading ifTrue: [ 0.45 ] ifFalse: [ 1 ]);
        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
        fontSize: 16;
        fontFamily: 'InterSemiBold';
        onTap: (loading ifTrue: [ nil ] ifFalse: [ [ dispatch value: #restorePurchases ] ]);
        yourself).
    ^ page
]
