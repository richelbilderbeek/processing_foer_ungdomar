# 35. Klasser 1

Klasser är ett sätt att bunta ihop data.
Under den här lektionen skapar vi en sådan klass.

## 35.1. Att använda en klass `Position`

När du programmerade en boll som studsar snett skrev du följande:

```processing
float x = 160;
float y = 100;

void setup()
{
  size(320, 200);
}
void draw() 
{
  ellipse(x, y, 10, 10);
}
```

Du skapade två variabler, trots att de två variablerna hör ihop:
tillsammans är de bollens **position**.

\pagebreak

Så här kan vi uttrycka att en position har en x- och en y-koordinat:

```processing
class Position
{
  float x;
  float y;
};
```

Ett klassnamn börjar med stor bokstav (i det här fallet ett `P`).
Klassen `Position` (läs det här på engelska, alltså 'po-sisch-ön')
har två **medlemsvariabler** som heter `x` ('ex') och `y` ('wye').
En klass slutar alltid med ett semikolon (`;`).

Man läser den här koden som: 'En `Position` **har** ett `x` och ett `y`'.
Nyckelordet är 'har': en sådan mening måste vara rimlig på svenska/engelska.
Till exempel är meningen 'en `Position` har en hastighet' nonsens.
I stället kan man säga 'en `Player` har en `Position` och en hastighet'.

\pagebreak

Nu kan vi skapa en variabel som heter `ball_position`, så här:

```processing
Position ball_position; 
```

Återigen: namnet på en klass börjar med stor bokstav, namnet på en
variabel med liten bokstav.

Glöm inte att initialisera den i funktionen `setup`, så här:

```processing
ball_position = new Position();
```

För att skriva till positionens x-värde gör man så här:

```processing
ball_position.x = 160;
```

Punkten (`.`) läser man som 'i', i det här fallet:
'(över)skriv `x`-värdet i `ball_position` med `160`'

Att läsa positionens x-värde går till på samma sätt:

```processing
ellipse(ball_position.x, 100, 10, 10);
```

Få hela koden att funka med en klass `Position`.

\pagebreak

### 35.1. Svar

```processing
class Position
{
  float x;
  float y;
};

Position ball_position; 

void setup()
{
  size(320, 200);
  ball_position = new Position();
  ball_position.x = 160;
  ball_position.y = 100;

}
void draw() 
{
  ellipse(ball_position.x, ball_position.y, 10, 10);
}
```

\pagebreak

## 35.2. En konstruktor som saknas

I koden finns något som kräver lite väl mycket skrivande:

```processing
ball_position = new Position();
ball_position.x = 160;
ball_position.y = 100;
```

Ändra den här koden till:

```processing
ball_position = new Position(160, 100);
```

Vilket felmeddelande får du?

\pagebreak

### 35.2. Svar

Du får ett felmeddelande som liknar det här:

```processing
The constructor sketch_260806a.Position(int, int) is undefined
```

Processing ber oss snällt (som vanligt) att skriva en konstruktor.

## 35.3. Att skriva en konstruktor

Ändra koden för `Position` till den här:

```processing
class Position
{
  float x;
  float y;
  Position(float any_x, float any_y) {
    x = any_x;
    y = any_y;
  } 
};
```

\pagebreak

Vi har just skapat en så kallad 'constructor'. Det är det engelska
ordet för 'konstruktor', som betyder 'det som skapar'.
Man säger 'med konstruktorn för `Position` kan du skapa en `Position`'.

Den här konstruktorn har två **argument**: `any_x` och `any_y`.
Man kan inte kalla dem `x` och `y`, för då blir Processing förvirrat
på de två följande raderna (`x = x;` är väl lite konstigt).
I en konstruktor läser man `x = any_x;` som: 'sätt **medlemsvariabeln** `x`
till värdet av `any_x`'.

Lägg till konstruktorn i din kod.

\pagebreak

### 35.3. Svar

```processing
class Position
{
  float x;
  float y;
  Position(float any_x, float any_y) {
    x = any_x;
    y = any_y;
  } 
};

Position ball_position; 

void setup()
{
  size(320, 200);
  ball_position = new Position(160, 100);

}
void draw() 
{
  ellipse(ball_position.x, ball_position.y, 10, 10);
}
```

## 35.4. En egen fil för en klass

Det är vanligt att en klass har sin egen fil.

\pagebreak

Klicka på 'New Tab'.

![Klicka på 'New Tab'](click_new_tab.png)

\pagebreak

Ge din nya fil ett namn, i det här fallet `position` (med liten
bokstav).

![Ge din nya fil ett namn](new_name_for_file.png)

Du har nu skapat en fil som heter `position.pde`.

\pagebreak

Du kan se att filen heter `position.pde` i en filutforskare:

![Filen heter `position.pde`](position_pde_in_file_explorer.png )

\pagebreak

Processing visar att `position.pde` ännu är tom.

![Filen `position.pde` är ännu tom](position_pde_created.png)

\pagebreak

Flytta koden för klassen `Position` hit.

![Flytta koden för klassen `Position` hit](paste_code_in_position_pde.png)

Nu kan du köra koden som vanligt.

Flytta koden för klassen `Position` till en egen fil.

\pagebreak

### 35.4. Svar

Koden blir, i `position.pde`:

```processing
class Position
{
  float x;
  float y;
  Position(float any_x, float any_y) {
    x = any_x;
    y = any_y;
  } 
};
```

\pagebreak

I huvudfliken finns den här koden kvar:

```processing
Position ball_position; 

void setup()
{
  size(320, 200);
  ball_position = new Position(160, 100);

}
void draw() 
{
  ellipse(ball_position.x, ball_position.y, 10, 10);
}
```

\pagebreak

## 35.5 Slutuppgift

Här har vi koden för en boll som studsar horisontellt:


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

Använd en klass för positionen som heter `Position`. En position
har en x-koordinat som heter `x`. Klassen ligger i en fil som heter `position.pde`.

Använd en klass för hastigheten som heter `Velocity`. En hastighet
har en förändring i x-led som heter `dx`, och som läses (på svenska) 'de-ex'
eller (på engelska) 'delta `x`'. Klassen ligger i en fil som heter `velocity.pde`.

Få koden att funka med dina klasser.
