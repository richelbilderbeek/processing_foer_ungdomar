# 43. Klasser 2

Klasser är inte bara ett sätt att bunta ihop data,
de kan också vara ett sätt att uttrycka hur dina data beter sig.
Under den här lektionen skapar vi en sådan klass.

## 43.1. Att använda en klass `Health`

I många spel har en spelare ett värde för sin hälsa:

```processing
float health = 100;

void setup()
{
  size(320, 200);
}

void draw() 
{
  rect(0, 0, health, 10);
}
```

I det här fallet är hälsan en procentsats, dvs. noll procent betyder att
spelaren är medvetslös och hundra procent betyder
att spelaren är helt frisk.
Vi använder inte värden som är lägre än noll procent eller högre än
hundra procent.

Problemet är att ingenting hindrar oss från att skriva det här:

```processing
health = 1234;
health = -1234;
```

Det är ett problem, eftersom vi vill behålla överblicken över vårt program;
vi vill vara (nästan) säkra på att hälsan har ett värde mellan
noll (inklusive) och hundra (inklusive).

Det första steget är att skapa en klass `Health`, med medlemsvariabeln `value`,
i en fil som heter `health.pde`. Gör det :+1:

### 43.1. Svar

Det finns flera sätt.

Här är det första sättet, utan konstruktor:


```processing health.pde
class Health
{
  float value = 100;
};
```

```processing 43_classes.pde
Health health = new Health();

void setup()
{
  size(320, 200);
}
void draw() 
{
  rect(0, 0, health.value, 10);
}
```

Ett annat sätt är att använda en konstruktor:

```processing health.pde
class Health
{
  float value;
  Health(float any_value)
  {
    value = any_value;
  }
};
```

```processing 43_classes.pde
Health health = new Health(100);

//...
```

Vi använder sättet med en konstruktor, eftersom det gör det lättare
att felsöka.

Fortfarande hindrar ingenting oss från att ha ett hälsovärde på 1234 procent.

## 43.2. Felsökning

Vi har redan använt den här funktionen:

```processing
void show_error(final String e)
{
  println("ERROR: " + e);
  exit();
}
```

Lägg till den här funktionen i din kod och använd den i
konstruktorn för `Health`: när `health` sätts till mindre än
noll eller mer än hundra måste programmet avbrytas.

### 43.2. Svar

```processing health.pde
class Health
{
  float value;
  Health(float any_value)
  {
    if (any_value < 0) show_error("Health less than 0%");
    if (any_value > 100) show_error("Health more than 100%");
    value = any_value;
  }
};
```

```processing 43_classes.pde
Health health = new Health(100);

void show_error(final String e)
{
  println("ERROR: " + e);
  exit();
}

void setup()
{
  size(320, 200);
}
void draw() 
{
  rect(0, 0, health.value, 10);
}
```

Du kan placera `show_error` i vilken fil som helst: det får du bestämma!

Nu kan du skriva säkra klasser, som kontrollerar att deras värden är korrekta!

## 43.3. Slutuppgift

Ta ett eget spel och skapa minst en klass
som kontrollerar sina indataargument. Om indataargumenten är felaktiga
måste programmet avbrytas med ett vänligt felmeddelande.

