"Migrated from MAUI EditItemPage.xaml + EditItemPageViewModel"
SmalltalkMVUApp subclass: #EditItemPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EditItemPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #recipeName -> ''.
        #imageUrl -> ''.
        #ingredients -> ''.
        #recipeBody -> ''.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

EditItemPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setImageUrl -> [
            model at: #imageUrl putImmutable: (msg at: #value)
        ].
        #setIngredients -> [
            model at: #ingredients putImmutable: (msg at: #value)
        ].
        #setRecipeBody -> [
            model at: #recipeBody putImmutable: (msg at: #value)
        ].
        #setRecipeName -> [
            model at: #recipeName putImmutable: (msg at: #value)
        ].
        #cancel -> [
            model at: #status putImmutable: 'cancel fired'
        ].
        #delete -> [
            model at: #status putImmutable: 'delete fired'
        ].
        #update -> [
            model at: #status putImmutable: 'update fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

EditItemPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (Label new
            text: 'Edit recipe';
            margin: 15;
            fontSize: 25;
            bold;
            color: '{AppThemeBinding Light=#176515, Dark=White}';
            yourself);
        add: (VerticalStack new
            margin: '15,0';
            add: (Label new text: 'Recipe Name'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
            add: (TextField new text: (model at: #recipeName) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setRecipeName. #value -> val } ]; yourself);
            add: (Label new text: 'Image URL'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
            add: (TextField new text: (model at: #imageUrl) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setImageUrl. #value -> val } ]; yourself);
            add: (Label new text: 'Ingredients'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
            add: (TextField new text: (model at: #ingredients) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setIngredients. #value -> val } ]; yourself);
            add: (Label new text: 'Recipe'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
            add: (TextField new text: (model at: #recipeBody) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setRecipeBody. #value -> val } ]; yourself);
            add: (Label new text: ''; fontSize: 14; italic; color: '{AppThemeBinding Light=Black, Dark=White}'; yourself);
            yourself);
        add: (HorizontalStack new
        spacing: 8;
        add: (Button new
                text: 'Cancel';
                backgroundColor: '{AppThemeBinding Light=LightGray, Dark=DarkGray}';
                alignment: #stretch;
                foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
                cornerRadius: 0;
                padding: 8;
                onTap: [ dispatch value: #cancel ];
                yourself);
        add: (Button new
                text: 'Delete';
                backgroundColor: '{AppThemeBinding Light=#BF2E2E, Dark=White}';
                alignment: #stretch;
                foregroundColor: '{AppThemeBinding Light=White, Dark=#BF2E2E}';
                cornerRadius: 0;
                padding: 8;
                onTap: [ dispatch value: #delete ];
                yourself);
        add: (Button new
                text: 'Update';
                backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                alignment: #stretch;
                foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                cornerRadius: 0;
                padding: 8;
                onTap: [ dispatch value: #update ];
                yourself);
        yourself);
        yourself
]

"Migrated from MAUI EditRecipePage.xaml + EditRecipeViewModel"
SmalltalkMVUApp subclass: #EditRecipePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EditRecipePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #recipeName -> ''.
        #ingredients -> ''.
        #imageUrl -> ''.
        #recipeBody -> ''.
        #recipeUrl -> ''.
        #recipeRating -> 0.0.
        #recipeReview -> ''.
        #buttonState -> 'Normal'.
        #status -> 'Light theme'.
        #value -> ''.
        #isDarkTheme -> false
    }
]

EditRecipePageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setImageUrl -> [
            model at: #imageUrl putImmutable: (msg at: #value)
        ].
        #setIngredients -> [
            model at: #ingredients putImmutable: (msg at: #value)
        ].
        #setRecipeBody -> [
            model at: #recipeBody putImmutable: (msg at: #value)
        ].
        #setRecipeName -> [
            model at: #recipeName putImmutable: (msg at: #value)
        ].
        #setRecipeRating -> [
            model at: #recipeRating putImmutable: (msg at: #value)
        ].
        #setRecipeReview -> [
            model at: #recipeReview putImmutable: (msg at: #value)
        ].
        #setValue -> [
            model at: #value putImmutable: (msg at: #value)
        ].
        #update -> [
            "TODO (MAUI line 133): List<Ingredient> ingredientList = new List<Ingredient>();"
            "TODO (MAUI line 134): string[] ingredientStringList = Ingredients.Split(new string[] { '\n' }, StringSplitOptions.Remov..."
            "TODO (MAUI line 135): foreach (string ingredientString in ingredientStringList)                 ingredientList.Add(new ..."
            "TODO (MAUI line 138): Item NewRecipe = new Item()             {                 Id = _id,                 RecipeName = ..."
            "TODO (MAUI line 150): await DataStore.UpdateItemAsync(NewRecipe);"
            "TODO (MAUI line 152): SemanticScreenReader.Announce(RecipeName + ' recipe updated.');"
            "TODO (MAUI line 154): await Shell.Current.GoToAsync('..');"
            model at: #status putImmutable: 'update fired'
        ].
        #delete -> [
            "TODO (MAUI line 124): await DataStore.DeleteItemAsync(_id);"
            "TODO (MAUI line 126): SemanticScreenReader.Announce(RecipeName + ' recipe deleted.');"
            "TODO (MAUI line 128): await Shell.Current.GoToAsync('../..');"
            model at: #status putImmutable: 'delete fired'
        ].
        #cancel -> [
            "TODO (MAUI line 119): await Shell.Current.GoToAsync('..');"
            model at: #status putImmutable: 'cancel fired'
        ].
        #setButtonState -> [
            model at: #buttonState putImmutable: (msg at: #value)
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

EditRecipePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (Label new text: 'Edit recipe'; fontSize: 25; bold; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
        add: (ScrollView new
            add: (VerticalStack new
                margin: '15,0';
                add: (Label new text: 'Recipe Name*'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                add: (TextField new text: (model at: #recipeName) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setRecipeName. #value -> val } ]; placeholder: 'Recipe Name, Required field'; yourself);
                add: (Label new text: 'Image URL'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                add: (TextField new text: (model at: #imageUrl) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setImageUrl. #value -> val } ]; yourself);
                add: (Label new text: 'Ingredients'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                add: (TextField new text: (model at: #ingredients) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setIngredients. #value -> val } ]; yourself);
                add: (Label new text: 'Recipe'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                add: (TextField new text: (model at: #recipeBody) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setRecipeBody. #value -> val } ]; yourself);
                add: (Label new text: ''; fontSize: 14; italic; color: '{AppThemeBinding Light=Black, Dark=White}'; yourself);
                add: (VerticalStack new
                    spacing: 8;
                    add: (HorizontalStack new
                        spacing: 8;
                        add: (Label new text: 'Review'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                        add: (Label new text: ((model at: #value) asString, ' / 10 ★'); alignment: #center; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                        yourself);
                    yourself);
                add: (VerticalStack new
                    spacing: 8;
                    add: (HorizontalStack new
                        spacing: 8;
                        add: (Slider new
                            value: (model at: #value);
                            alignment: #center;
                            onChange: [ :val | dispatch value: #{ #type -> #setValue. #value -> val } ];
                            min: 0;
                            max: 10;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            yourself);
                        add: (VerticalStack new
                            add: (Stepper new
                                value: (model at: #recipeRating);
                                alignment: #center;
                                onChange: [ :val | dispatch value: #{ #type -> #setRecipeRating. #value -> val } ];
                                min: 0;
                                max: 10;
                                increment: 0.1;
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                add: (TextField new text: (model at: #recipeReview) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setRecipeReview. #value -> val } ]; yourself);
                yourself);
            yourself);
        add: (HorizontalStack new
        spacing: 8;
        add: (Button new
                text: 'Cancel';
                backgroundColor: '{AppThemeBinding Light=LightGray, Dark=DarkGray}';
                alignment: #stretch;
                foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
                cornerRadius: 0;
                padding: 8;
                onTap: [ dispatch value: #cancel ];
                yourself);
        add: (Button new
                text: 'Delete';
                backgroundColor: '{AppThemeBinding Light=#BF2E2E, Dark=White}';
                alignment: #stretch;
                foregroundColor: '{AppThemeBinding Light=White, Dark=#BF2E2E}';
                cornerRadius: 0;
                padding: 8;
                onTap: [ dispatch value: #delete ];
                yourself);
        add: ((model at: #buttonState) match: #{
                    #Disabled -> [
                        Button new
                            text: 'Update';
                            backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            alignment: #stretch;
                            foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                            cornerRadius: 0;
                            padding: 8;
                            onTap: [ dispatch value: #update ];
                            yourself
                    ].
                    #Normal -> [
                        Button new
                            text: 'Update';
                            backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            alignment: #stretch;
                            foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                            cornerRadius: 0;
                            padding: 8;
                            onTap: [ dispatch value: #update ];
                            yourself
                    ].
                    #_ -> [
                        Button new
                            text: 'Update';
                            backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            alignment: #stretch;
                            foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                            cornerRadius: 0;
                            padding: 8;
                            onTap: [ dispatch value: #update ];
                            yourself
                    ]
                });
        yourself);
        yourself
]

"Migrated from MAUI MyRecipesPage.xaml + MyRecipesViewModel"
SmalltalkMVUApp subclass: #MyRecipesPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MyRecipesPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( ).
        #selectedItem -> ''.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

MyRecipesPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #loadItems -> [
            "TODO (MAUI line 1): await ExecuteLoadItemsCommand();"
            model at: #status putImmutable: 'loadItems fired'
        ].
        #newRecipe -> [
            "TODO (MAUI line 70): await Shell.Current.GoToAsync(nameof(NewRecipePage));"
            model at: #status putImmutable: 'newRecipe fired'
        ].
        #itemTapped -> [
    | next name |
    name := (msg at: #value) asString.
    name := (name == nil) ifTrue: [ '' ] ifFalse: [ name ].
    next := (name == '')
        ifTrue: [ model at: #status putImmutable: 'Item Tapped (no item)' ]
        ifFalse: [
            | n |
            n := model at: #itemSelected putImmutable: name.
            n at: #status putImmutable: ('Item Tapped: ' , name , ' — Ok')
        ].
    next
].
        #selectCarouselItem -> [
            | next |
            next := model.
            next := next at: #selectedItem putImmutable: (msg at: #value) asString.
            next := next at: #status putImmutable: ('Selected ' , (msg at: #value) asString).
            next
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

MyRecipesPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        margin: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (Label new text: 'Your recipes'; fontSize: 30; bold; color: '{AppThemeBinding Light=Black, Dark=White}'; yourself);
        add: (ListView new
            items: (model at: #items);
            width: 350;
            height: 570;
            alignment: #stretch;
            spacing: 8;
            selectedItem: (model at: #selectedItem);
            onSelect: [ :item | dispatch value: #{ #type -> #selectCarouselItem. #value -> item asString } ];
            yourself);
        yourself
]

"Migrated from MAUI NewRecipePage.xaml + NewRecipeViewModel"
SmalltalkMVUApp subclass: #NewRecipePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

NewRecipePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #recipeName -> ''.
        #imageUrl -> ''.
        #ingredients -> ''.
        #recipeBody -> ''.
        #recipeUrl -> ''.
        #recipeRating -> 0.0.
        #recipeReview -> ''.
        #buttonState -> 'Normal'.
        #status -> 'Light theme'.
        #value -> ''.
        #isDarkTheme -> false
    }
]

NewRecipePageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setImageUrl -> [
            model at: #imageUrl putImmutable: (msg at: #value)
        ].
        #setIngredients -> [
            model at: #ingredients putImmutable: (msg at: #value)
        ].
        #setRecipeBody -> [
            model at: #recipeBody putImmutable: (msg at: #value)
        ].
        #setRecipeName -> [
            model at: #recipeName putImmutable: (msg at: #value)
        ].
        #setRecipeRating -> [
            model at: #recipeRating putImmutable: (msg at: #value)
        ].
        #setRecipeReview -> [
            model at: #recipeReview putImmutable: (msg at: #value)
        ].
        #setValue -> [
            model at: #value putImmutable: (msg at: #value)
        ].
        #save -> [
    | opt summary next log |
    opt := model at: #selectedOutputOption.
    summary := (opt asString = 'Lines')
        ifTrue: [ 'Save: JustLines' ]
        ifFalse: [ 'Save: All' ].
    log := summary, ' — save requested', String crlf, (model at: #logs) asString.
    next := model at: #logs putImmutable: log.
    next at: #status putImmutable: summary
].
        #cancel -> [
            "TODO (MAUI line 76): await Shell.Current.GoToAsync('..');"
            model at: #status putImmutable: 'cancel fired'
        ].
        #setButtonState -> [
            model at: #buttonState putImmutable: (msg at: #value)
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

NewRecipePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (Label new text: 'New recipe'; fontSize: 25; bold; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
        add: (ScrollView new
            add: (VerticalStack new
                margin: '15,0';
                add: (Label new text: 'Recipe Name*'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                add: (TextField new text: (model at: #recipeName) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setRecipeName. #value -> val } ]; placeholder: 'Recipe Name, Required field'; yourself);
                add: (Label new text: 'Image URL'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                add: (TextField new text: (model at: #imageUrl) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setImageUrl. #value -> val } ]; yourself);
                add: (Label new text: 'Ingredients'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                add: (TextField new text: (model at: #ingredients) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setIngredients. #value -> val } ]; yourself);
                add: (Label new text: 'Recipe'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                add: (TextField new text: (model at: #recipeBody) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setRecipeBody. #value -> val } ]; yourself);
                add: (VerticalStack new
                    spacing: 8;
                    add: (HorizontalStack new
                        spacing: 8;
                        add: (Label new text: 'Review'; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                        add: (Label new text: ((model at: #value) asString, ' / 10 ★'); alignment: #center; fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                        yourself);
                    yourself);
                add: (VerticalStack new
                    spacing: 8;
                    add: (HorizontalStack new
                        spacing: 8;
                        add: (Slider new
                            value: (model at: #value);
                            alignment: #center;
                            onChange: [ :val | dispatch value: #{ #type -> #setValue. #value -> val } ];
                            min: 0;
                            max: 10;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            yourself);
                        add: (Stepper new
                            value: (model at: #recipeRating);
                            alignment: #center;
                            onChange: [ :val | dispatch value: #{ #type -> #setRecipeRating. #value -> val } ];
                            min: 0;
                            max: 10;
                            increment: 0.1;
                            yourself);
                        yourself);
                    yourself);
                add: (TextField new text: (model at: #recipeReview) asString; margin: '0,0,0,10'; onChange: [ :val | dispatch value: #{ #type -> #setRecipeReview. #value -> val } ]; yourself);
                yourself);
            yourself);
        add: (HorizontalStack new
        spacing: 8;
        add: (Button new
                text: 'Cancel';
                backgroundColor: '{AppThemeBinding Light=LightGray, Dark=DarkGray}';
                alignment: #stretch;
                foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
                cornerRadius: 0;
                padding: 8;
                onTap: [ dispatch value: #cancel ];
                yourself);
        add: ((model at: #buttonState) match: #{
                    #Disabled -> [
                        Button new
                            text: 'Save';
                            backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            alignment: #stretch;
                            foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                            cornerRadius: 0;
                            padding: 8;
                            onTap: [ dispatch value: #save ];
                            yourself
                    ].
                    #Normal -> [
                        Button new
                            text: 'Save';
                            backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            alignment: #stretch;
                            foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                            cornerRadius: 0;
                            padding: 8;
                            onTap: [ dispatch value: #save ];
                            yourself
                    ].
                    #_ -> [
                        Button new
                            text: 'Save';
                            backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            alignment: #stretch;
                            foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                            cornerRadius: 0;
                            padding: 8;
                            onTap: [ dispatch value: #save ];
                            yourself
                    ]
                });
        yourself);
        yourself
]

"Migrated from MAUI RecipeDetailPage.xaml + RecipeDetailViewModel"
SmalltalkMVUApp subclass: #RecipeDetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RecipeDetailPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #id -> ''.
        #recipeName -> ''.
        #imageUrl -> ''.
        #ingredientChecked -> false.
        #ingredientCheckList -> #( ).
        #recipeBody -> ''.
        #recipeList -> #( ).
        #recipeUrl -> ''.
        #recipeRating -> 0.0.
        #recipeReview -> ''.
        #recipeNameVisible -> false.
        #imageUrlVisible -> false.
        #ingredientsVisible -> false.
        #recipeBodyVisible -> false.
        #recipeUrlVisible -> false.
        #recipeReviewVisible -> false.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

RecipeDetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #editRecipe -> [
            "TODO (MAUI line 197): await Shell.Current.GoToAsync($'{nameof(EditRecipePage)}?{nameof(EditRecipeViewModel.Id)}={_itemI..."
            model at: #status putImmutable: 'editRecipe fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

RecipeDetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
            add: (Overlay new
                add: (Image new source: (model at: #imageUrl) asString; alignment: #stretch; yourself);
                add: (Label new
                    text: (model at: #recipeName) asString;
                    padding: 5;
                    margin: '15,0';
                    backgroundColor: '{AppThemeBinding Light=White, Dark=Black}';
                    alignment: #center;
                    fontSize: 24;
                    bold;
                    color: '{AppThemeBinding Light=Black, Dark=White}';
                    yourself);
            yourself);
            yourself);
        add: (ScrollView new
            add: (VerticalStack new
                add: (Label new
                    text: 'Ingredients:';
                    padding: 15;
                    fontSize: 17;
                    bold;
                    color: '{AppThemeBinding Light=#176515, Dark=White}';
                    yourself);
                add: (VerticalStack new
                    padding: '15,0';
                    yourself);
                add: (Label new
                    text: 'Recipe:';
                    padding: 15;
                    fontSize: 17;
                    bold;
                    color: '{AppThemeBinding Light=#176515, Dark=White}';
                    yourself);
                add: (VerticalStack new
                    padding: '20,5';
                    yourself);
                add: (Button new
                    text: 'Click here to view full recipe.';
                    margin: '25,0';
                    backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                    alignment: #start;
                    fontSize: 14;
                    foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                    cornerRadius: 0;
                    padding: 8;
                    onTap: [ dispatch value: #openUrl ];
                    yourself);
                add: (VerticalStack new
                    spacing: 8;
                    padding: 15;
                    add: (HorizontalStack new
                        spacing: 8;
                        add: (Label new text: 'Review:'; fontSize: 17; bold; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                        add: (Label new text: ((model at: #recipeRating) asString, ' / 10 ★'); fontSize: 16; color: '{AppThemeBinding Light=#176515, Dark=White}'; yourself);
                        yourself);
                    yourself);
                add: (Label new text: (model at: #recipeReview) asString; padding: 15; color: '{AppThemeBinding Light=Black, Dark=White}'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SearchResultDetailPage.xaml + SearchResultDetailViewModel"
SmalltalkMVUApp subclass: #SearchResultDetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SearchResultDetailPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #hit -> ''.
        #recipeName -> ''.
        #imageUrl -> ''.
        #ingredients -> #( ).
        #recipeBody -> ''.
        #recipeUrl -> ''.
        #recipeNameVisible -> false.
        #imageUrlVisible -> false.
        #ingredientsVisible -> false.
        #recipeBodyVisible -> false.
        #recipeUrlVisible -> false.
        #ingredientCheckList -> #( ).
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

SearchResultDetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #tap -> [
            "TODO (MAUI line 1): await Launcher.OpenAsync(url);"
            model at: #status putImmutable: 'tap fired'
        ].
        #addItem -> [
    model at: #items putImmutable: ((model at: #items) addImmutable: ('Box ', ((model at: #items) size) asString))
].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

SearchResultDetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
            add: (Overlay new
                add: (Image new source: (model at: #imageUrl) asString; alignment: #stretch; yourself);
                add: (Label new
                    text: (model at: #recipeName) asString;
                    padding: 5;
                    margin: '15,0';
                    backgroundColor: '{AppThemeBinding Light=White, Dark=Black}';
                    alignment: #center;
                    fontSize: 24;
                    bold;
                    color: '{AppThemeBinding Light=Black, Dark=White}';
                    yourself);
            yourself);
            yourself);
        add: (ScrollView new
            add: (VerticalStack new
                add: (Label new
                    text: 'Ingredients:';
                    padding: 15;
                    fontSize: 17;
                    bold;
                    color: '{AppThemeBinding Light=#176515, Dark=White}';
                    yourself);
                add: (VerticalStack new
                    padding: '15,0';
                    yourself);
                add: (Label new
                    text: 'Recipe:';
                    padding: 15;
                    fontSize: 17;
                    bold;
                    color: '{AppThemeBinding Light=#176515, Dark=White}';
                    yourself);
                add: (Button new
                    text: 'Click here to view full recipe.';
                    margin: '25,0,0,25';
                    backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                    alignment: #start;
                    fontSize: 14;
                    foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                    cornerRadius: 0;
                    padding: 8;
                    onTap: [ dispatch value: #openUrl ];
                    yourself);
                yourself);
            yourself);
        add: (Button new
            text: 'Add to My Recipes';
            backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
            bold;
            foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
            cornerRadius: 0;
            padding: 8;
            alignment: #stretch;
            onTap: [ dispatch value: #addItem ];
            yourself);
        yourself
]

"Migrated from MAUI SearchResultsPage.xaml + SearchResultsViewModel"
SmalltalkMVUApp subclass: #SearchResultsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SearchResultsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #recipeData -> ''.
        #searchQuery -> ''.
        #searchFilter -> ''.
        #noResultsLabel -> ''.
        #noResultsLabelVisible -> false.
        #searchResultsVisible -> false.
        #status -> 'Light theme'.
        #recipeDataHits -> #( ).
        #isDarkTheme -> false
    }
]

SearchResultsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSearchQuery -> [
            model at: #searchQuery putImmutable: (msg at: #value)
        ].
        #itemTapped -> [
            "TODO (MAUI line 130): if (hit == null)                 return;"
            "TODO (MAUI line 134): await Shell.Current.GoToAsync($'{nameof(SearchResultDetailPage)}?HitId={hit.Id}');"
            model at: #status putImmutable: 'itemTapped fired'
        ].
        #search -> [
    | next terms line |
    terms := (msg at: #value) ifNil: [ '' ] ifNotNil: [ (msg at: #value) asString ].
    line := 'Performed search for: ' , terms.
    next := model at: #performedSearches putImmutable: line , ' ' , (model at: #performedSearches) asString.
    next at: #status putImmutable: line
].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

SearchResultsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (TextField new
            text: (model at: #searchQuery) asString;
            backgroundColor: '{AppThemeBinding Light=White, Dark=Black}';
            onChange: [ :val | dispatch value: #{ #type -> #setSearchQuery. #value -> val } ];
            placeholder: 'Search recipes';
            foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
            placeholderColor: '{AppThemeBinding Light=#176515, Dark=LightGray}';
           ; rowWeight: 0; yourself);
        add: (Label new
            text: (model at: #noResultsLabel) asString;
            padding: '20,10,20,0';
            alignment: #center;
            italic;
            color: '{AppThemeBinding Light=Black, Dark=White}';
           ; rowWeight: 0; yourself);
        add: (ListView new
            items: (model at: #recipeDataHits);
            margin: 10;
            alignment: #stretch;
            spacing: 8;
            selectedItem: (model at: #selectedHit);
           ; rowWeight: 1; yourself);
        yourself
]

"Migrated from MAUI StartingPage.xaml + StartingPageViewModel"
SmalltalkMVUApp subclass: #StartingPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

StartingPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #recipeData -> ''.
        #searchQuery -> ''.
        #resultsQuery -> ''.
        #searchFilter -> ''.
        #resultsTitle -> ''.
        #noResultsLabel -> ''.
        #hits -> #( ).
        #route -> #home.
        #selectedRecipe -> #{ }.
        #savedRecipes -> (self starterRecipes).
        #recipeAdded -> false.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

StartingPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSearchQuery -> [
            model at: #searchQuery putImmutable: (msg at: #value)
        ].
        #search -> [
            | query |
            query := (model at: #searchQuery) asString.
            (query isNullOrWhiteSpace) ifTrue: [ model ] ifFalse: [
                self openResultsQuery: query filter: '' model: model
            ]
        ].
        #filteredSearch -> [
            | query filter |
            query := (model at: #searchQuery) asString.
            filter := (msg at: #value) asString.
            ((query isNullOrWhiteSpace) and: [ filter isNullOrWhiteSpace ]) ifTrue: [ model ] ifFalse: [
                self openResultsQuery: query filter: filter model: model
            ]
        ].
        #searchResults -> [
            | query filter |
            query := (model at: #resultsQuery) asString.
            filter := (model at: #searchFilter) asString.
            self openResultsQuery: query filter: filter model: model
        ].
        #setResultsQuery -> [
            model at: #resultsQuery putImmutable: (msg at: #value)
        ].
        #back -> [
            | next |
            next := model at: #route putImmutable: #home.
            next at: #searchQuery putImmutable: ''
        ].
        #openRecipe -> [
            self openRecipeNamed: ((msg at: #name) asString) model: model
        ].
        #backToResults -> [
            model at: #route putImmutable: #results
        ].
        #showCookbook -> [
            model at: #route putImmutable: #cookbook
        ].
        #showSearch -> [
            | next |
            next := model at: #route putImmutable: #home.
            next at: #searchQuery putImmutable: ''
        ].
        #addRecipe -> [
            self saveSelectedRecipe: model
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

StartingPageApp >> saveSelectedRecipe: model [
    | recipe name saved next |
    recipe := model at: #selectedRecipe.
    name := (recipe at: #name) asString.
    saved := model at: #savedRecipes.
    ((self recipe: saved includesName: name) == true) ifTrue: [
        ^ model at: #recipeAdded putImmutable: true
    ].
    next := model at: #savedRecipes putImmutable: (((#( ) addImmutable: recipe) concat: saved)).
    ^ next at: #recipeAdded putImmutable: true
]

StartingPageApp >> openRecipeNamed: name model: model [
    | recipe |
    recipe := self findRecipeNamed: name in: (self allRecipes).
    (recipe == nil) ifFalse: [ ^ self showRecipe: recipe model: model ].
    recipe := self findRecipeNamed: name in: (model at: #savedRecipes).
    (recipe == nil) ifTrue: [ ^ model ].
    ^ self showRecipe: recipe model: model
]

StartingPageApp >> showRecipe: recipe model: model [
    | next |
    next := model at: #route putImmutable: #detail.
    next := next at: #selectedRecipe putImmutable: recipe.
    ^ next at: #recipeAdded putImmutable: (self recipe: (model at: #savedRecipes) includesName: ((recipe at: #name) asString))
]

StartingPageApp >> findRecipeNamed: name in: recipes [
    | matches |
    matches := recipes select: [ :item | ((item at: #name) asString) = name ].
    (matches size = 0) ifTrue: [ ^ nil ].
    ^ matches at: 1
]

StartingPageApp >> recipe: recipes includesName: name [
    ^ ((recipes select: [ :item | ((item at: #name) asString) = name ]) size > 0)
]

StartingPageApp >> starterRecipes [
    ^ #(
        #{ #name -> '달걀말이 (Korean Egg Roll)'. #url -> ''. #image -> 'https://www.koreanbapsang.com/wp-content/uploads/2019/10/DSC_1183-2.jpg'. #ingredients -> #( '1 scallion' '8 eggs' 'canola oil' '1 tbsp salt' '1 tbsp pepper' ) }
        #{ #name -> '된장찌개 (Korean Soybean Paste Stew)'. #url -> ''. #image -> 'https://mblogthumb-phinf.pstatic.net/MjAxNzEyMjlfMTQ0/MDAxNTE0NTM2MTcwMzM5.feATDxTPqCzmnlXqheAC87Fk0pMo_9uz3fj8FDu1zgwg.qdar-w_Xggvqp9IB8bPMwGMRaCt_CvGgDfqFCwbt6Zog.JPEG.sundoong2/image_1532650841514535869603.jpg?type=w800'. #ingredients -> #( '된장' 'potato' 'carrot' 'onion' 'tofu' ) }
        #{ #name -> 'Salmon Bake'. #url -> ''. #image -> 'https://www.inspiredtaste.net/wp-content/uploads/2018/09/Easy-Oven-Baked-Salmon-Recipe-2-1200.jpg'. #ingredients -> #( 'salmon' 'masago' 'mayo' 'olive oil' 'salt' 'pepper' ) }
    )
]

StartingPageApp >> tabBar: model dispatch: dispatch selected: which [
    | searchOn cookbookOn |
    searchOn := which == #search.
    cookbookOn := which == #cookbook.
    ^ VerticalStack new
        alignment: #center;
        spacing: 0;
        margin: '0,6,0,14';
        rowWeight: 0;
        add: (Card new
            alignment: #center;
            cornerRadius: 22;
            padding: 4;
            backgroundColor: '{AppThemeBinding Light=White, Dark=#1C1C1E}';
            borderThickness: 0;
            shadowColor: '#000000';
            shadowOpacity: 0.12;
            shadowRadius: 10;
            shadowOffset: '0,2';
            add: (HorizontalStack new
                spacing: 4;
                add: (Button new
                    text: 'Recipe Search';
                    imageSource: 'search.png';
                    imageWidth: 18;
                    imageHeight: 18;
                    fontSize: 12;
                    height: 34;
                    padding: '12,4';
                    cornerRadius: 16;
                    backgroundColor: (searchOn ifTrue: [ '{AppThemeBinding Light=#E8E8ED, Dark=#3A3A3C}' ] ifFalse: [ '#00000000' ]);
                    foregroundColor: (searchOn ifTrue: [ '{AppThemeBinding Light=#176515, Dark=White}' ] ifFalse: [ '{AppThemeBinding Light=#587656, Dark=LightGray}' ]);
                    onTap: [ dispatch value: #showSearch ];
                    yourself);
                add: (Button new
                    text: 'My Recipes';
                    imageSource: 'cookbook.png';
                    imageWidth: 18;
                    imageHeight: 18;
                    fontSize: 12;
                    height: 34;
                    padding: '12,4';
                    cornerRadius: 16;
                    backgroundColor: (cookbookOn ifTrue: [ '{AppThemeBinding Light=#E8E8ED, Dark=#3A3A3C}' ] ifFalse: [ '#00000000' ]);
                    foregroundColor: (cookbookOn ifTrue: [ '{AppThemeBinding Light=#176515, Dark=White}' ] ifFalse: [ '{AppThemeBinding Light=#587656, Dark=LightGray}' ]);
                    onTap: [ dispatch value: #showCookbook ];
                    yourself);
                yourself);
            yourself);
        yourself
]

StartingPageApp >> cookbookView: model dispatch: dispatch [
    | saved column |
    saved := model at: #savedRecipes.
    column := saved inject: (VerticalStack new spacing: 12; yourself) into: [ :stack :hit |
        stack add: (Card new
            padding: 0;
            cornerRadius: 8;
            borderThickness: 0;
            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
            add: (Image new
                source: (hit at: #image);
                height: 280;
                aspect: #fill;
                alignment: #stretch;
                onTap: [ dispatch value: #{ #type -> #openRecipe. #name -> (hit at: #name) } ];
                yourself);
            add: (Label new
                text: (hit at: #name);
                padding: '8,10';
                alignment: #center;
                bold;
                fontSize: 16;
                color: '{AppThemeBinding Light=Black, Dark=White}';
                yourself);
            yourself)
    ].
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        backgroundColor: '{AppThemeBinding Light=White, Dark=Black}';
        add: (Label new
            text: 'WhatToEat';
            alignment: #center;
            fontSize: 17;
            color: '{AppThemeBinding Light=#176515, Dark=White}';
            margin: '0,12,0,8';
            rowWeight: 0;
            yourself);
        add: (Label new
            text: 'Your recipes';
            margin: '20,8,20,8';
            fontSize: 30;
            bold;
            color: '{AppThemeBinding Light=Black, Dark=White}';
            rowWeight: 0;
            yourself);
        add: (ScrollView new
            margin: '20,0,20,8';
            rowWeight: 1;
            add: column;
            yourself);
        add: (self tabBar: model dispatch: dispatch selected: #cookbook);
        yourself
]

StartingPageApp >> openResultsQuery: query filter: filter model: model [
    | hits next title label |
    hits := self recipesForQuery: query filter: filter.
    title := (query isNullOrWhiteSpace) ifTrue: [ self titleForFilter: filter ] ifFalse: [ query ].
    label := (query isNullOrWhiteSpace) ifTrue: [ filter ] ifFalse: [ query ].
    next := model at: #route putImmutable: #results.
    next := next at: #hits putImmutable: hits.
    next := next at: #searchFilter putImmutable: filter.
    next := next at: #resultsQuery putImmutable: query.
    next := next at: #resultsTitle putImmutable: title.
    next := next at: #searchQuery putImmutable: ''.
    next at: #noResultsLabel putImmutable: ('Sorry! We couldn''t find any recipes for ''' , label , '''. Try searching for a different recipe!')
]

StartingPageApp >> recipesForQuery: query filter: filter [
    | byQuery |
    (query isNullOrWhiteSpace) ifFalse: [
        byQuery := self filterRecipes: (self allRecipes) by: query.
        (byQuery size > 0) ifTrue: [ ^ byQuery ]
    ].
    (filter isNullOrWhiteSpace) ifTrue: [ ^ #( ) ].
    ^ self filterRecipes: (self allRecipes) by: filter
]

StartingPageApp >> filterRecipes: recipes by: filter [
    | text |
    (filter isNullOrWhiteSpace) ifTrue: [ ^ recipes ].
    (filter includesSubstring: '&') ifTrue: [
        ^ (filter stringToListSeparators: #('&')) inject: recipes into: [ :acc :part |
            self filterRecipes: acc by: (part trim)
        ]
    ].
    (filter beginsWith: 'mealType=') ifTrue: [
        ^ self recipes: recipes tagged: (self mealTag: (filter copyFrom: 10 to: filter size))
    ].
    (filter beginsWith: 'dishType=') ifTrue: [
        ^ self recipes: recipes tagged: (self mealTag: (filter copyFrom: 10 to: filter size))
    ].
    (filter beginsWith: 'health=') ifTrue: [
        ^ self recipes: recipes tagged: (self healthTag: (filter copyFrom: 8 to: filter size))
    ].
    (filter beginsWith: 'diet=') ifTrue: [
        ^ self recipes: recipes tagged: (self healthTag: (filter copyFrom: 6 to: filter size))
    ].
    text := filter asLowercase.
    ^ recipes select: [ :recipe |
        (((recipe at: #name) asLowercase) includesSubstring: text) or: [
            ((((recipe at: #ingredients) select: [ :item | (item asLowercase) includesSubstring: text ]) size > 0)) or: [
                (((recipe at: #tags) select: [ :tag | (tag asLowercase) includesSubstring: text ]) size > 0)
            ]
        ]
    ]
]

StartingPageApp >> recipes: recipes tagged: needle [
    ^ recipes select: [ :recipe |
        (((recipe at: #tags) select: [ :tag | (tag asLowercase) includesSubstring: needle ]) size > 0)
    ]
]

StartingPageApp >> mealTag: value [
    (value = 'brunch') ifTrue: [ ^ 'breakfast' ].
    (value = 'teatime') ifTrue: [ ^ 'snack' ].
    (value = 'desserts') ifTrue: [ ^ 'dessert' ].
    ^ value asLowercase
]

StartingPageApp >> healthTag: value [
    (value = 'keto-friendly') ifTrue: [ ^ 'keto' ].
    ^ value asLowercase
]

StartingPageApp >> titleForFilter: filter [
    (filter = 'mealType=breakfast') ifTrue: [ ^ 'Breakfast' ].
    (filter = 'mealType=lunch') ifTrue: [ ^ 'Lunch' ].
    (filter = 'mealType=dinner') ifTrue: [ ^ 'Dinner' ].
    (filter = 'mealType=snack') ifTrue: [ ^ 'Snack' ].
    (filter = 'dishType=desserts') ifTrue: [ ^ 'Dessert' ].
    (filter = 'dishType=drinks') ifTrue: [ ^ 'Drinks' ].
    (filter = 'diet=balanced') ifTrue: [ ^ 'Balanced' ].
    (filter = 'health=vegetarian') ifTrue: [ ^ 'Vegetarian' ].
    (filter = 'health=vegan') ifTrue: [ ^ 'Vegan' ].
    (filter = 'health=kosher') ifTrue: [ ^ 'Kosher' ].
    (filter = 'health=gluten-free') ifTrue: [ ^ 'Gluten-free' ].
    (filter = 'health=keto-friendly') ifTrue: [ ^ 'Keto' ].
    ^ filter
]

StartingPageApp >> allRecipes [
    ^ #(
        #{ #name -> 'Classic Greek Salad'. #url -> 'https://www.italianbellavita.com/2022/08/how-to-make-a-classic-greek-salad/'. #image -> 'https://www.italianbellavita.com/wp-content/uploads/2022/08/739C7136-CBA2-4DDC-8D56-ECA409F69AB9-3.jpeg'. #ingredients -> #( 'Tomatoes' 'Cucumbers' 'Red onion' 'Feta cheese' 'Olives' 'Olive oil' 'Oregano' ). #tags -> #( 'Mediterranean' 'Salad' 'Lunch' 'Dinner' 'Vegetarian' 'Gluten-free' 'Balanced' ) }
        #{ #name -> 'Southern Fried Chicken'. #url -> 'https://www.tasteofhome.com/recipes/real-southern-fried-chicken/'. #image -> 'https://www.tasteofhome.com/wp-content/uploads/2018/01/Crispy-Fried-Chicken_EXPS_TOHJJ22_6445_DR_02_03_11b.jpg'. #ingredients -> #( 'Chicken pieces' 'Buttermilk' 'Flour' 'Paprika' 'Salt' 'Pepper' 'Oil for frying' ). #tags -> #( 'American' 'Dinner' 'Lunch' 'Balanced' ) }
        #{ #name -> 'Authentic Mexican Tacos'. #url -> 'https://thekitchencommunity.org/mexican-tacos/'. #image -> 'https://thekitchencommunity.org/wp-content/uploads/2021/11/shutterstock_1690419967.jpg'. #ingredients -> #( 'Corn tortillas' 'Grilled meat' 'Cilantro' 'Onions' 'Lime' 'Salsa' ). #tags -> #( 'Mexican' 'Dinner' 'Lunch' 'Gluten-free' 'Balanced' ) }
        #{ #name -> 'Easy Pumpkin Pie'. #url -> 'https://brooklynfarmgirl.com/easy-pumpkin-pie-recipe/'. #image -> 'https://brooklynfarmgirl.com/wp-content/uploads/2019/10/Easy-Pumpkin-Pie-Recipe_3-650x975.jpg'. #ingredients -> #( 'Pumpkin puree' 'Eggs' 'Sugar' 'Cinnamon' 'Nutmeg' 'Pie crust' ). #tags -> #( 'American' 'Dessert' 'Vegetarian' 'Balanced' ) }
        #{ #name -> 'Spaghetti Carbonara'. #url -> 'https://brooklynfarmgirl.com/baked-spaghetti-casserole/'. #image -> 'https://brooklynfarmgirl.com/wp-content/uploads/2022/06/Baked-Spaghetti-Casserole-_13-650x975.jpg'. #ingredients -> #( 'Spaghetti' 'Eggs' 'Pancetta' 'Parmesan cheese' 'Salt' 'Pepper' ). #tags -> #( 'Italian' 'Dinner' 'Balanced' ) }
        #{ #name -> 'Caprese Salad'. #url -> 'https://www.acouplecooks.com/caprese-salad/'. #image -> 'https://www.acouplecooks.com/wp-content/uploads/2019/07/Mozzarella-Tomato-Basil-Salad-008.jpg'. #ingredients -> #( 'Tomatoes' 'Mozzarella cheese' 'Basil leaves' 'Olive oil' 'Balsamic vinegar' 'Salt' ). #tags -> #( 'Italian' 'Salad' 'Lunch' 'Appetizer' 'Vegetarian' 'Gluten-free' 'Balanced' 'Keto' ) }
        #{ #name -> 'Meat Lover''s Pizza'. #url -> 'https://www.jessicagavin.com/meat-lovers-pizza/'. #image -> 'https://www.jessicagavin.com/wp-content/uploads/2022/02/meat-lovers-pizza-28.jpg'. #ingredients -> #( 'Cheese' 'Ground beef' 'Tomatoes' 'Olive oil' 'Eggs' ). #tags -> #( 'Italian' 'Dinner' 'Lunch' 'Balanced' ) }
        #{ #name -> 'Vegetarian Buddha Bowl'. #url -> 'https://cookieandkate.com/buddha-bowl-recipe/'. #image -> 'https://cookieandkate.com/images/2017/10/best-buddha-bowl-recipe-4.jpg'. #ingredients -> #( 'Quinoa' 'Chickpeas' 'Avocado' 'Spinach' 'Carrots' 'Tahini dressing' ). #tags -> #( 'International' 'Lunch' 'Dinner' 'Vegetarian' 'Vegan' 'Balanced' 'Gluten-free' ) }
        #{ #name -> 'Honey Garlic Salmon'. #url -> 'https://www.wellplated.com/honey-garlic-salmon/'. #image -> 'https://www.wellplated.com/wp-content/uploads/2021/02/Easy-Honey-Garlic-Salmon.jpg'. #ingredients -> #( 'Salmon fillets' 'Honey' 'Garlic' 'Soy sauce' 'Lemon juice' 'Olive oil' ). #tags -> #( 'Seafood' 'Dinner' 'Balanced' 'Gluten-free' 'Keto' ) }
        #{ #name -> 'Cajun Shrimp Pasta'. #url -> 'https://www.dinneratthezoo.com/cajun-shrimp-pasta/'. #image -> 'https://www.dinneratthezoo.com/wp-content/uploads/2019/05/cajun-shrimp-pasta-4.jpg'. #ingredients -> #( 'Shrimp' 'Pasta' 'Heavy cream' 'Garlic' 'Parmesan cheese' 'Cajun seasoning' ). #tags -> #( 'Cajun' 'Dinner' 'Seafood' 'Balanced' ) }
        #{ #name -> 'Creamy Mushroom Risotto'. #url -> 'https://www.recipetineats.com/mushroom-risotto/'. #image -> 'https://www.recipetineats.com/tachyon/2019/10/Mushroom-Risotto_7.jpg'. #ingredients -> #( 'Arborio rice' 'Mushrooms' 'Onion' 'Garlic' 'Parmesan cheese' 'Chicken broth' ). #tags -> #( 'Italian' 'Dinner' 'Vegetarian' 'Balanced' 'Gluten-free' ) }
        #{ #name -> 'Teriyaki Chicken'. #url -> 'https://www.wellplated.com/teriyaki-chicken/'. #image -> 'https://www.wellplated.com/wp-content/uploads/2023/03/Teriyaki-Chicken-Marinade.jpg'. #ingredients -> #( 'Chicken thighs' 'Soy sauce' 'Brown sugar' 'Garlic' 'Ginger' 'Cornstarch' ). #tags -> #( 'Asian' 'Japanese' 'Dinner' 'Lunch' 'Balanced' 'Gluten-free' ) }
        #{ #name -> 'Classic Margherita Pizza'. #url -> 'https://www.acouplecooks.com/margherita-pizza/'. #image -> 'https://www.acouplecooks.com/wp-content/uploads/2022/10/Margherita-Pizza-082.jpg'. #ingredients -> #( 'Pizza dough' 'Tomato sauce' 'Fresh mozzarella' 'Basil' 'Olive oil' ). #tags -> #( 'Italian' 'Dinner' 'Lunch' 'Vegetarian' 'Balanced' ) }
        #{ #name -> 'Homemade Sushi Rolls'. #url -> 'https://www.justonecookbook.com/sushi-rolls/'. #image -> 'https://www.justonecookbook.com/wp-content/uploads/2020/01/Sushi-Rolls-Maki-Sushi-%E2%80%93-Hosomaki-1106-II.jpg'. #ingredients -> #( 'Sushi rice' 'Nori sheets' 'Salmon' 'Avocado' 'Cucumber' 'Soy sauce' ). #tags -> #( 'Japanese' 'Asian' 'Dinner' 'Lunch' 'Balanced' 'Gluten-free' ) }
        #{ #name -> 'Spicy Thai Basil Chicken'. #url -> 'https://www.recipetineats.com/thai-basil-chicken/'. #image -> 'https://www.recipetineats.com/tachyon/2017/03/Thai-Chilli-Basil-Chicken_6.jpg'. #ingredients -> #( 'Chicken breast' 'Thai basil' 'Garlic' 'Soy sauce' 'Oyster sauce' 'Chili flakes' ). #tags -> #( 'Thai' 'Asian' 'Dinner' 'Spicy' 'Balanced' 'Gluten-free' ) }
        #{ #name -> 'Chocolate Lava Cake'. #url -> 'https://www.sallysbakingaddiction.com/chocolate-lava-cakes/'. #image -> 'https://sallysbakingaddiction.com/wp-content/uploads/2017/02/lava-cake.jpg'. #ingredients -> #( 'Dark chocolate' 'Butter' 'Sugar' 'Eggs' 'Flour' 'Cocoa powder' ). #tags -> #( 'Dessert' 'Vegetarian' 'Balanced' ) }
        #{ #name -> 'Teriyaki Beef Stir Fry'. #url -> 'https://www.wellplated.com/teriyaki-beef-stir-fry/'. #image -> 'https://www.wellplated.com/wp-content/uploads/2020/05/Teriyaki-Beef-Stir-Fry.jpg'. #ingredients -> #( 'Beef strips' 'Soy sauce' 'Ginger' 'Garlic' 'Bell peppers' 'Broccoli' ). #tags -> #( 'Asian' 'Japanese' 'Dinner' 'Balanced' 'Gluten-free' ) }
        #{ #name -> 'Cheesy Baked Ziti'. #url -> 'https://www.spendwithpennies.com/baked-ziti/'. #image -> 'https://www.spendwithpennies.com/wp-content/uploads/2023/03/Easy-Baked-Ziti-SpendWithPennies-5-800x1200.jpg'. #ingredients -> #( 'Ziti pasta' 'Ricotta cheese' 'Mozzarella cheese' 'Marinara sauce' 'Garlic' 'Italian seasoning' ). #tags -> #( 'Italian' 'Dinner' 'Vegetarian' 'Balanced' ) }
        #{ #name -> 'Avocado Toast with Egg'. #url -> 'https://cookieandkate.com/avocado-toast-recipe/'. #image -> 'https://cookieandkate.com/images/2012/04/avocado-toast-recipe-3.jpg'. #ingredients -> #( 'Bread' 'Avocado' 'Eggs' 'Cherry tomatoes' 'Salt' 'Pepper' 'Olive oil' ). #tags -> #( 'Breakfast' 'Vegetarian' 'Balanced' ) }
        #{ #name -> 'Overnight Oats with Berries'. #url -> 'https://www.acouplecooks.com/overnight-oats/'. #image -> 'https://images.unsplash.com/photo-1517673132405-a56a62b18caf?auto=format&fit=crop&w=800&q=60'. #ingredients -> #( 'Rolled oats' 'Milk' 'Greek yogurt' 'Chia seeds' 'Honey' 'Mixed berries' ). #tags -> #( 'Breakfast' 'Vegetarian' 'Balanced' ) }
        #{ #name -> 'Quinoa Stuffed Bell Peppers'. #url -> 'https://www.wellplated.com/quinoa-stuffed-peppers/'. #image -> 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=800&q=60'. #ingredients -> #( 'Bell peppers' 'Quinoa' 'Black beans' 'Corn' 'Tomatoes' 'Cheese' 'Cumin' ). #tags -> #( 'Dinner' 'Vegetarian' 'Gluten-free' 'Balanced' ) }
        #{ #name -> 'Berry Smoothie Bowl'. #url -> 'https://cookieandkate.com/acai-bowl-recipe/'. #image -> 'https://images.unsplash.com/photo-1494597564530-871f2b93ac55?auto=format&fit=crop&w=800&q=60'. #ingredients -> #( 'Frozen mixed berries' 'Banana' 'Greek yogurt' 'Almond milk' 'Granola' 'Honey' ). #tags -> #( 'Breakfast' 'Snack' 'Vegetarian' 'Balanced' ) }
        #{ #name -> 'Keto Bacon and Egg Cups'. #url -> 'https://www.wholesomeyum.com/recipes/bacon-egg-muffins-recipe/'. #image -> 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?auto=format&fit=crop&w=800&q=60'. #ingredients -> #( 'Eggs' 'Bacon' 'Cheese' 'Bell peppers' 'Spinach' ). #tags -> #( 'Breakfast' 'Keto' 'Gluten-free' 'Low-carb' ) }
        #{ #name -> 'Vegan Chickpea Curry'. #url -> 'https://rainbowplantlife.com/vegan-chickpea-curry/'. #image -> 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=800&q=60'. #ingredients -> #( 'Chickpeas' 'Coconut milk' 'Tomatoes' 'Onion' 'Garlic' 'Curry powder' 'Cilantro' ). #tags -> #( 'Indian' 'Dinner' 'Vegan' 'Vegetarian' 'Gluten-free' 'Balanced' ) }
        #{ #name -> 'Kosher Beef Brisket'. #url -> 'https://toriavey.com/toris-kitchen/savory-slow-cooker-brisket/'. #image -> 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=800&q=60'. #ingredients -> #( 'Beef brisket' 'Onions' 'Carrots' 'Garlic' 'Beef broth' 'Tomato paste' 'Kosher salt' ). #tags -> #( 'Jewish' 'Dinner' 'Kosher' 'Gluten-free' ) }
        #{ #name -> 'Homemade Lemonade'. #url -> 'https://www.acouplecooks.com/lemonade-recipe/'. #image -> 'https://images.unsplash.com/photo-1621263764928-df1444c5e859?auto=format&fit=crop&w=800&q=60'. #ingredients -> #( 'Lemons' 'Sugar' 'Water' 'Mint leaves' ). #tags -> #( 'Drinks' 'Vegan' 'Vegetarian' 'Gluten-free' ) }
    )
]

StartingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ((model at: #route) == #detail) ifTrue: [ ^ self detailView: model dispatch: dispatch ].
    ((model at: #route) == #results) ifTrue: [ ^ self resultsView: model dispatch: dispatch ].
    ((model at: #route) == #cookbook) ifTrue: [ ^ self cookbookView: model dispatch: dispatch ].
    ^ self homeView: model dispatch: dispatch
]

StartingPageApp >> detailView: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | recipe ingredients |
    recipe := model at: #selectedRecipe.
    ingredients := (recipe at: #ingredients) inject: (VerticalStack new padding: '15,0'; spacing: 4; yourself) into: [ :stack :item |
        stack add: (Label new
            text: item;
            margin: '10,2';
            color: '{AppThemeBinding Light=Black, Dark=White}';
            yourself)
    ].
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        backgroundColor: '{AppThemeBinding Light=White, Dark=Black}';
        add: (Label new
            text: '‹ Search';
            fontSize: 17;
            margin: '12,12,12,0';
            color: '{AppThemeBinding Light=#176515, Dark=White}';
            onTap: [ dispatch value: #backToResults ];
            rowWeight: 0;
            yourself);
        add: (Label new
            text: (recipe at: #name) asString;
            alignment: #center;
            fontSize: 17;
            margin: '12,4,12,8';
            color: '{AppThemeBinding Light=#176515, Dark=White}';
            rowWeight: 0;
            yourself);
        add: (Overlay new
            height: 280;
            margin: '15,0,15,10';
            rowWeight: 0;
            add: (Image new
                source: (recipe at: #image) asString;
                height: 280;
                aspect: #fill;
                alignment: #stretch;
                yourself);
            add: (Label new
                text: (recipe at: #name) asString;
                padding: 5;
                margin: '15,0';
                backgroundColor: '{AppThemeBinding Light=White, Dark=Black}';
                alignment: #center;
                fontSize: 24;
                bold;
                color: '{AppThemeBinding Light=Black, Dark=White}';
                yourself);
            yourself);
        add: (ScrollView new
            rowWeight: 1;
            add: (VerticalStack new
                spacing: 0;
                add: (Label new
                    text: 'Ingredients:';
                    padding: 15;
                    fontSize: 17;
                    bold;
                    color: '{AppThemeBinding Light=#176515, Dark=White}';
                    yourself);
                add: ingredients;
                add: (Label new
                    text: 'Recipe:';
                    padding: 15;
                    fontSize: 17;
                    bold;
                    color: '{AppThemeBinding Light=#176515, Dark=White}';
                    yourself);
                add: (Button new
                    text: 'Click here to view full recipe.';
                    margin: '25,0,15,16';
                    backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                    alignment: #start;
                    fontSize: 14;
                    foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
                    cornerRadius: 0;
                    padding: 8;
                    onTap: [ dispatch value: #{ #type -> #openUrl. #value -> (recipe at: #url) } ];
                    yourself);
                yourself);
            yourself);
        add: (Label new
            text: 'This recipe has been added to your personal recipe collection! Go to the My Recipes tab to view it.';
            padding: '16,8';
            alignment: #center;
            color: '{AppThemeBinding Light=#176515, Dark=White}';
            visible: ((model at: #recipeAdded) == true);
            rowWeight: 0;
            yourself);
        add: (Button new
            text: (((model at: #recipeAdded) == true) ifTrue: [ 'Added to My Recipes' ] ifFalse: [ 'Add to My Recipes' ]);
            margin: '15,0,15,8';
            backgroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
            bold;
            foregroundColor: '{AppThemeBinding Light=White, Dark=#176515}';
            cornerRadius: 0;
            padding: 12;
            alignment: #stretch;
            onTap: [ dispatch value: #addRecipe ];
            rowWeight: 0;
            yourself);
        add: (self tabBar: model dispatch: dispatch selected: #none);
        yourself
]

StartingPageApp >> resultsView: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | hits column |
    hits := model at: #hits.
    column := hits inject: (VerticalStack new spacing: 12; yourself) into: [ :stack :hit |
        stack add: (Card new
            padding: 0;
            cornerRadius: 8;
            borderThickness: 0;
            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
            add: (Image new
                source: (hit at: #image);
                height: 220;
                aspect: #fill;
                alignment: #stretch;
                onTap: [ dispatch value: #{ #type -> #openRecipe. #name -> (hit at: #name) } ];
                yourself);
            add: (Label new
                text: (hit at: #name);
                padding: '8,10';
                alignment: #center;
                bold;
                fontSize: 16;
                color: '{AppThemeBinding Light=Black, Dark=White}';
                onTap: [ dispatch value: #{ #type -> #openRecipe. #name -> (hit at: #name) } ];
                yourself);
            yourself)
    ].
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        backgroundColor: '{AppThemeBinding Light=White, Dark=Black}';
        add: (Label new
            text: '‹ WhatToEat';
            fontSize: 17;
            margin: '12,12,12,0';
            color: '{AppThemeBinding Light=#176515, Dark=White}';
            onTap: [ dispatch value: #back ];
            rowWeight: 0;
            yourself);
        add: (Label new
            text: 'Search all recipes';
            margin: '15,8,15,0';
            fontSize: 24;
            bold;
            color: '{AppThemeBinding Light=Black, Dark=White}';
            rowWeight: 0;
            yourself);
        add: (Label new
            text: (model at: #resultsTitle) asString;
            margin: '15,4,15,0';
            fontSize: 16;
            color: '{AppThemeBinding Light=#176515, Dark=White}';
            rowWeight: 0;
            yourself);
        add: (TextField new
            text: (model at: #resultsQuery) asString;
            margin: '5,8,5,0';
            searchBar;
            cornerRadius: 10;
            padding: '8,8,12,8';
            backgroundColor: '{AppThemeBinding Light=#E9E9EE, Dark=#2C2C2E}';
            borderColor: '#00000000';
            onChange: [ :val | dispatch value: #{ #type -> #setResultsQuery. #value -> val } ];
            onSubmit: [ dispatch value: #searchResults ];
            placeholder: 'Search recipes';
            fontSize: 14;
            foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
            placeholderColor: '{AppThemeBinding Light=#176515, Dark=LightGray}';
            rowWeight: 0;
            yourself);
        add: (Label new
            text: (model at: #noResultsLabel) asString;
            padding: '20,16';
            alignment: #center;
            italic;
            visible: ((model at: #hits) size = 0);
            color: '{AppThemeBinding Light=Black, Dark=White}';
            rowWeight: 0;
            yourself);
        add: (ScrollView new
            margin: '12,8,12,12';
            rowWeight: 1;
            add: column;
            yourself);
        yourself
]

StartingPageApp >> homeView: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        backgroundColor: '{AppThemeBinding Light=White, Dark=Black}';
        add: (Label new
            text: 'WhatToEat';
            alignment: #center;
            fontSize: 17;
            color: '{AppThemeBinding Light=#176515, Dark=White}';
            margin: '0,12,0,8';
            rowWeight: 0;
            yourself);
        add: (Card new
            height: 1;
            padding: 0;
            cornerRadius: 0;
            borderThickness: 0;
            backgroundColor: '{AppThemeBinding Light=#E6E6E6, Dark=#2A2A2A}';
            rowWeight: 0;
            yourself);
        add: (ScrollView new
            rowWeight: 1;
            add: (VerticalStack new
            spacing: 8;
            margin: '5,0,5,0';
            add: (Label new
                text: 'Find the recipe for you';
                margin: '15,15,15,0';
                fontSize: 24;
                bold;
                color: '{AppThemeBinding Light=Black, Dark=White}';
                yourself);
            add: (TextField new
                text: (model at: #searchQuery) asString;
                margin: '0,5,0,5';
                searchBar;
                cornerRadius: 10;
                padding: '8,8,12,8';
                backgroundColor: '{AppThemeBinding Light=#E9E9EE, Dark=#2C2C2E}';
                borderColor: '#00000000';
                onChange: [ :val | dispatch value: #{ #type -> #setSearchQuery. #value -> val } ];
                onSubmit: [ dispatch value: #search ];
                placeholder: 'Search recipes';
                fontSize: 14;
                foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
                placeholderColor: '{AppThemeBinding Light=#176515, Dark=LightGray}';
                yourself);
            add: (VerticalStack new
                spacing: 8;
                margin: '20,8,20,8';
                add: (Label new text: 'Search by meal type'; fontSize: 24; bold; color: '{AppThemeBinding Light=Black, Dark=White}'; yourself);
                add: (ScrollView new
                    margin: '0,0,0,10';
                    orientation: #horizontal;
                    add: (HorizontalStack new
                        padding: '0,5';
                        spacing: 10;
                        add: (Button new
                            text: 'Breakfast';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'breakfast.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'mealType=breakfast' } ];
                            yourself);
                        add: (Button new
                            text: 'Lunch';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'lunch.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'mealType=lunch' } ];
                            yourself);
                        add: (Button new
                            text: 'Dinner';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'dinner.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'mealType=dinner' } ];
                            yourself);
                        add: (Button new
                            text: 'Snack';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'snack.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'mealType=snack' } ];
                            yourself);
                        add: (Button new
                            text: 'Dessert';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'dessert.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'dishType=desserts' } ];
                            yourself);
                        add: (Button new
                            text: 'Drinks';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'drinks.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'dishType=drinks' } ];
                            yourself);
                        yourself);
                    yourself);
                add: (Label new text: 'Search by diet'; fontSize: 24; bold; color: '{AppThemeBinding Light=Black, Dark=White}'; yourself);
                add: (ScrollView new
                    margin: '0,0,0,10';
                    orientation: #horizontal;
                    add: (HorizontalStack new
                        padding: '0,5';
                        spacing: 10;
                        add: (Button new
                            text: 'Balanced';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'balanced.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'diet=balanced' } ];
                            yourself);
                        add: (Button new
                            text: 'Vegetarian';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'vegetarian.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'health=vegetarian' } ];
                            yourself);
                        add: (Button new
                            text: 'Vegan';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'vegan.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'health=vegan' } ];
                            yourself);
                        add: (Button new
                            text: 'Kosher';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'kosher.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'health=kosher' } ];
                            yourself);
                        add: (Button new
                            text: 'Gluten-free';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'gluten_free.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'health=gluten-free' } ];
                            yourself);
                        add: (Button new
                            text: 'Keto';
                            padding: '5,15';
                            backgroundColor: '{AppThemeBinding Light=#F7F7F7, Dark=#2A2A2A}';
                            fontSize: 24;
                            bold;
                            foregroundColor: '{AppThemeBinding Light=#176515, Dark=White}';
                            cornerRadius: 8;
                            contentLayout: #top;
                            contentSpacing: 0;
                            minimumWidth: 150;
                            imageWidth: 80;
                            imageHeight: 80;
                            alignment: #center;
                            imageSource: 'keto.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'health=keto-friendly' } ];
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
            yourself);
        add: (self tabBar: model dispatch: dispatch selected: #search);
        yourself
]

"Shared fallback for the migrated flyout status bar. Platform files override this selector."
SmalltalkObject subclass: #FlyoutChrome
    instanceVariableNames: ''
    classVariableNames: ''.

FlyoutChrome class >> applyStatusBarForRoute: route [
    <protocol: 'native-shared'>
    ^ 'status:' , route asString
]
