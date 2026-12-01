- [x] add_object() functie
  - [x] krijgt FurnitureObject scene die ergens in n folder staat
  - [x] voegt FurnitureObject toe, en laat de cursor deze gelijk selecteren
    - [x] handlet de edge case van wanneer er al iets geselecteerd is

Scores:
- [x] meubel: calculate_scores()
  - [x] score voor een meubel staat opgeslagen in het meubel
  - [x] toelichtingen van scores voor een meubel staan opgeslagen in het meubel
  - [x] calculate_score() moet deze opgeslagen score en toelichtingen aanpassens
- [x] kamer: get_scores() functie
  - [x] gaat door alle meubels in de kamer heen, en neemt de scores mee
  - [x] moet gecalled worden elke keer als iets verplaatst wordt (dus elke keer als cursor.stop_moving() gecalld wordt)

UI:
- [ ] sidebar:
  - [ ] geselecteerd meubel: info panelen voor scoring
  - [ ] niks geselecteerd: scores per meubel, evt met symbolen ofz
