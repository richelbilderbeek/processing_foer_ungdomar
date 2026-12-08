# 41. ArrayList

Innan vi skapar våra egna klasser ska vi se hur man använder en.

## 41.1. Ett program

Vi ska använda en av de mest användbara klasserna som finns: `ArrayList`.
För att visa hur användbar den är använder vi det här programmet:

```processing
float[] xs;

void setup() 
{
  size(320, 200);
  xs = new float[10];
  for (int i=0; i<10; ++i)
  {
    xs[i] = 160;
  }
}

void draw()
{
  for (int i=0; i<10; ++i)
  {
    xs[i] += random(-1,1);
    ellipse(xs[i], height / 2, 10, 10);
  }
}
```

Vad gör programmet? Vad hette tekniken för att använda många värden nu igen?

### 41.1. Svar

Det visar tre bollar som åker slumpmässigt åt vänster eller höger.
Tekniken är att använda en array.

## 41.2. Saker att förbättra

Det finns några saker att förbättra.

Det första som kan förbättras har att göra
med hur många ändringar som behövs för att ändra antalet bollar.

På hur många ställen måste du just nu skriva hur många bollar det finns?
Hur många ställen vore bäst?

### 41.2. Svar

Det finns nu tre ställen där man skriver hur många bollar det finns.
Det bästa är att det bara finns ett.

## 41.3. En `ArrayList`

Sök på 'Processing ArrayList' i din webbläsare.

![Sök på 'Processing ArrayList' i din webbläsare](search_arraylist.png)

Antagligen är din första träff redan Processings 'Reference Guide'
på [`https://processing.org/reference/ArrayList.html`](https://processing.org/reference/ArrayList.html).

![Processings referenssida för `ArrayList`](arraylist_reference.png)

Läs första stycket under 'Description'. Vad är en `ArrayList`, med dina egna ord?

### 41.3. Svar

En `ArrayList` är en klass som kan innehålla noll, en eller flera saker,
till exempel `float`-värden.

Dokumentationen säger att vi kan använda `FloatList`,
och det gör vi.

## 41.4. En `FloatList`

Sök på 'Processing FloatList' i din webbläsare
och hitta en liknande sida.

Läs texten under 'Description'. Vad är en `FloatList`, med dina egna ord?

### 41.4. Svar

En `FloatList` är en klass som kan innehålla noll, en eller flera `float`-värden.

## 41.5. Att skapa en `FloatList`

För att använda en `FloatList` måste vi ändra den här raden:

```processing
float[] xs;
```

Den här raden måste bli så här:

```processing
FloatList xs;
```

För att skapa en `FloatList` i datorns minne
måste vi också ändra den här raden:

```processing
xs = new float[10];
```

Den här raden blir:

```processing
xs = new FloatList();
```

Här tappar vi bort arrayens storlek: den bestämmer vi senare.

Det du har gjort är att du har använt `FloatList`ens
'constructor'. En 'constructor' är den funktion som anropas
när du skapar en ny -- i det här fallet -- `FloatList`.

För att fylla `FloatList`en med värden ändrar vi `for`-loopen till:

```processing
for (int i=0; i<10; ++i)
{
  xs.append(160);
}
```

Det här är nytt: vi lägger till ett värde tio gånger. 'append' betyder
'lägga till'. Vi kan **ändra storleken** på en `ArrayList`!

Nästa sak: en `FloatList` har både så kallade 'getters' och 'setters':
med en 'getter' kan du läsa det som finns i `FloatList`en,
med en 'setter' kan du skriva till en `FloatList`.

Om vi inte hade använt `append` hade det här varit ett bra exempel på en 'setter':

```processing
xs[i] = 160;
```

blir:

```processing
xs.set(i, 160);
```

Titta på punkten (`.`). Vi kan läsa den som 'i'.
I det här fallet kan vi säga 'I `xs`, skriv värdet `160` på
den `i`:e platsen'.

Koden har också en 'getter':

```processing
ellipse(xs[i], height / 2, 10, 10);
```

Den blir:

```processing
ellipse(xs.get(i), height / 2, 10, 10);
```

Vi kan läsa `xs.get(i)` som 'I `xs`, läs värdet på den `i`:e platsen'.

Till sist finns det en rad kvar som inte funkar än:

```processing
xs[i] += random(-1,1);
```

Ändra raden så att den funkar. Tips: den här raden ska ha både
en `get` och en `set`.

\pagebreak

### 41.5. Svar

Raden blir så här:

```processing
xs.set(i, xs.get(i) + random(-1,1));
```

## 41.6. Men nu klokare

Vi har sagt att det är bättre att bara skriva på ett ställe
hur många bollar det finns.

I början av programmet skriver vi det redan, med den här raden:

```processing
xs = new FloatList(10);
```

Efter det behöver vi inte skriva `10` igen.
I stället finns det en till 'getter' i `xs`, som heter `size`,
som ger värdet för hur stor `xs` är. Du kan använda den så här:

```processing
xs.size()
```

Ändra koden så att den använder `size` i stället för den hårdkodade `10`.

### 41.6. Svar

Du ändrar raden:

```processing
for (int i=0; i<xs.size(); ++i)
```

till

```processing
for (int i=0; i<xs.size(); ++i)
```

## 41.7. Slutuppgift

Ändra koden så att den börjar med ingen eller en boll.
Antalet bollar ska sakta öka.
Använd ditt eget omdöme för att göra ökningen tillräckligt långsam.

