# 36. Funktioner 2

Funktioner hjälper en programmerare att uttrycka sina tankar bättre:
i stället för att göra samma sak med felmeddelanden överallt kan man göra
det med en funktion.

## 36.1. En `String`

En `String` är en datatyp för text, dvs. inga, ett eller flera tecken.

Kolla på och kör följande kod. Kan du förstå vad allt betyder?

```processing
void setup() 
{
  final String a = "Hello";
  final String b = "World";
  final String space = " ";
  println(a + space + b);
}

void draw() { }
```

\pagebreak

### 36.1. Svar

Här ser vi några saker:

- `draw` är en funktion som inte gör något. Det är bra: vi vill bara göra något
  en gång.
- Nyckelordet `final` dyker upp. `final` betyder att variabelns värde inte kan
  ändras efter att variabeln har fått sitt värde. Om du kan använda `final`,
  så gör det!
- Vi använder tre `String`. Värdet på en `String` står mellan dubbla
  citattecken (`"`).
- Vi använder ett plustecken (`+`) för att koppla ihop flera `String`,
  så att de blir ett ord
- Vi använder en funktion som heter `println`, som skriver i Processings konsol
  ('Console', längst ner)

![`println` skriver i Processings konsol](println_hello_world.png)

\pagebreak

## 36.2. Att visa fel

Här skapar vi en funktion själv, som visar text:

```processing
void show(final String text)
{
  println(text);
}
```

Här ser vi några saker:

- Funktionen heter `show`
- Mellan de runda parenteserna (`(` och `)`) står **argumenten**
  som går in i funktionen. I det här fallet är det ett argument,
  av datatypen `String`. På grund av `final` kan värdet inte ändras.
- Mellan måsvingarna (`{` och `}`) står **funktionskroppen**,
  och där används indata `text`: den skickas till `println`.

\pagebreak

Det är bra att tänka sig en funktion som de två teckningarna här
nedanför. Först, en funktion utifrån är som en låda med ett
namn (i det här fallet `show`), ett ingångshål på ovansidan och
ett utgångshål på undersidan:

![En funktion utifrån](show_function_outside.png)

\pagebreak

Inne i funktionen bor en liten gubbe som gör saker.
Gubben har ett namn på det som kommer in genom ingångshålet,
i det här fallet `text`.
Gubben vet var utgångshålet är, men i det här fallet används det inte.

![En funktion inifrån](show_function_inside.png)

Det här är hela gubbens värld. Tekniskt sett kallas det att
funktionsargument har ett lokalt omfång (engelska: 'local scope'):
de är bara kända inuti funktionen.

Skapa en ny funktion som heter `show_error`.
Om du ger funktionen en `String` visar den `ERROR:` och
värdet på `String`en. Testa funktionen genom att använda den i din kod.

\pagebreak

### 36.2. Svar

Här är ett möjligt svar:

```processing
void show_error(final String e)
{
  println("ERROR: " + e);
}

void setup() 
{
  show_error("You should never start this program");
}

void draw() { }
```

Här kallar `show_error` `String`en för `e`. Du får kalla den vad du vill.
Man kan tycka att `e` är för kort och hellre använda `error_message`.
Även `text` eller `s` ('en `String`')
funkar bra som namn på funktionsargumentet.

## 36.3. `exit`

Vår funktion är inte så användbar för felsökning: den borde stänga av
programmet när något går fel.

Lägg till den här raden i funktionskroppen för `show_error`:

```processing
exit();
```

Vad tror du att `exit` gör? Vad händer?

\pagebreak

### 36.3. Svar

`show_error` blir:

```processing
void show_error(final String e)
{
  println("ERROR: " + e);
  exit();
}
```

Du ser att `exit` stänger av programmet.
I vårt fall visar programmet ett felmeddelande och stänger sedan av sig.
Det hjälper oss med felsökningen!

## 36.4. Felsökning

Här har vi ett bekant program, nu med felsökning:

```processing
float x = 50;

void show_error(final String e)
{
  println("ERROR: " + e);
  exit();
}

void setup()
{
  size(320, 200);
}
```

\pagebreak

```processing
void draw()
{
  ellipse(x, 100, 100, 100);
  x = x + 1;
  if (x > width + 50)
  {
    x = -50;
  }
  if (x > width + 50) show_error("x is too big");
  if (x < -50) show_error("x is too small");
}
```

Den här stilen kallas 'defensiv programmering': du som programmerare
vet att du gör fel ibland, och du hjälper dig själv med dina fel.

## 36.5. Slutuppgift

Ta ett eget spel och lägg till funktionen `show_error`
och använd den på ett användbart sätt minst fem gånger.

