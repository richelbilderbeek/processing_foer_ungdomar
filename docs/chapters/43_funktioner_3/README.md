# 35. Funktioner 3

Funktioner hjälper en programmerare att uttrycka sina tankar bättre:
i stället för att göra samma beräkning hela tiden kan du göra den
på ett ställe.

## 35.1. En simulering

Vi vill skriva följande kod:

```processing
int n_heads = 0;
int n_tails = 0;

void setup() {}

void draw()
{
  if (flip_coin() == CoinSide.HEADS)
  {
    ++n_heads;
  }
  else
  {
    ++n_tails;
  }
  println("n_heads: ", n_heads, "n_tails: ", n_tails);
}
```

Vad tror du att den gör? Kan du redan se vilket felmeddelande det blir?

### 35.1. Svar

Det är en slantsingling-simulator!

- `n_heads` och `n_tails` räknar hur många gånger det blev krona
  eller klave. Datatypen för båda är `int`: ett heltal.
  Det stämmer, eftersom vi kan säga 'vi fick krona två gånger',
  men det är konstigt att säga 'vi fick klave en och en halv gång'.
- Funktionen `setup` är tom. Det är okej: vi behöver inte rita något
- `flip_coin` är en funktion som singlar slant
- `CoinSide.HEADS` är ett värde i en uppräkning av myntets sidor.
- `++n_heads` är en förkortning av `n_heads = n_heads + 1`.
  Vi läser `++n_heads` på svenska som 'öka `n_heads` med ett',
  eller bara 'öka `n_heads`'.
- `println` visar sig kunna ta flera argument! Det är bra:
  vi ger bara `println` fyra argument av två olika datatyper här,
  och 'det bara funkar'. `println` är kanon!

## 35.2. En funktion med ett returvärde

Här har vi koden som saknas:

```processing
enum CoinSide { HEADS, TAILS };

CoinSide flip_coin()
{
  if (random(2) < 1.0)
  {
    return CoinSide.HEADS;
  }
  return CoinSide.TAILS;
}
```

Raden `CoinSide flip_coin()` läser man som '`flip_coin` är en funktion
som inte behöver några indata (på grund av `()`)
och som ger ett returvärde av datatypen `CoinSide`'.

Raden `if (random(2) < 1.0)` läses som 'om ett slumpmässigt valt
decimaltal mellan noll och två är mindre än ett, ...'.
I hälften av fallen blir det sant, och då ger funktionen returvärdet krona.
Annars (också i hälften av fallen)
ger funktionen returvärdet klave.

Få koden att funka. Stämmer den?

### 35.2. Svar

Ja, koden stämmer, även om talen inte alltid blir exakt lika.
Det beror på slumpen.
Man kan använda **statistik** för att räkna ut om skillnaderna
beror på slumpen eller inte.
I vårt fall antar vi att datorn är ärlig.

Nu när vi har skapat en funktion med ett returvärde kan vi titta på
hur den ser ut i en teckning, utifrån:

![En funktion utifrån](flip_coin_function_outside.png)

Utifrån är vår funktion bara en låda som producerar returvärden.

Så här mår gubben inne i funktionen:

![En funktion inifrån](flip_coin_function_inside.png)

Gubben tittar inte uppåt längre: det finns inga indataargument här.
Gubben kastar bara ut saker genom utgångshålet längst ner.

## 35.3. Varför koden är så långsam

Kör koden och räkna ut hur snabbt den går.
Hur många mynt kastas varje sekund?
Hur många beräkningar kan en dator göra?
Vad gissar du orsakar skillnaden?

### 35.3. Svar

Du får några tusen myntkast varje minut.
En dator kan göra miljarder beräkningar varje minut.
Skillnaden beror inte på beräkningen:
skillnaden beror på `println`: att skriva ut värden är långsamt.

## 35.4. Att göra koden snabbare

För att göra koden snabbare ska vi skapa en ny funktion som heter
`flip_n_coins`. Den har ett indataargument som heter `n_coin_flips`,
som bestämmer hur många mynt som kastas. Funktionen har en `int`
som returvärde, som anger hur många gånger det blev krona.

Skriv koden för `flip_n_coins`. Du kanske behöver kolla upp igen
hur man använder en `for`-loop.

### 35.4. Svar

Här är en möjlighet:

```processing
int flip_n_coins(final int n_coin_flips)
{
  int n_heads = 0;
  for (int i = 0; i != n_coin_flips; ++i)
  {
    if (flip_coin() == CoinSide.HEADS)
    {
      ++n_heads;
    }
  }
  return n_heads;
}
```

- `int flip_n_coins(final int n_coin_flips)` läser man som:
  '`flip_n_coins` är en funktion som behöver indataargumentet
  `n_coin_flips` och har en `int` som returvärde, där
  `n_coin_flips` är ett heltal som inte kan ändras i funktionen'.
- `int n_heads = 0` skapar en **lokal** variabel som heter
  `n_heads`, som är ett heltal och har startvärdet noll.
- `for (int i = 0; i != n_coin_flips; ++i)` är den mest
  vanliga `for`-loopen som finns. Den läses som: 'räkna upp `i` från noll
  till (men inte med) `n_coin_flips`'. `!=` betyder 'är inte lika med'.

## 35.5. Slutuppgift

Nu ska vi göra klart vår simulering av slantsingling:

- Använd `flip_n_coins` bara en gång, men kasta en miljon mynt
- Visa hur många gånger programmet fick krona och klave, med `println` bara en gång


## 35.6. Bonus

Om du vill se om myntet är ärligt finns statistikkoden här:

```processing
boolean is_coin_fair(final int n_heads, final int n_tails) {
  final int n = n_heads + n_tails;
  final float p_hat = n_heads / (float) n;
  final float se = sqrt(0.25 / n);
  final float z = (p_hat - 0.5) / se;
  
  // Two-tailed p-value using normal approximation
  final float p_value = 2
    * (1 - get_chance_to_find_z_or_less(abs(z)));
  final float alpha_value = 0.05; // Social convention
  return p_value > alpha_value;
}

float get_chance_to_find_z_or_less(float z) {
  return 0.5 * (1 + calculate_error(z / sqrt(2)));
}

float calculate_error(float normalized_z) {
  final float a1 =  0.254829592;
  final float a2 = -0.284496736;
  final float a3 =  1.421413741;
  final float a4 = -1.453152027;
  final float a5 =  1.061405429;
  final float p  =  0.3275911;
  final int sign = (normalized_z < 0) ? -1 : 1;
  final float x = abs(normalized_z);
  final float t = 1.0 / (1.0 + p * x);
  final float y = 1.0 - (((((a5 * t + a4) * t) + a3)
    * t + a2) * t + a1) * t * exp(-x * x);
  return sign * y;
}
```

Kopiera och klistra gärna in den här :-)

