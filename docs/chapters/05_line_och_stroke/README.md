# Lektion 5: `line` och `stroke`

![Moria, ett av de allra första spelen med färg](line_och_stroke_moria.png)

Under den här lektionen ska vi lära oss att rita färgade linjer.

\pagebreak

## 5.1. `line` och `stroke`: Uppgift 1

Kör den här koden:

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  line(0, 100, 300, 200);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----:|:--------------------------------------------:
`line(0, 100, 300, 200);` | 'Kära dator, rita ut en linje från `(0, 100)` till `(300, 200)`.'

![Solglasögon](EmojiSunglasses.png) | `(100, 200)` är pixeln som ligger `100` pixlar till höger om och `200` pixlar nedanför fönstrets övre vänstra hörn
:-----------------:|:-----------------------------:

\pagebreak

### 5.1. Svar

![Lösning 1](line_och_stroke_1_extra.png)

\pagebreak

## 5.2. Uppgift 2

![Uppgift 2](line_och_stroke_2.png)

Ändra linjen så att den går till det övre högra hörnet,
i stället för till det nedre högra hörnet.

\pagebreak

### 5.2. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  line(0, 100, 300, 0);
}
```

\pagebreak

## 5.4. Uppgift 3

Ändra linjen så att den börjar längst ner till vänster
i stället för i mitten på vänster sida.

![Uppgift 3](line_och_stroke_3.png)

\pagebreak

### 5.4. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  line(0, 200, 300, 0);
}
```

\pagebreak

## 5.5. Uppgift 4

Låt linjen gå från det nedre vänstra hörnet till det övre högra hörnet,
men använd nu `width` och `height` i stället.

![Uppgift 4](line_och_stroke_4.png)

\pagebreak

### 5.5. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  line(0, height, width, 0);
}
```

\pagebreak

## 5.6. Uppgift 5

![Uppgift 5](line_och_stroke_5.png)

Låt nu linjen starta i vänstra kanten på en slumpmässig höjd.
Det gör du med `random`.

\pagebreak

### 5.6. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  line(0, random(height), width, 0);
}
```

\pagebreak

## 5.7. Uppgift 6

![Uppgift 6](line_och_stroke_6.png)

Låt linjen nu också sluta på en slumpmässig höjd i högra kanten.

\pagebreak

### 5.7. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  line(0, random(height), width, random(height));
}
```

\pagebreak

## 5.8. Uppgift 7

![Uppgift 7](line_och_stroke_7.png)

Skriv nu texten `stroke(255, 0, 0);` precis ovanför raden med `line`.

\pagebreak

### 5.8. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  stroke(255, 0, 0);
  line(0, random(height), width, random(height));
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----:|:--------------------------------------------:
`stroke (255, 0, 0);` | 'Kära dator, färga linjerna röda.'
`stroke (255, 0, 0);` | 'Kära dator, färga linjerna helt röda, utan grönt och utan blått.'

\pagebreak

## 5.9. Uppgift 8

![Uppgift 8](line_och_stroke_8.png)

Gör linjerna cyan (ljusblå) nu. Titta på figuren 'Färgcirkel' för att se hur du gör det.

![Färgcirkel](AdditiveColor3.png)

\pagebreak

## 5.9. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  stroke(0, 255, 255);
  line(0, random(height), width, random(height));
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----:|:--------------------------------------------:
`stroke (0, 255, 255);` | 'Kära dator, färga linjerna cyan.'
`stroke (0, 255, 255);` | 'Kära dator, färga linjerna utan rött, helt gröna och helt blåa.'

\pagebreak

## 5.10. Uppgift 9

![Uppgift 9](line_och_stroke_9.png)

Sätt nu det röda värdet till ett slumpmässigt tal mellan 0 och 255.

\pagebreak

## 5.10. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  stroke(random(256), 255, 255);
  line(0, random(height), width, random(height));
}
```

\pagebreak

## 5.11. Slutuppgift

![Slutuppgift `line` och `stroke`](line_och_stroke_slutuppgift.png)

Låt nu linjerna börja och sluta på slumpmässiga platser.
Linjefärgen måste också vara slumpmässig.

