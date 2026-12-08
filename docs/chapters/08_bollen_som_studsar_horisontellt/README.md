# Bollen som studsar horisontellt

![Bollen som studsar horisontellt: lösning 2](bollen_som_studsar_horisontellt_2.png)

I den här lektionen ska vi studsa en boll horisontellt från sida till sida.

\pagebreak

## Bollen som studsar horisontellt: Uppgift 1

```processing
float x = 300;
float hastighet = 2;

void setup()
{
  size(600, 100);
}

void draw()
{
  ellipse(x,50,100,100);
  x = x + hastighet;
  if (x > 650)
  {
    x = -50;
  }
}
```

Skriv in den här koden. Sätt värdet på `hastighet` till `1`. Vad ser du?

\pagebreak

## Bollen som studsar horisontellt: Lösning 1

Du ser att bollen rör sig långsamt åt höger. När bollen
åker ut ur fönstret till höger dyker den upp igen på fönstrets vänstra sida.

```processing
float x = 300;
float hastighet = 1;

void setup()
{
  size(600, 100);
}

void draw()
{
  ellipse(x,50,100,100);
  x = x + hastighet;
  if (x > 650)
  {
    x = -50;
  }
}
```

![Bollen som studsar horisontellt: lösning 1](bollen_som_studsar_horisontellt_1.png)

\pagebreak

## Bollen som studsar horisontellt: Uppgift 2

Sätt värdet på `hastighet` till `0`. Vad ser du?

\pagebreak

## Bollen som studsar horisontellt: Lösning 2

Bollen är nu stilla.

```processing
float x = 300;
float hastighet = 0;

void setup()
{
  size(600, 100);
}

void draw()
{
  ellipse(x,50,100,100);
  x = x + hastighet;
  if (x > 650)
  {
    x = -50;
  }
}
```

![Bollen som studsar horisontellt: lösning 2](bollen_som_studsar_horisontellt_2.png)

\pagebreak

## Bollen som studsar horisontellt: Uppgift 3

Sätt värdet på `hastighet` till `-1`. Vad ser du?

![Sunglasses](EmojiSunglasses.png) | Talet `-1` uttalas 'minus ett'. Det är ett mindre än noll.
:-----------------:|:-----------------------------:

\pagebreak

## Bollen som studsar horisontellt: Lösning 3

Bollen rör sig nu åt vänster och syns inte längre.

```processing
float x = 300;
float hastighet = -1;

void setup()
{
  size(600, 100);
}

void draw()
{
  ellipse(x,50,100,100);
  x = x + hastighet;
  if (x > 650)
  {
    x = -50;
  }
}
```

![Bollen som studsar horisontellt: lösning 3](bollen_som_studsar_horisontellt_3.png)

\pagebreak

## Bollen som studsar horisontellt: Uppgift 4

![Bollen som studsar horisontellt: uppgift 4](bollen_som_studsar_horisontellt_4.png)

Se till att bollen, när den åker ut ur fönstret till vänster, kommer tillbaka på höger sida.
Gör det genom att skriva en till `if`-sats.

\pagebreak

## Bollen som studsar horisontellt: Lösning 4

```processing
float x = 300;
float hastighet = -1;

void setup()
{
  size(600, 100);
}

void draw()
{
  ellipse(x,50,100,100);
  x = x + hastighet;
  if (x > 650)
  {
    x = -50;
  }
  if (x < -50)
  {
    x = 650;
  }
}
```

\pagebreak

## Bollen som studsar horisontellt: Uppgift 5

Tänk efter: vad måste göras med `hastighet` för att få bollen att studsa (mellan vänster och höger)?

Om du vågar, prova det utan att läsa vidare!

\pagebreak

## Bollen som studsar horisontellt: Lösning 5

När den träffar vänster sida ska bollen åka åt höger. När den träffar höger sida måste bollen åka åt vänster.

![Smiley](EmojiSmiley.png) | Om bollen ... | då måste den ...
:---:|:------:|:------:
![Boll till vänster](bollen_som_studsar_horisontellt_vaenster_smaa.png) | kommer till vänster | åka åt höger
![Boll på höger sida](bollen_som_studsar_horisontellt_hoeger_smaa.png) | kommer till höger | åka åt vänster

![Dator](EmojiComputer.png) | `if(...)` | `{}`
:---:|:------:|:------:
![Boll till vänster](bollen_som_studsar_horisontellt_vaenster_smaa.png)| `x < 50`  |`hastighet =  1;`
![Boll på höger sida](bollen_som_studsar_horisontellt_hoeger_smaa.png) | `x > 550` |`hastighet = -1;`

\pagebreak

## Bollen som studsar horisontellt: Uppgift 6

![Uppgift 6](bollen_som_studsar_horisontellt_6.png)

Låt nu bollen studsa mellan vänster och höger.

\pagebreak

## Bollen som studsar horisontellt: Lösning 6

```processing
float x = 300;
float hastighet = 1;

void setup()
{
  size(600, 100);
}

void draw()
{
  ellipse(x,50,100,100);
  x = x + hastighet;
  if (x > 550)
  {
    hastighet = -1;
  }
  if (x < 50)
  {
    hastighet = 1;
  }
}
```

\pagebreak

## Bollen som studsar horisontellt: Uppgift 7

![Uppgift 7](bollen_som_studsar_horisontellt_7.png)

Låt nu bollen åka med en hastighet på 2 pixlar åt gången.

\pagebreak

## Bollen som studsar horisontellt: Lösning 7

```processing
float x = 300;
float hastighet = 2;

void setup()
{
  size(600, 100);
}

void draw()
{
  ellipse(x, 50, 100, 100);
  x = x + hastighet;
  if (x > 550)
  {
    hastighet = -2;
  }
  if (x < 50)
  {
    hastighet = 2;
  }
}
```

\pagebreak

## Bollen som studsar horisontellt: Uppgift 8

Ändra koden:

från              | till
------------------|----------------------------
`hastighet = 2;`  | `hastighet = -hastighet;`
`hastighet = -2;` | `hastighet = -hastighet;`

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`hastighet = -hastighet;` | 'Kära dator, byt minus- eller plustecknet på hastighet'

![Sunglasses](EmojiSunglasses.png) | Talet '-1' har ett minustecken
:-----------------:|:-----------------------------:

\pagebreak

## Bollen som studsar horisontellt: Lösning 8

![Uppgift 8](bollen_som_studsar_horisontellt_8.png)

```processing
float x = 300;
float hastighet = 2;

void setup()
{
  size(600, 100);
}

void draw()
{
  ellipse(x, 50, 100, 100);
  x = x + hastighet;
  if (x > 550)
  {
    hastighet = -hastighet;
  }
  if (x < 50)
  {
    hastighet = -hastighet;
  }
}
```

\pagebreak

## Bollen som studsar horisontellt: Slutuppgift

![Bollen som studsar horisontellt: slutuppgift](bollen_som_studsar_horisontellt_slutuppgift.png)

Låt nu bollen studsa upp och ner.

