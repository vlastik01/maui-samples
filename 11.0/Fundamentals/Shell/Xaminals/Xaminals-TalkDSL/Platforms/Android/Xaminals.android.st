"Android header and tab bar. Live uses the shared methods."
CatsPageApp >> listHeader: model dispatch: dispatch [
    | section color |
    section := model at: #section.
    color := self colorFor: section.
    ^ VerticalStack new
        spacing: 0;
        rowWeight: 0;
        backgroundColor: color;
        add: (Label new
            text: (self titleFor: section);
            fontSize: 17;
            fontFamily: 'NunitoSemiBold';
            color: '#FFFFFF';
            alignment: #center;
            margin: '0,12,0,6';
            yourself);
        add: (Grid new
            columns: 2;
            columnWidths: '52,*';
            spacing: 8;
            margin: '12,0,16,8';
            add: (self hamburger: color dispatch: dispatch);
            add: (TextField new
                searchBar;
                text: (model at: #query) asString;
                placeholder: (self searchPromptFor: section);
                height: 40;
                cornerRadius: 20;
                backgroundColor: '#FFFFFF';
                foregroundColor: '#2B2420';
                placeholderColor: '#8E8E93';
                fontSize: 16;
                fontFamily: 'Nunito-Regular';
                onChange: [ :val | dispatch value: #{ #type -> #setQuery. #value -> val } ];
                yourself);
            yourself);
        add: (((section == #cats) or: [ section == #dogs ]) ifTrue: [
            HorizontalStack new
                spacing: 28;
                margin: '20,2,20,0';
                rowWeight: 0;
                add: (self sectionTab: 'Cats' section: #cats selected: (section == #cats) dispatch: dispatch);
                add: (self sectionTab: 'Dogs' section: #dogs selected: (section == #dogs) dispatch: dispatch);
                yourself
        ] ifFalse: [
            Label new text: ''; height: 0; rowWeight: 0; yourself
        ]);
        yourself
]

CatsPageApp >> bottomChrome: model dispatch: dispatch [
    ^ self tabBar: model dispatch: dispatch
]
