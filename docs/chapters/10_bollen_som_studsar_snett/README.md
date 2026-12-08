# Bollen som studsar snett

Under den här lektionen ska vi låta en boll studsa diagonalt.

\pagebreak

## Bollen som studsar snett: uppgift 1

```processing
float x = 150;
float hastighet_till_hoger = 1;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, 100, 50, 50);
  x = x + hastighet_till_hoger;
  if (x > 275)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
  if (x < 25)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
}
```

![Bollen som studsar snett: uppgift 1](bollen_som_studsar_snett_1.png)

* Skriv den här koden
* Skapa en ny variabel som heter `y`.
* Rita ut ovalen på koordinaten `(x, y)`.
* Se till att koden fortsätter att göra samma sak

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`float y = 50;` | 'Kära dator, kom ihåg talet `y` med startvärdet `50`.'

\pagebreak

## Bollen som studsar snett: lösning 1

```processing
float x = 150;
float y = 100;
float hastighet_till_hoger = 1;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, y, 50, 50);
  x = x + hastighet_till_hoger;
  if (x > 275)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
  if (x < 25)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
}
```

\pagebreak

## Bollen som studsar snett: uppgift 2

![Bollen som studsar snett: uppgift 2](bollen_som_studsar_snett_2.png)

Skapa en ny variabel som heter `hastighet_nerat`.
Ge den startvärdet `1`. Bollen behöver inte röra sig än.

\pagebreak

## Bollen som studsar snett: lösning 2

```processing
float x = 150;
float y = 100;
float hastighet_till_hoger = 1;
float hastighet_nerat = 1;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, y, 50, 50);
  x = x + hastighet_till_hoger;
  if (x > 275)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
  if (x < 25)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
}
```

\pagebreak

## Bollen som studsar snett: uppgift 3

![Bollen som studsar snett: uppgift 3](bollen_som_studsar_snett_3.png)

Låt nu bollen röra sig nedåt också. Den behöver inte studsa ännu.

\pagebreak

## Bollen som studsar snett: lösning 3

```processing
float x = 150;
float y = 100;
float hastighet_till_hoger = 1;
float hastighet_till_nere = 1;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, y, 50, 50);
  x = x + hastighet_till_hoger;
  y = y + hastighet_nerat;
  if (x > 275)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
  if (x < 25)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
}
```

\pagebreak

## Bollen som studsar snett: uppgift 4

![Bollen som studsar snett: uppgift 4](bollen_som_studsar_snett_4.png)

Låt nu bollen studsa uppåt när den når fönstrets nederkant.

\pagebreak

## Bollen som studsar snett: lösning 4

```processing
float x = 150;
float y = 100;
float hastighet_till_hoger = 1;
float hastighet_nerat = 1;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, y, 50, 50);
  x = x + hastighet_till_hoger;
  y = y + hastighet_nerat;
  if (x > 275)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
  if (x < 25)
  {
    hastighet_till_hoger = -hastighet_till_hoger;
  }
  if (y > 175)
  {
    hastighet_nerat = -hastighet_nerat;
  }
}
```

\pagebreak

## Bollen som studsar snett: slutuppgift

![Bollen som studsar snett: slutuppgift](bollen_som_studsar_snett_slutuppgift.png)

Låt nu bollen studsa nedåt också när den når fönstrets överkant.
