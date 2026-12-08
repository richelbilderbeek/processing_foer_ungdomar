# 3D-lektion 4: ljussättning

Under den här lektionen ska vi belysa en 3D-boll.

\pagebreak

## 3D 4: uppgift 1

Skriv av den här koden:

```processing
float ljus_rikting_x = 1;

void setup() 
{
  size(300, 200, P3D);
  noStroke();
}

void draw() 
{
  background(255, 255, 255);
  directionalLight(255, 255, 255, ljus_rikting_x, 0, 0);
  translate(width / 2, height / 2, 0);
  sphere(50);
}
```

Vad ser du?

\pagebreak

## 3D 4: lösning 1

![3D 4: lösning 1](3D4_1.png)

Du ser en boll som är belyst med vitt ljus.

\pagebreak

## 3D 4: uppgift 2

* Se till att `ljus_riktning_x` kan bli lägre och högre, med tangenterna `w` och `s`

Obs: bara tre lägen är möjliga!

![3D 4: uppgift 2](3D4_2.png)

\pagebreak

## 3D 4: lösning 2

```processing
float ljus_rikting_x = 1;

void setup() 
{
  size(300, 200, P3D);
  noStroke();
}

void draw() 
{
  background(255, 255, 255);
  directionalLight(255, 255, 255, ljus_rikting_x, 0, 0);
  translate(width / 2, height / 2, 0);
  sphere(50);
  if (keyPressed)
  {
    if (key == 'a') ljus_rikting_x = ljus_rikting_x - 1;  
    if (key == 'd') ljus_rikting_x = ljus_rikting_x + 1;  
  }
}
```

\pagebreak

## 3D 4: uppgift 3

* Ställ in ljusets y-riktning på ett.
* Gör färgen ljusröd

Obs: bara fem lägen är möjliga!

![3D 4: uppgift 3](3D4_3.png)

\pagebreak

## 3D 4: lösning 3

```processing
float ljus_rikting_x = 1;

void setup() 
{
  size(300, 200, P3D);
  noStroke();
}

void draw() 
{
  background(255, 255, 255);
  directionalLight(255, 0, 0, ljus_rikting_x, 1, 0);
  translate(width / 2, height / 2, 0);
  sphere(50);
  if (keyPressed)
  {
    if (key == 'a') ljus_rikting_x = ljus_rikting_x - 1;  
    if (key == 'd') ljus_rikting_x = ljus_rikting_x + 1;  
  }
}
```


\pagebreak

## 3D 4: Slutuppgift

* Skapa en ny variabel, t.ex. `ljus_riktning_y`, med startvärdet noll
* Se till att `ljus_riktning_y` kan bli lägre och högre, med tangenterna `w` och `s`
* Gör ljusets färg grön

Nu kan ljuset rotera fint.

![3D 4: slutuppgift](3D4_slutuppgift.png)
