# 31. Cirklar krockar

I den här lektionen ska vi lära oss hur man mäter om två cirklar krockar.

\pagebreak

## 31.1. Cirklar krockar: uppgift 1

Skriv av den här koden:

```processing
float x1 = 150;
float y1 = 100;
float d1 = 180;
float r1 = d1 / 2;

void setup()
{
  size(300, 200);
}

void draw()
{
  fill(255, 255, 255);
  if (dist(mouseX, mouseY, x1, y1) < r1)
  {
    fill(255, 0, 0);  
  }
  ellipse(x1, y1, d1, d1);  
}
```

Vad ser du?

\pagebreak

### 31.1. Svar

En cirkel. Om du flyttar muspekaren in i den blir den röd.

![En cirkel. Om du flyttar muspekaren in i den blir den röd](cirklar_krockar_1.png)

\pagebreak

## 31.2. En andra cirkel

Lägg till en andra cirkel.
Skapa fyra nya variabler:

```processing
float x2 = 30;
float y2 = 100;
float d2 = 60;
float r2 = d2 / 2;
```

Rita en andra cirkel med mittpunkten `(x2, y2)` och med bredden och
höjden `d2`.

\pagebreak

### 31.2. Svar

```processing
// ...
float x2 = 30;
float y2 = 100;
float d2 = 60;
float r2 = d2 / 2;

void setup()
{
  size(300, 200);
}

void draw()
{
  // ...
  ellipse(x2, y2, d2, d2);  
}
```

Vad ser du?

\pagebreak

## 31.3. Cirklar som rör sig

Lägg till i funktionen `draw`:

```processing
x2 = x2 + random(-1, 1);
y2 = y2 + random(-1, 1);
```

Vad ser du?

\pagebreak

### 31.3. Svar

Du ser att den lilla cirkeln rör sig.

![Den lilla cirkeln rör sig](cirklar_krockar_3.png)

\pagebreak

## 31.4. Att krocka rätt

Ändra `if`-satsen i funktionen `draw` till:

```processing
  if (dist(x1, y1, x2, y2) < r1 + r2)
  {
    fill(255, 0, 0);  
  }
```

Vad ser du?

### 31.4. Svar

Du ser att cirklarna blir röda när de krockar:

![Cirklarna blir röda när de krockar](cirklar_krockar_4.png)

## 31.5. Slutuppgift

Få också den stora cirkeln att röra sig.
Om de krockar ska de bli röda.

![Båda cirklarna rör sig](cirklar_krockar_slutuppgift.png)
