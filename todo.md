- [ ] add_object() functie
  - [ ] krijgt FurnitureObject scene die ergens in n folder staat
  - [ ] voegt FurnitureObject toe, en laat de cursor deze gelijk selecteren
    - [ ] handlet de edge case van wanneer er al iets geselecteerd is

Scores:
- [ ] meubel: calculate_scores()
  - [ ] score voor een meubel staat opgeslagen in het meubel
  - [ ] toelichtingen van scores voor een meubel staan opgeslagen in het meubel
  - [ ] calculate_score() moet deze opgeslagen score en toelichtingen aanpassens
- [ ] kamer: get_scores() functie
  - [ ] gaat door alle meubels in de kamer heen, en neemt de scores mee
  - [ ] moet gecalled worden elke keer als iets verplaatst wordt (dus elke keer als cursor.stop_moving() gecalld wordt)

UI:
- [ ] sidebar:
  - [ ] geselecteerd meubel: info panelen voor scoring
  - [ ] niks geselecteerd: scores per meubel, evt met symbolen ofz
