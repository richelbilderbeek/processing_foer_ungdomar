# Arrayer 2

Ännu fler arrayer!

![Robotron](Robotron.png)

\pagebreak

## Arrayer 2: Uppgift 1

Kör den här koden:

```processing
float x1 = 160;
float y1 = 100;

void setup() 
{
  size(320, 200);
}

void draw()
{
  x1 += random(-1,1);
  y1 += random(-1,1);
  ellipse(x1, y1, 10, 10);
}
```

\pagebreak

## Arrayer 2: lösning 1

![Arrayer 2: lösning 1](Arrays2_en_rokpartikel.png)

Hah, en rökpartikel.

\pagebreak

## Arrayer 2: Uppgift 2

![Arrayer 2: uppgift 2](Arrays2_tva_rokpartikel.png)

Gör en andra rökpartikel.

\pagebreak

## Arrayer 2: lösning 2

```processing
float x1 = 160;
float y1 = 100;
float x2 = 160;
float y2 = 100;

void setup() 
{
  size(320, 200);
}

void draw()
{
  x1 += random(-1,1);
  y1 += random(-1,1);
  ellipse(x1, y1, 10, 10);
  x2 += random(-1,1);
  y2 += random(-1,1);
  ellipse(x2, y2, 10, 10);
}
```

\pagebreak

## Arrayer 2: Uppgift 3

Använd nu en array, utan `for`-loop.

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`float[] xs`|'Kära dator, kom ihåg många decimaltal i en array som heter `xs`'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`xs = new float[2]`|'Kära dator, gör så att `xs` innehåller två lådor'

![Bowtie](EmojiBowtie.png) | Tips: använd `xs[0]` istället för `x1` och `xs[1]` istället för `x2`
:-----------------:|:-----------------------------:

\pagebreak

## Arrayer 2: lösning 3

```processing
float[] xs;
float[] ys;

void setup() 
{
  size(320, 200);
  xs = new float[2];
  ys = new float[2];
  xs[0] = 160;
  xs[1] = 160;
  ys[0] = 100;
  ys[1] = 100;
}

void draw()
{
  xs[0] += random(-1,1);
  ys[0] += random(-1,1);
  ellipse(xs[0], ys[0], 10, 10);
  xs[1] += random(-1,1);
  ys[1] += random(-1,1);
  ellipse(xs[1], ys[1], 10, 10);
}
```

\pagebreak

## Arrayer 2: Uppgift 4

![Arrayer 2: uppgift 4](Arrays2_tre_rokpartikel.png)

Använd nu `for`-loopar. Gör så att både arrayen `xs` och `ys` innehåller tre lådor.

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`for (int i=0; i<3; i=i+1) {}`|'Kära dator, gör det som står inom måsvingarna. Låt `i` börja med värdet `0` och räkna uppåt så länge värdet är mindre än `3`, med `1` steg i taget'

\pagebreak

## Arrayer 2: lösning 4

```processing
float[] xs;
float[] ys;

void setup() 
{
  size(320, 200);
  xs = new float[3];
  ys = new float[3];
  for (int i=0; i<3; ++i)
  {
    xs[i] = 160;
    ys[i] = 100;
  }
}

void draw()
{
  for (int i=0; i<3; ++i)
  {
    xs[i] += random(-1,1);
    ys[i] += random(-1,1);
    ellipse(xs[i], ys[i], 10, 10);
  }
}
```

\pagebreak

## Arrayer 2: Uppgift 5

![Arrayer 2: uppgift 5](Arrays2_fyra_rokpartikel.png)

Varje rökpartikel får nu sin egen röda kantfärg:

* Skapa en tredje array som heter `rs`, för de röda nyanserna på rökpartiklarna
* `rs` ska innehålla talen `0`, `64`, `128` och `196`
* De röda nyanserna ska slumpmässigt bli rödare eller mindre röda
* Kanten på den första rökpartikeln ska få den första röda nyansen. Tips: använd `stroke`

![Bowtie](EmojiBowtie.png) | Tips: använd `stroke` för kantfärgen
:-----------------:|:-----------------------------:

\pagebreak

## Arrayer 2: lösning 5

```processing
float[] xs;
float[] ys;
float[] rs; //Roda varden

void setup() 
{
  size(320, 200);
  xs = new float[4];
  ys = new float[4];
  rs = new float[4];
  for (int i=0; i<4; ++i)
  {
    xs[i] = 160;
    ys[i] = 100;
    rs[i] = i * 64;
  }
}

void draw()
{
  for (int i=0; i<4; ++i)
  {
    xs[i] += random(-1,1);
    ys[i] += random(-1,1);
    rs[i] += random(-1,1);
    stroke(rs[i], 0, 0);
    ellipse(xs[i], ys[i], 10, 10);
  }
}
```

\pagebreak

## Arrayer 2: Slutuppgift

![Arrayer 2: slutuppgift](Arrays2_slutuppgift.png)

Gör nu koden så att:

* det finns 256 rökpartiklar.
* varje rökpartikel har sitt eget *blå* värde
* den första rökpartikeln har blåvärdet noll. Den andra rökpartikeln har blåvärdet ett. Den tredje rökpartikeln har blåvärdet två. Och så vidare
* ifyllnadsfärgen ska vara blå den här gången, inte kanten

![Bowtie](EmojiBowtie.png) | Tips: använd `fill` för ifyllnadsfärgen
:-----------------:|:-----------------------------:
