# Lektion 2: Låt bollen åka åt höger

Under den här lektionen ska vi låta en boll åka åt höger.

Du kommer också att lära dig vad en variabel är.
Man kan knappt programmera utan variabler.

![Marble Madness](MarbleMadness.png)

\pagebreak
  
## 2.1. Intro

Skriv följande kod:

```processing
float x = 60;

void setup()
{
  size(250, 200);
}

void draw()
{
  ellipse(x, 50, 40, 30);
  x = x + 1;
}
```

Tryck sedan på 'Run'.

Om det finns röda bokstäver har du stavat fel någonstans.
Titta noga på koden och rätta dina stavfel.

Om allt går bra ser du en boll som rör sig till höger (se figur `Låt bollen åka åt höger: intro`).

![Låt bollen åka åt höger: intro](boll_till_hoeger_intro.png)

\pagebreak

## 2.2. Uppgift 1

![Låt bollen åka åt höger: uppgift 1](boll_till_hoeger_1.png)

Fönstret är nu `250` pixlar brett. Nu ska du göra det `300` pixlar brett.

Ändra koden och tryck på "Run".

\pagebreak

### 2.2. Svar

Det står `250` i koden på ett ställe. Ändra det bara till `300`:

```processing
float x = 60;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, 50, 40, 30);
  x = x + 1;
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`size(300, 200);`  | 'Kära dator, skapa ett fönster som är 300 pixlar brett och 200 pixlar högt.'

\pagebreak

\pagebreak

## 2.3. Uppgift 2

![Låt bollen åka åt höger: uppgift 2](boll_till_hoeger_2.png)

Bollen är nu äggformad: den är `40` pixlar bred och `30` pixlar hög.
Nu ska du göra bollen rund: `40` pixlar bred och `40` pixlar hög.

\pagebreak

### 2.3. Svar

`ellipse(x, 50, 40, 30);` ritar ut bollen.
`40, 30` gör bollen äggformad.
Att ändra koden till `40, 40` gör bollen rund.

```processing
float x = 60;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, 50, 40, 40);
  x = x + 1;
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:----------------------:|:--------------------------------------:
`ellipse(x, 50, 40, 30);` | 'Kära dator, rita ut en oval som ligger `x` pixlar till höger och `50` pixlar nedåt, och är `40` pixlar bred och `30` pixlar hög.'

\pagebreak

## 2.4. Uppgift 3

![Låt bollen åka åt höger: uppgift 3](boll_till_hoeger_3.png)

Bollen rör sig nu åt höger med en hastighet på `1` pixel i taget.
Låt bollen röra sig till höger dubbelt så snabbt.

\pagebreak

### 2.4. Svar

`x = x + 1;` flyttar bollen 1 pixel. Ändra det till `x = x + 2;`.
Koden blir då:

```processing
float x = 60;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, 50, 40, 40);
  x = x + 2;
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----------------:|:-----------------------------:
`x = x + 1;`| 'Kära dator, öka `x` med 1.'
`x += 1;`   | 'Kära dator, öka `x` med 1.'
`x++;`      | 'Kära dator, öka `x`.'
`++x;`      | 'Kära dator, öka `x`.'

\pagebreak

## 2.5. Uppgift 4

![Låt bollen åka åt höger: uppgift 4](boll_till_hoeger_4.png)

I början är bollens mitt `60` pixlar till höger.
Kan du få cirkeln att ritas ut `0` pixlar till höger?

\pagebreak

### 2.5. Svar

`float x = 60;` bestämmer mitten på bollen.
Ändra det till `float x = 0;`.
Koden blir då:

```processing
float x = 0;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, 50, 40, 40);
  x = x + 2;
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:------------------:|:--------------------------------:
`void setup() {}` | 'Kära dator, gör det som står inom måsvingarna en gång, i början av programmet.'

\pagebreak

## 2.6. Uppgift 5

Haha, den här lektionen kallas 'Låt bollen åka åt höger',
men nu ska vi också göra en boll som åker åt vänster!

![Låt bollen åka åt höger: uppgift 5](boll_till_hoeger_5.png)

Låt nu bollen börja på höger sida av fönstret och åka åt vänster.

\pagebreak

### 2.6. Svar

För att få bollen att starta på höger sida måste du använda `float x = 500;`
(eller något annat högt tal).
För att få bollen att åka åt vänster måste du använda `x = x - 1;`.
Koden blir då:

```processing
float x = 200;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(x, 50, 40, 40);
  x = x - 1;
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:------------------:|:--------------------------------:
`void draw() {}` | 'Kära dator, gör det som står inom måsvingarna hela tiden.'

\pagebreak

## 2.7. Variabler

På den första raden använder vi en variabel:

```processing
float x = 50;
```

I klartext betyder det: "Kära dator,
kom ihåg talet `x` med startvärdet `50`."

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------------:|:--------------------------------:
`float x = 50;` | 'Kära dator, kom ihåg talet `x` med startvärdet `50`.'

En variabel är en plats i datorminnet med ett namn.
Datorn kan använda namnet för att veta var i minnet den ska leta.
  
Variabler som hör till dig (och nästan alla människor) är: namn, ålder,
födelsedatum, adress, telefonnummer, e-postadress och mycket mer.
Om någon frågar dig om din ålder vet du vilket tal du ska svara.

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------------:|:--------------------------------:
`pengar` | 'Kära dator, berätta hur mycket pengar jag har på banken.'
`1000000` | 'Jättebra!'

\pagebreak

Tillbaka till den första raden i vår kod:

```processing
float x = 50;
```

Ordet `x` är namnet på en variabel.
I det här fallet beskriver den hur långt till höger cirkeln är.
Ordet `float` betyder att `x` är ett decimaltal.
Symbolen `=` betyder 'ska nu vara'.
Talet `50` är startvärdet.
Semikolonet (`;`) anger slutet på en mening (som punkten i en svensk text).

![Förklaring av `float x = 50;`](boll_till_hoeger_variabel.png)

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------------:|:--------------------------------:
`float` | 'ett tal'
`=`     | 'ska nu vara'
`;`     | 'slutet av meningen'

\pagebreak

## 2.8. Uppgift 6

Haha, den här lektionen kallas "Låt bollen åka åt höger",
men vi kommer också att få en boll att åka nedåt!

![Låt bollen åka åt höger: uppgift 6](boll_till_hoeger_6.png)

- Ändra namnet på variabeln `x` till `y`
- Rita ut en boll högst upp på skärmen
- Bollen måste vara `150` pixlar till höger
- Bollen måste åka ner i en rak linje. Tips: bollen är nu 50 pixlar nedanför överkanten

\pagebreak

### 2.8. Svar

```processing
float y = 0;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(150, y, 40, 40);
  y = y + 1;
}
```

\pagebreak

## 2.9. Uppgift 7

![Låt bollen åka åt höger: uppgift 7](boll_till_hoeger_7.png)

Nu ska vi få bollen att röra sig snabbare och uppåt:

- Rita ut en boll längst ner på skärmen
- Bollen måste åka uppåt i en rak linje
- Bollen måste åka dubbelt så snabbt

\pagebreak

### 2.9. Svar

```processing
float y = 200;

void setup()
{
  size(300, 200);
}

void draw()
{
  ellipse(150, y, 40, 40);
  y = y - 1;
}
```

\pagebreak

## 2.10. Slutuppgift

![Låt bollen åka åt höger: slutuppgift](boll_till_hoeger_slutuppgift.png)

- bollen måste åka diagonalt åt höger och neråt samtidigt
- bollen måste bli större, det vill säga öka i bredd och höjd
- se även figur `slutuppgift 'Låt bollen åka åt höger'`

