# `ellipse` och `background`

Under den här lektionen ska vi lära oss hur man ritar ovaler, dvs. ellipser.

Här kan du se ett känt spel, Bubble Bobble,
som använder många ovaler:

![Bubble Bobble](BubbleBobble.png)

\pagebreak

## `ellipse` och `background`: uppgift 1

Kör den här koden.

```processing
float x = -50;
float hastighet = 1;

void setup()
{
  size(400, 100);
}

void draw()
{
  stroke(x, x, x);
  fill(x, x, x);
  ellipse(x, height / 2, 50, 50);
  x = x + hastighet;
  if (x > width + 50)
  {
    x = -50;
  }
}
```

\pagebreak

## `ellipse` och `background`: lösning 1

![Lösning 1](ellipse_och_background_1.png)

\pagebreak

## `ellipse` och `background`: uppgift 2

![Uppgift 2](ellipse_och_background_2.png)

Ändra det fjärde talet för ellipsen (50:an),
så att ovalen blir dubbelt så hög.

\pagebreak

## `ellipse` och `background`: lösning 2

```processing
float x = -50;
float hastighet = 1;

void setup()
{
  size(400, 100);
}

void draw()
{
  stroke(x, x, x);
  fill(x, x, x);
  ellipse(x, height / 2, 50, 100);
  x = x + hastighet;
  if (x > width + 50)
  {
    x = -50;
  }
}
```

\pagebreak

## `ellipse` och `background`: uppgift 3

![Uppgift 3](ellipse_och_background_3.png)

Lägg till raden nedan som första rad i funktionen `draw`:

```c++
background(255, 0, 0);
```

\pagebreak

## `ellipse` och `background`: lösning 3

```processing
float x = -50;
float hastighet = 1;

void setup()
{
  size(400, 100);
}

void draw()
{
  background(255, 0, 0);
  stroke(x, x, x);
  fill(x, x, x);
  ellipse(x, height / 2, 50, 100);
  x = x + hastighet;
  if (x > width + 50)
  {
    x = -50;
  }
}
```

\pagebreak

## `ellipse` och `background`: uppgift 4

![Lösning 4](ellipse_och_background_4.png)

Gör nu bakgrunden magentafärgad (rosa).
Gör kanten på cirkeln svart.

\pagebreak

## `ellipse` och `background`: lösning 4

```processing
float x = -50;
float hastighet = 1;

void setup()
{
  size(400, 100);
}

void draw()
{
  background(255, 0, 255);
  stroke(0, 0, 0);
  fill(x, x, x);
  ellipse(x, height / 2, 50, 100);
  x = x + hastighet;
  if (x > width + 50)
  {
    x = -50;
  }
}
```

\pagebreak

## `ellipse` och `background`: uppgift 5

Lägg nu raden med `background` efter `size` (inom `setup`).

\pagebreak

## `ellipse` och `background`: lösning 5

![Lösning 5](ellipse_och_background_5.png)

```processing
float x = -50;
float hastighet = 1;

void setup()
{
  size(400, 100);
  background(255, 0, 255);
}

void draw()
{
  stroke(0, 0, 0);
  fill(x, x, x);
  ellipse(x, height / 2, 50, 100);
  x = x + hastighet;
  if (x > width + 50)
  {
    x = -50;
  }
}
```

\pagebreak

## `ellipse` och `background`: uppgift 6

![Uppgift 6](ellipse_och_background_6.png)

Gör så att ovalens linjefärg blir slumpmässig: alltså att värdena för rött, grönt och
blått ändras slumpmässigt.

\pagebreak

## `ellipse` och `background`: lösning 6

```processing
float x = -50;
float hastighet = 1;

void setup()
{
  size(400, 100);
  background(255, 0, 255);
}

void draw()
{
  stroke(random(256), random(256), random(256));
  fill(x, x, x);
  ellipse(x, height / 2, 50, 100);
  x = x + hastighet;
  if (x > width + 50)
  {
    x = -50;
  }
}
```

\pagebreak

## `ellipse` och `background`: slutuppgift

![Slutuppgift `ellipse` och `background`](ellipse_och_background_slutuppgift.png)

Gör nu ovalen helt rund, med samma höjd som fönstret, magentafärgad och med en röd kant.
Bakgrunden ska vara orange (orange är helt rött, halvt grönt och inget blått).
Och det får inte finnas några spår kvar av gamla ovaler, bara den nya ska synas.
