# 15. Arrayer 1

Med arrayer kan du få datorn att komma ihåg många värden:
koordinaterna för kulor, meteoriter och fiender.

![Galaga är ett känt spel med många fiender och kulor](Galaga.png)

\pagebreak

## Arrayer 1: Uppgift 1

Kör den här koden. Vad gör den?

```processing
float x = 0;

void setup()
{
  size(600, 50);
}

void draw()
{
  ellipse(x,25,50,50);
  x = x + 1;
  if (x > 625)
  {
    x = -25;
  }
}
```

\pagebreak

## Arrayer 1: lösning 1

En boll som åker åt höger i all evighet!

![Arrayer 1: lösning 1](Arrays1_1.png)

\pagebreak

## Arrayer 1: Uppgift 2

Se till att lägga till en andra boll.

![Två bollar åker åt höger i all evighet](Arrays1_tva_bollar.png)

![Solglasögon](EmojiSunglasses.png) | Tips: ändra namnet `x` till `x1`.
:-----------------:|:-----------------------------:

![Bowtie](EmojiBowtie.png) | Skapa sedan en ny variabel som heter `x2`.
:-----------------:|:-----------------------------:

\pagebreak

## Arrayer 1: lösning 2

```processing
float x1 = 0;
float x2 = 100;

void setup()
{
  size(600, 50);
}

void draw()
{
  ellipse(x1,25,50,50);
  ellipse(x2,25,50,50);
  x1 = x1 + 1;
  x2 = x2 + 1;
  if (x1 > 625)
  {
    x1 = -25;
  }
  if (x2 > 625)
  {
    x2 = -25;
  }
}
```

![Solglasögon](EmojiSunglasses.png) | Det var sju rader extra arbete
:-----------------:|:-----------------------------:

\pagebreak

## Arrayer 1: Uppgift 3

Lägg till en tredje boll.

![Arrayer 1: uppgift 3](Arrays1_tre_bollar.png)

\pagebreak

## Arrayer 1: lösning 3

```processing
float x1 = 0;
float x2 = 100;
float x3 = 200;

void setup()
{
  size(600, 50);
}

void draw()
{
  ellipse(x1,25,50,50);
  ellipse(x2,25,50,50);
  ellipse(x3,25,50,50);
  x1 = x1 + 1;
  x2 = x2 + 1;
  x3 = x3 + 1;
  if (x1 > 625)
  {
    x1 = -25;
  }
  if (x2 > 625)
  {
    x2 = -25;
  }
  if (x3 > 625)
  {
    x3 = -25;
  }
}
```

![Solglasögon](EmojiSunglasses.png) | Det var ytterligare sju rader extra arbete
:-----------------:|:-----------------------------:

![Bowtie](EmojiBowtie.png) | Det här kan göras smartare, med arrayer!
:-----------------:|:-----------------------------:

\pagebreak

## Arrayer 1: vad är en array?

En array är som ett skåp med lådor.


Varje låda har ett nummer utanpå, och varje låda kan innehålla ett tal.

![Skåp med lådor](array_hemliga_nummer.jpg)

![Solglasögon](EmojiSunglasses.png) | Den första platsen (lådan) i en array har alltid numret `0`
:-----------------:|:-----------------------------:

Här ser du lådornas nummer och talen som finns i dem:
Låda nummer `0` innehåller talet `42`.

![Skåp med numrerade lådor](array_hemliga_nummer_0.jpg)

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`Arrayen börjar med index 0`|'Den första platsen i arrayen har numret 0'

\pagebreak

## Arrayer 1: arbeta med en array

Anta att vi vill skapa en array av decimaltal (`float`) som heter `hemliga_nummer`.
Då måste vi skriva följande ovanför `setup`:

```processing
float[] hemliga_nummer;
```

Med den här raden skapar du en array som heter `hemliga_nummer`. Hakparenteserna efter `float` betyder att det är en array.

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`float[] hemliga_nummer`|'Kära dator, kom ihåg många decimaltal i en array som heter `hemliga_nummer`'


Det är ännu inte bestämt *hur många* decimaltal det är.
Ofta används funktionen `setup` för att bestämma hur många tal som ska kommas ihåg:

```processing
hemliga_nummer = new float[1];
```

Det här betyder att arrayen `hemliga_nummer` innehåller 1 plats.


![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`hemliga_nummer = new float[1]`|'Kära dator, låt `hemliga_nummer` innehålla 1 låda'


\pagebreak

För att lägga något i en låda kan du använda följande kod:

```processing
hemliga_nummer[0] = 42;
```

Det här sparar talet 42 på den första platsen i arrayen, dvs. platsen med numret 0.

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`hemliga_nummer[0] = 42`|'Kära dator, spara talet `42` på den första platsen i arrayen `hemliga_nummer`'

Du kan också läsa av värdet i lådorna:

```processing
float x = hemliga_nummer[0];
```

Med det här läser du av den första platsen (lådan med index noll) och sparar värdet i variabeln `x`.

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`float x = hemliga_nummer[0]`|'Kära dator, se vad som finns i lådan med index noll och kom ihåg det som `x`'

Tillsammans blir det det här programmet:

```processing
float[] hemliga_nummer;

void setup()
{
  size(400, 400);
  hemliga_nummer = new float[1];
  hemliga_nummer[0] = 42;
}

void draw() 
{
  float x = hemliga_nummer[0];
  ellipse(x, 200, 300, 400);
}
```

Den här koden ser inte särskilt snygg ut med alla hakparenteser. Den är tänkt att visa dig hur du skapar, fyller och läser av arrayer.

\pagebreak

## Arrayer 1: Uppgift 4

Kör koden nedan.

```processing
float[] xs;

void setup()
{
  size(600, 50);
  xs = new float[3];
  xs[0] = 0;
  xs[1] = 100;
  xs[2] = 200;
}

void draw()
{
  ellipse(xs[0],25,50,50);
  ellipse(xs[1],25,50,50);
  ellipse(xs[2],25,50,50);
  xs[0] = xs[0] + 1;
  xs[1] = xs[1] + 1;
  xs[2] = xs[2] + 1;
  if (xs[0] > 625)
  {
    xs[0] = -25;
  }
  if (xs[1] > 625)
  {
    xs[1] = -25;
  }
  if (xs[2] > 625)
  {
    xs[2] = -25;
  }
}
```

\pagebreak

## Arrayer 1: lösning 4

Hej, samma som förut!

![Arrayer 1: lösning 4](Arrays1_tre_bollar.png)

\pagebreak

## Arrayer 1: Uppgift 5

Kör den här koden:

```processing
float[] xs;

void setup()
{
  size(600, 50);
  xs = new float[3];
  for (int i=0; i<3; ++i)
  {
    xs[i] = i * 100;
  }
}

void draw()
{
  for (int i=0; i<3; ++i)
  {
    ellipse(xs[i],25,50,50);
    xs[i] = xs[i] + 1;
    if (xs[i] > 625)
    {
      xs[i] = -25;
    }
  }
}
```

![Solglasögon](EmojiSunglasses.png) | Bra programmerare använder hellre `for`-loopar än att kopiera och klistra in många gånger i onödan
:-----------------:|:-----------------------------:

\pagebreak

## Arrayer 1: lösning 5

Hej, samma som förut!

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`for (int i=0; i<3; ++i) {}`|'Kära dator, gör det som står inom måsvingarna med värden på `i` från `0` till mindre än `3`, i steg om `1`'

![Dator](EmojiComputer.png) | Jag är en dum dator
:-----------------:|:-----------------------------:
.|`xs[0] = 0;`
.|`xs[1] = 100;`
.|`xs[2] = 200;`

![Dator](EmojiComputer.png) | Jag är en smart dator
:-----------------|:-------------------------------------
.|`for (int i=0; i<3; ++i)`.
.|`{`
.| `xs[i] = i * 100;`
.|`}`

\pagebreak

## Arrayer 1: Uppgift 6

![Arrayer 1: uppgift 6](Arrays1_fyra_bollar.png)

Lägg nu till en fjärde boll.

![Bowtie](EmojiBowtie.png) | Tips: ändra en `3` till en `4`.
:-----------------:|:-----------------------------:

\pagebreak

## Arrayer 1: lösning 6


```processing
float[] xs;

void setup()
{
  size(600, 50);
  xs = new float[4];
  for (int i=0; i<4; ++i)
  {
    xs[i] = i * 100;
  }
}

void draw()
{
  for (int i=0; i<4; ++i)
  {
    ellipse(xs[i], 25, 50, 50);
    xs[i] = xs[i] + 1;
    if (xs[i] > 625)
    {
      xs[i] = -25;
    }
  }
}
```

\pagebreak

## Arrayer 1: Uppgift 7

Kör nu programmet i helskärm. När bollarna lämnar skärmen i högerkanten ska de dyka upp igen i vänsterkanten. Använd `width` för det.

![Arrayer 1: uppgift 7](Arrays1_7.png)

\pagebreak

## Arrayer 1: lösning 7

```processing
float[] xs;

void setup()
{
  fullScreen();
  xs = new float[4];
  for (int i=0; i<4; ++i)
  {
    xs[i] = i * 100;
  }
}

void draw()
{
  for (int i=0; i<4; ++i)
  {
    ellipse(xs[i], 25, 50, 50);
    xs[i] = xs[i] + 1;
    if (xs[i] > width + 25)
    {
      xs[i] = -25;
    }
  }
}
```

\pagebreak

## Arrayer 1: slutuppgift

![Arrayer 1: slutuppgift](Arrays1_slutuppgift.png)

Skriv nu koden så att:

* Det finns sex bollar
* Bollarna åker åt vänster i all evighet

