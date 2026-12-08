# Lektion 3: `width` och `height`

Under den här lektionen lär du dig använda `width` och `height`.

![Gameboy har en skärm på 160 x 144 pixlar](Gameboy_50.jpg)

\pagebreak

## 3.1. Intro

```processing
void setup() 
{
  size(256, 256);
}

void draw()
{
  ellipse(128, 128, 256, 256);  
}
```

![Dator](EmojiComputer.png)| ![Smiley](EmojiSmiley.png)
:---------------------:|:-----------------------------:
`size(800, 400);`      | 'Kära dator, gör ett fönster `800` pixlar brett och `400` pixlar högt.'
`ellipse(60,50,40,30);` | 'Kära dator, rita ut en oval `60` pixlar till höger, `50` pixlar nedåt, som är `40` pixlar bred och `30` pixlar hög'

Skriv in koden ovan och kör den.

![`width` och `height`: intro](width_och_height_intro.png)

## 3.2. Att ändra storleken på fönstret

Gör nu fönstret `128` pixlar brett och `128` pixlar högt, så här:

![`width` och `height`: uppgift 1](width_och_height_1.png)


\pagebreak

### 3.2. Svar

```prcoessing
void setup() 
{
  size(128, 128);
}

void draw()
{
  ellipse(64, 64, 128, 128);  
}
```

## 3.3. Nyckelord

`width` och `height` är inbyggda i Processing.
`width` betyder fönsterbredd
och `height` betyder fönsterhöjd.
`width` och `height` är viktiga,
så att ditt program fortfarande ser bra ut när du ändrar storlek på skärmen.

Just nu funkar våra program bara för ett fönster av en viss storlek.
Varje gång du väljer en ny fönsterstorlek måste du skriva in mycket kod igen!

Om vi vet fönstrets bredd och höjd vet vi också var ovalen ska ritas och hur stor den ska vara:

- ovalens x-koordinat (hur många pixlar till höger) är halva bredden
- ovalens y-koordinat (hur många pixlar nedåt) är halva höjden
- ovalens bredd är fönstrets bredd
- ovalens höjd är fönstrets höjd

![Vad du menar](width_och_height.png)

Processing känner till fönstrets bredd och höjd:
Fönstrets bredd kallas `width` och höjden kallas `height`.

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`width` | 'Kära dator, ange här hur många pixlar brett fönstret är.'
`height`| 'Kära dator, ange här hur många pixlar högt fönstret är.'

De här orden använder du om du vill veta
storleken på ditt fönster.

\pagebreak

## 3.4. Att rita med `width` och `height`

![`width` och `height`: uppgift 2](width_och_height_2.png)

Skapa ett program som ritar en oval som fyller hela fönstret:

- Ändra den första `64` till `width / 2`
- Ändra den andra `64` till `height / 2`
- Ändra den första `128` till `width`
- Ändra den andra `128` till `height`

![Dator](EmojiComputer.png)| ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`/` | 'delat med'

\pagebreak

### 3.4. Svar

```c++
void setup() 
{
  size(128, 128);
}

void draw()
{
  ellipse(width / 2, height / 2, width, height);  
}
```

## 3.5. Rita den första cirkeln

![`width` och `height`: uppgift 3](width_och_height_3.png)

Rita ut cirkelns mitt på platsen (koordinat) `(0, 0)` i fönstret.

\pagebreak

### 3.5. Svar

```prcoessing
void setup() 
{
  size(128, 128);
}

void draw()
{
  ellipse(0, 0, width, height);  
}
```

## 3.6. Att rita en andra cirkel

![`width` och `height`: uppgift 4](width_och_height_4.png)

Skapa en till cirkel vars mittpunkt ligger i det övre högra hörnet.
Använd `width` och/eller `height`.

\pagebreak

### 3.6. Svar

```processing
void setup() 
{
  size(128, 128);
}

void draw()
{
  ellipse(0, 0, width, height);  
  ellipse(width, 0, width, height);  
}
```

## 3.7. Att rita en tredje cirkel

![`width` och `height`: uppgift 5](width_och_height_5.png)

Rita ut en tredje cirkel vars mittpunkt ligger i det nedre vänstra hörnet.
Använd `width` och/eller `height`.

\pagebreak

### 3.7. Svar

```processing
void setup() 
{
  size(128, 128);
}

void draw()
{
  ellipse(0, 0, width, height);  
  ellipse(width, 0, width, height);  
  ellipse(0, height, width, height);  
}
```

## 3.8. Slutuppgift

![`width` och `height`: slutuppgift](width_och_height_slutuppgift.png)

- Gör fönstret 300 pixlar brett och 200 pixlar högt
- Gör en fjärde cirkel vars mittpunkt ligger i det nedre högra hörnet
- Gör en femte cirkel som har sin mittpunkt i mitten och är hälften så stor
- Använd `width` och/eller `height` (ingen `100`, `150`,`200` eller `300`!)

