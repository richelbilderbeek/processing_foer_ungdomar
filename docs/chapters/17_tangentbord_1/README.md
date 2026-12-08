# Tangentbord 1: Qix

Under den här lektionen ska vi flytta en prick med tangentbordet.

![Qix](Qix.png)

\pagebreak

## Tangentbord 1: intro

![Tangentbord 1: intro](tangentbord_1_intro.png)

Det här är vår startkod. Skriv av den här koden:

```c++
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
  point(x,y);
}
```

Starta programmet och tryck på ADSW för att flytta.

![Solglasögon](EmojiSunglasses.png) | Kontrollerna är inte perfekta! Att göra dem perfekta är lite svårare
:-----------------:|:-----------------------------:

\pagebreak

## Tangentbord 1: Uppgift 1

När spelaren åker hela vägen till höger
se till att den hoppar till vänster sida av fönstret.

![Tangentbord 1: Uppgift 1](tangentbord_1_1.png)

\pagebreak

## Tangentbord 1: Lösning 1

Du behöver en `if`-sats:

```c++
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
  if (x > width) x = 0;
  point(x,y);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`if (x > width) x = 0`|'Kära dator, om `x` är större än `width`, sätt `x` till noll.'

\pagebreak

## Tangentbord 1: Uppgift 2

Se till att spelaren, när den åker ut längst upp på skärmen, *också*
hoppar till fönstrets nedre kant.

![Tangentbord 1: Uppgift 2](tangentbord_1_2.png)

\pagebreak

## Tangentbord 1: Lösning 2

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
  if (x > width) x = 0;
  if (y < 0) y = height;
  point(x,y);
}
```

\pagebreak

## Tangentbord 1: slutuppgift

Se till att spelaren alltid finns kvar i bilden.

![Tangentbord 1: Slutuppgift](tangentbord_1_slutuppgift.png)
