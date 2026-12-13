# Migration gap — NavigationStackView

- **Category:** `Other`
- **Source:** `Xaml/Page3Xaml.xaml:28`
- **Status:** Resolved
- **Message:** Same stack card as Page 1. See `NavigationStackView.md`.

## Implemented Smalltalk

`Page1XamlApp>>stackCard:` is the one navigation-stack card for every page, including Page 3. Insert and remove change `#stack` and the card redraws.
