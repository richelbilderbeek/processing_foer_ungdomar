# Tangentbord 3: Terminator II

Under den här lektionen ska vi styra en prick med tangentbordet.

![Terminator 2 (arkadspel)](Terminator2.jpg)

\pagebreak

## Tangentbord 3: intro

![Intro](tangentbord_3_intro.png)

Det här är vår startkod. Skriv av den här koden:

```c++
float x = 0;
float y = 0;

float dx = 0; // Hastighet till hoger
float dy = 0; // Hastighet till nedat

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
    if (key == 'w') dy = dy - 0.01;
    if (key == 'd') dx = dx + 0.01;
    if (key == 's') dy = dy + 0.01;
    if (key == 'a') dx = dx - 0.01;
  }
  x = x + dx;
  y = y + dy;
  point(x,y);
}
```

Starta programmet och tryck på ADSW för att ändra riktning.

![Solglasögon](EmojiSunglasses.png) | På engelska använder man punkt i stället för komma i decimaltal
:-----------------:|:-----------------------------:

\pagebreak

## Tangentbord 3: Uppgift 1

När spelaren åker ut till höger, se till att den kommer tillbaka till vänster.

![Uppgift 1](tangentbord_3_1.png)

\pagebreak

## Tangentbord 3: Lösning 1

Du behöver en `if`-sats:

```c++
float x = 0;
float y = 0;

float dx = 0; // Hastighet till hoger
float dy = 0; // Hastighet till nedat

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
    if (key == 'w') dy = dy - 0.01;
    if (key == 'd') dx = dx + 0.01;
    if (key == 's') dy = dy + 0.01;
    if (key == 'a') dx = dx - 0.01;
  }
  x = x + dx;
  y = y + dy;
  if (x > width) x = 0;
  point(x,y);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`if (x > width) x = 0`|'Kära dator, om `x` är större än `width`, sätt `x` till `0`.'

\pagebreak

## Tangentbord 3: Uppgift 2

Se till att spelaren, när den åker ut längst upp på skärmen, *också*
dyker upp längst ner.

![Uppgift 2](tangentbord_3_2.png)

\pagebreak

## Tangentbord 3: Lösning 2

```c++
float x = 0;
float y = 0;

float dx = 0; // Hastighet till hoger
float dy = 0; // Hastighet till nedat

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
    if (key == 'w') dy = dy - 0.01;
    if (key == 'd') dx = dx + 0.01;
    if (key == 's') dy = dy + 0.01;
    if (key == 'a') dx = dx - 0.01;
  }
  x = x + dx;
  y = y + dy;
  if (x > width) x = 0;
  if (y < 0) y = height;
  point(x,y);
}
```

\pagebreak

## Tangentbord 3: Slutuppgift

Se till att spelaren alltid finns kvar i bilden.

![Slutuppgift](tangentbord_3_slutuppgift.png)
