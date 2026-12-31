# Sinus och cosinus 1: graf

Under den här lektionen ska vi rita en sinuskurva och en cosinuskurva.

![Elite](Elite.jpg)

\pagebreak

## Sinus och cosinus 1: vad är sinus och cosinus?

Tänk dig en punkt som går runt i en cirkel.
Cirkeln har sin mitt i 0 och går från -1 till 1.

![Sinus och cosinus 1: punkten går runt i en cirkel](sinus_och_cosinus_1_cirkel.png)

Vinkeln säger hur långt punkten har gått runt cirkeln:

* cosinus av vinkeln säger hur långt åt höger punkten är
* sinus av vinkeln säger hur högt upp punkten är

När punkten går runt, går sinus och cosinus upp och ner, mellan -1 och 1.
Efter ett helt varv börjar allt om igen. Därför blir det en våg!

I Processing skriver du `sin(vinkel)` och `cos(vinkel)`.
Ett helt varv är då två gånger talet pi, ungefär 6.28.

![Solglasögon](EmojiSunglasses.png) | I Processing blir `y` större nedåt, så där ser vågen ut att vara upp och ner
:-----------------:|:--------------------------------------------:

\pagebreak

## Sinus och cosinus 1: uppgift 1

Skriv av den här koden:

```processing
float x = 0;

void setup()
{
  size(314, 200);
}

void draw()
{
  final float y = sin(x);
  point(x, y);
  x = x + 1;  
}
```

Vad ser du?

![Solglasögon](EmojiSunglasses.png) | 314 är ungefär hundra gånger talet pi
:-----------------:|:--------------------------------------------:

\pagebreak

## Sinus och cosinus 1: lösning 1

![Sinus och cosinus 1: lösning 1](sinus_och_cosinus_1_1.png)

Du ser en sorts prickad linje längst upp.

\pagebreak

## Sinus och cosinus 1: uppgift 2

* Flytta den prickade linjen nedåt. Gör det genom att addera halva höjden till `y`

![Solglasögon](EmojiSunglasses.png) | Tips: det är smart att sätta parenteser runt `height / 2`
:-----------------:|:--------------------------------------------:

![Sinus och cosinus 1: uppgift 2](sinus_och_cosinus_1_2.png)

\pagebreak

## Sinus och cosinus 1: lösning 2

```processing
float x = 0;

void setup()
{
  size(314, 200);
}

void draw()
{
  final float y = sin(x) + (height / 2);
  point(x, y);
  x = x + 1;  
}
```

![Solglasögon](EmojiSunglasses.png) | Parenteserna hjälper datorn att veta i vilken ordning den ska räkna
:-----------------:|:-----------------------------:

![Solglasögon](EmojiSunglasses.png) | En sinusvåg är en våg som svänger mellan -1 och 1
:-----------------:|:--------------------------------------------:

\pagebreak

## Sinus och cosinus 1: uppgift 3

* Ersätt `sin(x)` med `(sin(x) * 50)`

![Sinus och cosinus 1: uppgift 3](sinus_och_cosinus_1_3.png)

![Solglasögon](EmojiSunglasses.png) | Parenteserna är viktiga!
:-----------------:|:--------------------------------------------:

\pagebreak

## Sinus och cosinus 1: lösning 3

Du ser nu ett mönster.

![Sinus och cosinus 1: lösning 3](sinus_och_cosinus_1_3.png)

```processing
float x = 0;

void setup()
{
  size(314, 200);
}

void draw()
{
  final float y = (sin(x) * 50) + (height / 2);
  point(x, y);
  x = x + 1;  
}
```

![Solglasögon](EmojiSunglasses.png) | Det blir rörigt, eftersom vi blandar ungefär 100 sinusvågor
:-----------------:|:--------------------------------------------:

![Solglasögon](EmojiSunglasses.png) | `* 50` gör sinusvågen femtio gånger större
:-----------------:|:--------------------------------------------:

## Sinus och cosinus 1: uppgift 4

* Ersätt `sin(x)` med `sin(x / 25)`

![Sinus och cosinus 1: uppgift 4](sinus_och_cosinus_1_4.png)

\pagebreak

## Sinus och cosinus 1: lösning 4

Du ser nu en våg: en sinusvåg!

![Sinus och cosinus 1: uppgift 4](sinus_och_cosinus_1_4.png)

```processing
float x = 0;

void setup()
{
  size(314, 200);
}

void draw()
{
  final float y = (sin(x / 25) * 50) + (height / 2);
  point(x, y);
  x = x + 1;  
}
```

## Sinus och cosinus 1: uppgift 5

* Ersätt `sin(x)` med `cos(x)`

![Sinus och cosinus 1: uppgift 5](sinus_och_cosinus_1_5.png)


\pagebreak

## Sinus och cosinus 1: lösning 5

Du ser nu en våg: en cosinusvåg!

![Sinus och cosinus 1: uppgift 5](sinus_och_cosinus_1_5.png)

```processing
float x = 0;

void setup()
{
  size(314, 200);
}

void draw()
{
  final float y = (cos(x / 25) * 50) + (height / 2);
  point(x, y);
  x = x + 1;  
}
```


![Solglasögon](EmojiSunglasses.png) | `x / 25` gör att vi går 25 gånger långsammare genom sinusvågen
:-----------------:|:-----------------------------:

\pagebreak

## Sinus och cosinus 1: Slutuppgift

* Rita både sinus och cosinus
* Få varje våg att gå upp och ner en gång
* Rita cosinusvågen röd och sinusvågen blå

![Sinus och cosinus 1: Slutuppgift](sinus_och_cosinus_1_slutuppgift.png)
