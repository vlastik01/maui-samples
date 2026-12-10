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
            "TODO (MAUI line 1): await OnSearch();"
            model at: #status putImmutable: 'search fired'
        ].
        #filteredSearch -> [
            "TODO (MAUI line 1): await OnSearch(filter);"
            model at: #status putImmutable: 'filteredSearch fired'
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

StartingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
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
                backgroundColor: '{AppThemeBinding Light=White, Dark=Black}';
                onChange: [ :val | dispatch value: #{ #type -> #setSearchQuery. #value -> val } ];
                placeholder: 'Search recipes';
                fontSize: 14;
                foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
                placeholderColor: '{AppThemeBinding Light=#176515, Dark=LightGray}';
                yourself);
            add: (VerticalStack new
                spacing: 8;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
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
                            cornerRadius: 0;
                            alignment: #stretch;
                            imageSource: 'keto.png';
                            onTap: [ dispatch value: #{ #type -> #filteredSearch. #value -> 'health=keto-friendly' } ];
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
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
