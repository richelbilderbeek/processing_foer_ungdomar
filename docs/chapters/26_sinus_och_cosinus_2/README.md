# Sinus och cosinus 2: rita

Under den här lektionen ska vi använda sinus och cosinus
för att få en måne att kretsa runt en planet.

![Spacewar](Spacewar.png)

\pagebreak

## Sinus och cosinus 2: uppgift 1

Skriv av den här koden:

```processing
float vinkel = 0;

void setup()
{
  size(300, 200);
}

void draw()
{
  final float x = cos(vinkel) * 100;
  final float y = sin(vinkel) * 100;
  point(x, y);
  vinkel = vinkel + 0.01;  
}
```

Vad ser du?

\pagebreak

## Sinus och cosinus 2: lösning 1

![Sinus och cosinus 2: lösning 1](sinus_och_cosinus_2_1.png)

Du ser en kvartscirkel i det övre vänstra hörnet.

\pagebreak

## Sinus och cosinus 2: uppgift 2

* Flytta cirkeln till mitten
* Gör det genom att addera halva höjden till `y`
* Gör det genom att addera halva bredden till `x`

![Solglasögon](EmojiSunglasses.png) | Tips: det är smart att sätta parenteser runt `height / 2`
:-----------------:|:-----------------------------:

![Sinus och cosinus 2: uppgift 2](sinus_och_cosinus_2_2.png)

\pagebreak

## Sinus och cosinus 2: lösning 2

```processing
float vinkel = 0;

void setup()
{
  size(300, 200);
}

void draw()
{
  final float x = cos(vinkel) * 100 + (width / 2);
  final float y = sin(vinkel) * 100 + (height / 2);
  point(x, y);
  vinkel = vinkel + 0.01;  
}
```

![Solglasögon](EmojiSunglasses.png) | Parenteserna hjälper datorn att veta i vilken ordning den ska räkna
:-----------------:|:-----------------------------:

![Solglasögon](EmojiSunglasses.png) | En sinus och cosinus tillsammans kan rita en cirkel
:-----------------:|:-----------------------------:

\pagebreak

## Sinus och cosinus 2: uppgift 3

* Rita en cirkel i stället för en punkt. Cirkeln ska vara 20 pixlar bred och 20 pixlar hög

![Sinus och cosinus 2: uppgift 3](sinus_och_cosinus_2_3.png)

\pagebreak

## Sinus och cosinus 2: lösning 3

Du ser nu ett mönster.

![Sinus och cosinus 3: uppgift 2](sinus_och_cosinus_2_3.png)

```processing
float vinkel = 0;

void setup()
{
  size(300, 200);
}

void draw()
{
  final float x = cos(vinkel) * 100 + (width / 2);
  final float y = sin(vinkel) * 100 + (height / 2);
  ellipse(x, y, 20, 20);
  vinkel = vinkel + 0.01;  
}
```

## Sinus och cosinus 2: uppgift 4

* Se till att bollen inte längre lämnar ett spår efter sig
* Använd en vit bakgrund för det

![Sinus och cosinus 2: uppgift 4](sinus_och_cosinus_2_4.png)

![Solglasögon](EmojiSunglasses.png) | Tips: använd `background`
:-----------------:|:-----------------------------:


\pagebreak

## Sinus och cosinus 2: Slutuppgift

* Rita också en cirkel i mitten, med en bredd och höjd på 50 pixlar
* Få den rörliga cirkeln att gå moturs
* Se till att den rörliga cirkeln inte längre åker halvvägs utanför skärmen. Gör det
   genom att göra avståndet från centrum mindre

![Sinus och cosinus 2: Slutuppgift](sinus_och_cosinus_2_slutuppgift.png)
