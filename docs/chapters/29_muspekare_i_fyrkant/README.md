# 29. Muspekare i fyrkant

Under den här lektionen ska vi lära oss hur man ser
om muspekaren är inuti en fyrkant.

\pagebreak

## 29.1. Första `if`-satsen

Skriv av den här koden:

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  fill(255, 255, 255);
  if (mouseX > 25)
  {
    fill(255, 0, 0);  
  }
  rect(25, 50, 75, 100);  
}
```

Vad ser du? När blir fyrkanten röd?

\pagebreak

### 29.1. Svar

Fyrkanten blir röd när du flyttar muspekaren
mer än 25 pixlar åt höger.

![Fyrkanten blir röd när du flyttar muspekaren mer än 25 pixlar åt höger](muspekare_i_fyrkant_1.png)

\pagebreak

## 29.2. Andra `if`-satsen

Ändra koden så att fyrkanten blir röd när du flyttar muspekaren
till vänster om fyrkantens högra sida.

![Fyrkanten blir röd](muspekare_i_fyrkant_2.png)

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-----:|:--------------------------------------------:
`if (x < 200) { }`|'Kära dator, om `x` är mindre än 200, gör det som står inom måsvingarna.'

\pagebreak

### 29.2. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  fill(255, 255, 255);
  if (mouseX < 100)
  {
    fill(255, 0, 0);  
  }
  rect(25, 50, 75, 100);  
}
```

## 29.3. Att skriva 'och'

Nu ska vi kombinera `if`-satserna!

Ersätt `if`-satsen du har nu med den här:

```processing
  if (mouseX > 25 && mouseX < 100)
  {
    fill(255, 0, 0);  
  }
```

![Solglasögon](EmojiSunglasses.png) | `&&` läses som 'och'
:-----:|:--------------------------------------------:

\pagebreak

### 29.3. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  fill(255, 255, 255);
  if (mouseX > 25 && mouseX < 100)
  {
    fill(255, 0, 0);  
  }
  rect(25, 50, 75, 100);  
}
```

## 29.4. `if`-sats för muspekarens höjd

Gör nu fyrkanten röd när muspekaren är nedanför fyrkantens överkant.

![Fyrkanten är röd när muspekaren är nedanför fyrkantens överkant](muspekare_i_fyrkant_4.png)

\pagebreak

### 29.4. Svar

```processing
void setup()
{
  size(300, 200);
}

void draw()
{
  fill(255, 255, 255);
  if (mouseY > 50)
  {
    fill(255, 0, 0);  
  }
  rect(25, 50, 75, 100);  
}
```

## 29.5. Muspekare i fyrkant: slutuppgift

Gör fyrkanten röd när muspekaren är inuti fyrkanten.
