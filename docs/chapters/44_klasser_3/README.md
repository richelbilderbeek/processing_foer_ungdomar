# 44. Klasser 3

Klasser är inte bara ett sätt att bunta ihop data,
eller ett sätt att uttrycka hur dina data beter sig:
man kan också ge rätt ansvar till rätt kod.
Under den här lektionen skapar vi en sådan klass.

## 44.1. Att använda en klass `Game`

Här har vi kod som använder en klass `Game`:

```processing bullet_hell.pde
Game g;

void setup()
{
  size(320, 200);
  g = new Game();
}

void draw()
{
  g.tick();
}
```

Medlemsfunktionen `tick` är ett vanligt namn och betyder 'gör
allt som behövs för att gå till nästa bild'.

Tror du att den här koden är bra?

### 44.1. Svar

Ja, vi kan absolut säga att koden är bra! Koden är bra eftersom
det är tydligt vad som händer, *även* om vi inte vet exakt hur.

En sak vi kan diskutera är namnet `tick`. Om dina lagkamrater
inte förstår den termen kan man absolut använda `process_frame`,
`do_one_frame`, `go_to_next_frame` osv.

Det enda Processing-kommandot, `size`, finns där eftersom Processing
kräver att det finns där.

Det är en bra idé att börja din kod så här: det ser till att din
**arkitektur** är bra. Om du börjar med helheten och tar detaljerna
sist blir din kod lättare att förstå och att felsöka.

## 44.2. Början på klassen `Game`

Här har vi den första koden för `Game`:

```processing game.pde
class Game
{
  ArrayList<Bullet> bullets;
  Game()
  {
    bullets = new ArrayList();
    for (int i = 0; i != 10; ++i) 
    {
      bullets.add(create_random_bullet());
    }
  }
  void tick()
  {
    move_bullets();
    remove_bullets_that_went_off_screen();
    draw_bullets();
  }
  void move_bullets() {} // TODO
  void remove_bullets_that_went_off_screen() {} // TODO
  void draw_bullets() {} // TODO
};
```

Raderna med `TODO` ('att göra') är så kallade 'stubs' (engelska, det finns ingen
vedertagen svensk översättning), vilket betyder att arbetet med den här koden
bara har påbörjats och inte är klart än. Stubs är bra för att få koden att köra,
även om den inte är färdig än.

Tror du att den här koden är bra?

### 44.2. Svar

Ja, vi kan absolut säga att koden är bra! Koden är bra eftersom
det är tydligt vad som händer, *även* om vi inte vet exakt hur.

## 44.3. Att skapa `create_random_bullet`

Funktionen `create_random_bullet` ska se ut så här:

```processing
Bullet create_random_bullet()
{
  Bullet b = new Bullet();
  // Make the bullet have a random position and speed here
  return b
}
```

Skapa en klass `Bullet`. Du får själv bestämma dess medlemsvariabler.
Skapa en kula med en slumpmässig position och hastighet
i `create_random_bullet`.

### 44.3. Svar

Här är en möjlighet:

```processing bullet.pde
class Bullet
{
  float x;
  float y;
  float dx;
  float dy;
};


Bullet create_random_bullet()
{
  Bullet b = new Bullet();
  b.x = random(width);
  b.y = random(height);
  b.dx = random(-10.0, 10.0);
  b.dy = random(-10.0, 10.0);
  return b;
}
```

- koden ligger i en flik som heter `bullet`, dvs. i en fil som heter `bullet.pde`
- en kula har en x-koordinat som heter `x`, en y-koordinat som heter `y`,
  en hastighet åt höger som heter `dx` (för delta/förändring i x-koordinaten)
  och en hastighet nedåt som heter `dy` (för delta/förändring i y-koordinaten)
- klassen `Bullet` har ingen konstruktor
- `create_random_bullet` ligger också i filen `bullet.pde`. Det är en naturlig
  plats för den koden, men du får lägga den någon annanstans också:
  programmet funkar ändå!

## 44.4. Den svåraste medlemsfunktionen

Den svåraste medlemsfunktionen i `Game` är
absolut `remove_bullets_that_went_off_screen`:

```processing
class Game
{
  //...
  void remove_bullets_that_went_off_screen()
  {
    //...
  }
};
```

Den här medlemsfunktionen tar bort `Bullet`-objekt ur `ArrayList`en
om de är utanför fönstret. Hur gör man det?

Kolla i Processings dokumentation för `ArrayList` och hitta den
medlemsfunktion i `ArrayList` som tar bort ett element.

### 44.4. Svar

På [`https://processing.org/reference/ArrayList.html`](https://processing.org/reference/ArrayList.html)
kan du läsa att medlemsfunktionen heter `remove` och tar ett indataargument:
vilken plats i `ArrayList`en.

## 44.5. Är en kula i fönstret?

Innan vi tar bort kulor som inte är i fönstret
behöver vi en funktion som kan säga om en kula är i fönstret.

Skriv en funktion som heter `is_on_screen`
och som avgör om en kula är i fönstret.

### 44.5. Svar

Här är ett av de möjliga sätten:

```processing
boolean is_on_screen(final Bullet b)
{
  return b.x >= 0 && b.x < width && b.y > 0 && b.y < height;
}
```

- `boolean` är en datatyp som är `true` eller `false`, dvs. något som
  är sant eller falskt. Om du har använt en `int` är det gott nog
- Att spara den här koden i `bullet.pde` är smidigast, men du kan
  ha koden var som helst.

## 44.6. Att ta bort kulor

Här är ett **felaktigt** sätt att ta bort kulorna:

```processing
class Game
{
  //...
  void remove_bullets_that_went_off_screen()
  {
    for (int i = 0; i != bullets.size(); ++i) // NO!!!
    {
      if (!is_on_screen(bullets.get(i)) bullets.erase(i); // NO!!!
    } 
  }
};
```

För att se felet, använd ändå den här koden och få programmet att
köra. Ändra `create_random_bullet` så att den också skapar kulor som
**inte** är i fönstret.

Vilket felmeddelande får du?
Om du inte får något, skapa fler kulor som inte är i fönstret.

### 44.6. Svar

Du kan vara hur galen som helst när du ändrar `create_random_bullet`.
Här är en möjlighet:

```processing
Bullet create_random_bullet()
{
  Bullet b = new Bullet();
  b.x = random(-width, width);
  b.y = random(-height, height);
  b.dx = random(-10.0, 10.0);
  b.dy = random(-10.0, 10.0);
  return b;
}
```

Om du gör så här får du ett felmeddelande som liknar det här:

```processing
IndexOutOfBoundsException: Index 2 out of bounds for length 1
```

## 44.7. `IndexOutOfBoundsException`

Felmeddelandet du just fick betyder att du har läst ett element i
`ArrayList`en som inte finns.

Hur tror du att det är möjligt? Tips: vad händer när den sista kulan
tas bort?

### 44.7. Svar

Det är möjligt eftersom `ArrayList`en blir mindre när du tar bort
en kula.

Här har vi koden igen:

```processing
for (int i = 0; i != bullets.size(); ++i) // NO!!!
{
  if (!is_on_screen(bullets.get(i)) bullets.erase(i); // NO!!!
} 
```

Nu går vi igenom det här, med antagandet att vi bara har en kula:

- Första gången i `for`-loopen är `i` lika med `0`,
  och `bullets.size()` lika med `1`. Eftersom de är olika går vi
  in i `for`-loopen.
- Inne i `for`-loopen tar vi bort den första och enda kulan.
- Nu är vi tillbaka i `for`-loopen igen. `i` ökas med ett,
  så `i` är nu `1`. `bullets.size()` är nu `0`.
  Eftersom de är olika går vi in i `for`-loopen.
- Oj då, då gör vi `bullets.get(i)` med `i` lika med `1` för en tom
  `ArrayList`. Det är fel!

## 44.8. Slutuppgift

Det finns flera lösningar på det här problemet:

- Att använda `i < bullets.size()` i stället
- Att minska `i` med `1` efter att en kula har tagits bort
- Att räkna `i` **nedåt**, från `bullets.size() - 1` till (och med) `0`

Få koden att funka. Visa någonstans hur många kulor det finns kvar
medan programmet kör.
