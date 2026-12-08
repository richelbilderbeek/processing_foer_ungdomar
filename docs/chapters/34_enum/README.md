# 34. `enum` och spelstatus

Du har redan använt **datatypen** `float`.
En datatyp är en sorts data, till exempel ett decimaltal.
Men ibland vill man säga något annat, till exempel
vilket tillstånd ett spel är i. Med en **enum** kan du göra det.

## 34.1. Uppgift

Här har vi kod som visar vårt problem:

```processing
float game_state = 0;

void setup()
{
  size(320, 200);
  textSize(32);
}

void draw_menu()
{
  text("Menu", 0, 32);
}

void draw_game()
{
  text("Game", 0, 32);
}

void draw()
{
  if (game_state == 0) draw_menu();
  if (game_state == 1) draw_game();
}
```

\pagebreak

Problemet är att det är onaturligt att använda en nolla eller en etta
för ett speltillstånd. I stället ska vi använda en
uppräkning (på engelska: 'enumeration') med nyckelordet `enum`.

Så här ser en uppräkning ut:

```processing
enum GameState {
  MENU, GAME;
}
```

Namnet på en uppräkning börjar med stor bokstav och skrivs i kamelnotation
(på engelska: 'camel case'),
dvs. med stor bokstav i början av varje nytt ord.
Namnen på uppräkningens element skrivs med versaler
(på engelska: 'screaming case'),
dvs. alla bokstäver är stora.

Med den här uppräkningen i din kod kan du översätta
den här otydliga koden:

```processing
float game_state = 0;
```

till den här tydligare koden:

```processing
GameState game_state = GameState.MENU;
```

Även på andra ställen kan du ändra `0` till `GameState.MENU`
och `1` till `GameState.GAME`.

Få koden att funka med en uppräkning.

\pagebreak

### 34.1. Svar

```processing
enum GameState {
  MENU, GAME;
}

GameState game_state = GameState.MENU;

void setup()
{
  size(320, 200);
  textSize(32);
}

void draw_menu()
{
  text("Menu", 0, 32);
}

void draw_game()
{
  text("Game", 0, 32);
}

void draw()
{
  if (game_state == GameState.MENU) draw_menu();
  if (game_state == GameState.GAME) draw_game();
}
```

\pagebreak

## 34.2. Slutuppgift

Lägg till ett värde i uppräkningen: `GAME_WON` (man kan inte dö i ditt spel ännu).
Använd en ny funktion som heter `draw_game_won` för att visa det.

Om du trycker på en tangent i menyn blir spelets tillstånd `GAME`.
Om du trycker på en tangent i spelet blir tillståndet `GAME_WON`.
När spelaren har vunnit och trycker på en tangent
blir tillståndet `MENU` igen.
