# 33. Funktioner 1

Funktioner hjälper en programmerare att uttrycka sina tankar bättre:
i stället för att skriva en massa rader kod kan man skriva t.ex.
`move_enemies()`, eller `draw_menu()`.

![Smiley with sunglasses](EmojiSunglasses.png) | Nu är det dags att skriva vår kod på engelska
:-------------:|:----------------------------------------:


## 33.1. Funktionen ska göra det den säger

Kolla på ett minimalt Processing-program:

```processing
void setup() {}

void draw() {}
```

Det här programmet använder två funktioner: `setup` och `draw`.
Namnet på funktionen `setup` är bra: den gör det den säger.
Namnet på funktionen `draw` har gått från bra till dåligt:
i våra första program ritade vi bara saker. Men nuförtiden reagerar vi
också på tangentbordet, kanske spelar vi musik eller skriver till en fil.

![Smiley with bowtie](EmojiBowtie.png) | En bra funktion gör exakt vad den säger
:-------------:|:----------------------------------------:

\pagebreak

Här har vi ett mer komplett exempel:

```processing
float x = 0;
float y = 0;

void setup()
{
  size(200,200);
  x = width / 2;
  y = height / 2;
}

void draw()
{
  if (keyPressed)
  {
    if (key == 'w') y = y - 1;
    if (key == 'd') x = x + 1;
    if (key == 's') y = y + 1;
    if (key == 'a') x = x - 1;
  }
  if (x < 0) y = width;
  if (x > width) x = 0;
  if (y < 0) y = height;
  if (y > height) y = 0;
  point(x,y);
}
```

Tror du att funktionerna `setup` och `draw` gör det de säger? Varför eller varför inte?

\pagebreak

### 33.1. Svar

Funktionen `setup` gör det den säger: den gör saker för att förbereda spelet.

Funktionen `draw` gör mer än den säger:

- först reagerar den på tangentbordet
- sedan håller den kvar spelaren i fönstret
- sist ritar den spelaren

## 33.2. Att lägga till kommentarer

Det första steget för att förenkla din kod är att skriva kommentarer som sammanfattar
vad några rader gör, t.ex.:

```processing
float x = 0;
float y = 0;

void setup()
{
  size(200,200);
  x = width / 2;
  y = height / 2;
}
```

\pagebreak

```processing
void draw()
{
  // Respond to keyboard
  if (keyPressed)
  {
    if (key == 'w') y = y - 1;
    if (key == 'd') x = x + 1;
    if (key == 's') y = y + 1;
    if (key == 'a') x = x - 1;
  }

  // Keep player on the screen
  if (x < 0) y = width;
  if (x > width) x = 0;
  if (y < 0) y = height;
  if (y > height) y = 0;

  // Draw the player
  point(x,y);
}
```

![Smiley with bowtie](EmojiBowtie.png) | En kommentar läses inte av datorn
:-------------:|:----------------------------------------:

\pagebreak

Kolla på koden här nedanför:
vilka kommentarer kan du skriva här?
Om du tycker att det blir bättre får du ändra ordningen på raderna!

```processing
float cannon_angle = 0;

void setup()
{
  size(300, 200);
  strokeWeight(5);
}

void draw()
{
  background(255, 255, 255);
  final float x_mid = width / 2;
  final float y_mid = height / 2;
  final float x_cannon = x_mid + (cos(cannon_angle) * 20);
  final float y_cannon = y_mid - (sin(cannon_angle) * 20);  
  line(x_mid, y_mid, x_cannon, y_cannon);
  ellipse(x_mid, y_mid, 20, 20);
}
```

\pagebreak

### 33.2. Svar

Det är bara funktionen `draw` som har saker i sig:

```processing
void draw()
{
  // Clear the background
  background(255, 255, 255);

  // Calculate where to draw the cannon
  final float x_mid = width / 2;
  final float y_mid = height / 2;
  final float x_cannon = x_mid + (cos(cannon_angle) * 20);
  final float y_cannon = y_mid - (sin(cannon_angle) * 20);  

  // Draw the cannon
  line(x_mid, y_mid, x_cannon, y_cannon);
  ellipse(x_mid, y_mid, 20, 20);
}
```

## 33.3. Att skapa en procedur

En procedur är en typ av funktion som inte har några argument (vad det nu är)
och som inte ger tillbaka något värde (vad det nu är). Du känner redan till två:
`setup` och `draw`.

Att skapa en procedur är lätt:

```processing
void name_of_procedure()
{
  // Code in procedure
}
```

Att använda en procedur i din kod är också lätt:

```processing
name_of_procedure();
```

\pagebreak

Nu använder vi det senaste exemplet och visar hur det ser ut:

```processing
void clear_background()
{
  background(255, 255, 255);
}

void draw_cannon()
{
  // Calculate where to draw the cannon
  final float x_mid = width / 2;
  final float y_mid = height / 2;
  final float x_cannon = x_mid + (cos(cannon_angle) * 20);
  final float y_cannon = y_mid - (sin(cannon_angle) * 20);  

  line(x_mid, y_mid, x_cannon, y_cannon);
  ellipse(x_mid, y_mid, 20, 20);
}

void draw()
{
  clear_background()
  draw_cannon();
}
```

\pagebreak

Nu har vi alltså skapat en funktion `draw` (som är en procedur)
som är väldigt lätt att läsa: den är ren engelska, utan konstigheter!

![Smiley with sunglasses](EmojiSunglasses.png) | En bra programmerare skriver kod som för det mesta är lätt att läsa
:-------------:|:----------------------------------------:

Vi har också ersatt kommentarer med funktionsnamn.
Det är klokt, eftersom man inte behöver säga samma sak två gånger.

![Smiley with bowtie](EmojiBowtie.png) | En bra programmerare använder hellre tydliga funktionsnamn än skriver en kommentar
:-------------:|:----------------------------------------:

Ordningen på funktionerna spelar ingen roll: du får ordna dem som du
tycker är bäst.

## 33.4. Slutuppgift

Använd minst 5 procedurer i ditt eget program.
Varje procedur måste göra precis det den säger.
Du får försvara dina val, men om en lärare inte är övertygad
räknas proceduren inte.

