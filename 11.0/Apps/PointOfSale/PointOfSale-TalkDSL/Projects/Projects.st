TalkDSLProject subclass: #PointOfSaleProject
    instanceVariableNames: ''
    classVariableNames: ''.

PointOfSaleProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'PointOfSale'.
        #entryClass -> #PointOfSaleShellApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'arrow_down.svg' 'arrow_up.svg' 'beth.png' 'budae_jjigae.png' 'card.png' 'coffee.png' 'coin.svg' 'customer.svg' 'david.png' 'discount.svg' 'dotnet_bot.png' 'fabmdl2.ttf' 'fa_solid.ttf' 'filter.svg' 'food_01.png' 'food_02.png' 'graph.svg' 'heart.svg' 'home.svg' 'hunter.png' 'iced_tea.png' 'info.svg' 'jajangmyeon.png' 'janchi_guksu.png' 'japchae.png' 'juice.png' 'logo.svg' 'logout.svg' 'maddy.png' 'message.svg' 'milk.png' 'naengmyeon.png' 'noimage.png' 'notification.svg' 'OpenSans-Regular.ttf' 'opensans_semibold.ttf' 'order.svg' 'qr_code.png' 'rachel.png' 'setting.svg' 'setting_on.svg' 'soda.png' 'soup.png' 'store.svg' 'sweeky.png' 'tea.png' 'unlock.svg' )
    }
]
