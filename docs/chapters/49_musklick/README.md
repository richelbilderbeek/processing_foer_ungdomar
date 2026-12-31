# 49. Musklick

I den här lektionen ska vi lära oss hur man ser om någon klickar med musen.

\pagebreak

## 49.1. Musklick: uppgift 1

Skriv av den här koden:

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  fill(255, 255, 255);
  if (mousePressed)
  {
    fill(255, 0, 0);
  }
  ellipse(150, 100, 80, 80);
}
```

Vad ser du? När blir cirkeln röd?

\pagebreak

## 49.2. Musklick: lösning 1

Cirkeln blir röd när du trycker på en musknapp.
Den förblir röd så länge du håller knappen nedtryckt.
Det spelar ingen roll var muspekaren är.

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----:|:--------------------------------------------:
`if (mousePressed) { }`|'Kära dator, om en musknapp är nedtryckt, gör det som står inom måsvingarna.'

\pagebreak

## 49.3. Musklick: uppgift 2

I lektionen 'Muspekare i cirkel' lärde vi oss
hur man ser om muspekaren är inuti en cirkel:

```processing
if (dist(mouseX, mouseY, 150, 100) < 40)
```

Ändra koden så att cirkeln bara blir röd
när du klickar inuti cirkeln.

Tips: `&&` läses som 'och'.

\pagebreak

## 49.4. Musklick: lösning 2

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  fill(255, 255, 255);
  if (mousePressed && dist(mouseX, mouseY, 150, 100) < 40)
  {
    fill(255, 0, 0);
  }
  ellipse(150, 100, 80, 80);
}
```

\pagebreak

## 49.5. Musklick: uppgift 3

Nu ska cirkeln hoppa till en ny plats när du klickar på den.

- Skapa två variabler: `cirkel_mitten_x` och `cirkel_mitten_y`.
  De börjar på `150` och `100`.
- När du klickar inuti cirkeln får `cirkel_mitten_x`
  ett slumpmässigt värde upp till `width`
  och `cirkel_mitten_y` ett slumpmässigt värde upp till `height`.
- Lägg till `background(200, 200, 200);` först i `draw`.

\pagebreak

## 49.6. Musklick: lösning 3

```processing
float cirkel_mitten_x = 150;
float cirkel_mitten_y = 100;

void setup()
{
  size(300, 200);
}

void draw()
{
  background(200, 200, 200);
  if (mousePressed && dist(mouseX, mouseY, cirkel_mitten_x, cirkel_mitten_y) < 40)
  {
    cirkel_mitten_x = random(width);
    cirkel_mitten_y = random(height);
  }
  ellipse(cirkel_mitten_x, cirkel_mitten_y, 80, 80);
}
```

\pagebreak

## 49.7. Musklick: uppgift 4

Nu ska vi räkna klick. Skriv av den här koden:

```processing
int antal_klick = 0;

void setup()
{
  size(300, 200);
  textSize(50);
}

void draw()
{
  background(0, 0, 0);
  if (mousePressed)
  {
    antal_klick = antal_klick + 1;
  }
  text(antal_klick, 100, 100);
}
```

Klicka en gång. Vad är det som går fel?

\pagebreak

## 49.8. Musklick: lösning 4

Ett klick räknas flera gånger!

Datorn kör `draw` ungefär 60 gånger per sekund.
Så länge du håller musknappen nedtryckt
blir `antal_klick` ett högre varje gång.

\pagebreak

## 49.9. Musklick: uppgift 5

Det finns också en funktion som heter `mousePressed`.
Datorn kör den en enda gång per klick.

Ta bort `if`-satsen från `draw`
och lägg till den här funktionen längst ner i koden:

```processing
void mousePressed()
{
  antal_klick = antal_klick + 1;
}
```

Klicka en gång. Fungerar det nu?

\pagebreak

## 49.10. Musklick: lösning 5

Ja, nu räknas varje klick en gång.

```processing
int antal_klick = 0;

void setup()
{
  size(300, 200);
  textSize(50);
}

void draw()
{
  background(0, 0, 0);
  text(antal_klick, 100, 100);
}

void mousePressed()
{
  antal_klick = antal_klick + 1;
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----:|:--------------------------------------------:
`void mousePressed() { }`|'Kära dator, gör det som står inom måsvingarna en gång per klick.'

\pagebreak

## 49.11. Musklick: slutuppgift

Gör ett spel:

- Det finns en cirkel på skärmen.
- När du klickar inuti cirkeln får du ett poäng
  och cirkeln hoppar till en slumpmässig plats.
- När du klickar utanför cirkeln händer ingenting.
- Poängen visas på skärmen.
