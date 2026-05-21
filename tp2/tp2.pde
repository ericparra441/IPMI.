PImage miImagen;
PImage yfkImg;
PImage yungbeefImg;
PImage kaydyyImg;
PImage khaledImg;
PFont miFuente;
int pantalla = 0;
int tiempoInicio;
float opacidad = 0;
void setup() {

  size(640, 480);
  yfkImg = loadImage("integran.jpg"); //integrantes lmda
  miImagen = loadImage("lmda.JPG"); //logo lmda
  yungbeefImg = loadImage("yungbeef.jpg"); //foto de yung beef
  kaydyyImg = loadImage("kaydy-2.jpg"); //kaydy cain foto
  khaledImg = loadImage("khaled.jpg"); //foto de khaled

  miFuente = loadFont("CooperBlack-48.vlw");
}
void draw() {
  if (pantalla == 0) {
    
    background(#F5022F);
    textFont(miFuente);
    imageMode(CENTER);
    image(miImagen, 320, 240, 240, 320);
    fill(255);
    rect(198, 415, 245, 40);
    fill(0);
    textSize(24);
    text("COMENZAR", 324, 443);
    textAlign(CENTER);
    {
      fill(#F6FF00);
      textSize(29);
      text("La Mafia Del Amor", 320, 68);
    }
  }
  else if (pantalla == 1) {
    
    
    background(#F5022F);
    imageMode(CENTER);
    image(yfkImg, 320, 180, 400, 250);
    fill(255);
    rect(0, 350, 650, 70);
    fill(0);
    textSize(18);
    dibujarTextoConFade();
  

  if (millis() - tiempoInicio > 5000) {
    pantalla = 2;
    opacidad= 0;
    }
  }
 else if (pantalla == 2) {//yung beef
              
  background (#F5022F);
  imageMode(CENTER);
  image(yungbeefImg, 320, 180, 400, 250);
  fill(255);
  textSize(24);
  text("Yung Beef", 80, 40);
  fill(255);
  rect(0, 335, 648, 100);

  textSize(18);
  fill(0);
  
  dibujarTextoConFade();
  

  if (millis() - tiempoInicio > 10000) {
    pantalla = 3;
    opacidad= 0;
  }
} else if (pantalla == 3) { //kaydy cain

  background(#F5022F);
  imageMode(CENTER);
  image(kaydyyImg, 320, 180, 400, 250);
  fill(255);
  textSize(24);
  text("Kaydy Cain", 80, 40);
  fill(255);
  rect(0, 335, 648, 100);
  textSize(18);
   dibujarTextoConFade();
  
  if (millis() - tiempoInicio > 17000) {
    pantalla = 4;
    opacidad= 0;
  }
} else if (pantalla == 4) { //khaled

  background(#F5022F);
  imageMode(CENTER);
  image(khaledImg, 320, 180, 400, 250);
  fill(255);
  textSize(24);
  text("Khaled", 80, 40);
  fill(255);
  rect(0, 335, 648, 85);
  textSize(18);
  fill(0);
   
  fill(255);
  rect(190, 435, 200, 40);
  dibujarTextoConFade();

  fill(#0F0A0B);
  textSize(18);
  text("REINICIAR", 290, 464);
  
  

}
}


void mousePressed() {
  println("coordenadas: X = " + mouseX + ",  Y = " + mouseY);
  if (pantalla == 0) {
    opacidad= 0;
    if (mouseX > 198 && mouseX < 443 && mouseY > 415 && mouseY < 455) {
      pantalla = 1;
      tiempoInicio = millis();
    }
  }

  if (pantalla == 4) {
    if (mouseX > 190 && mouseX < 390 && mouseY > 435 && mouseY < 475) {
      pantalla = 0;
      
    }
  }
}
void dibujarTextoConFade() {
   if (pantalla == 1) {
  fill(0, opacidad);

  text("\"La mafia del amor\"es un grupo de reggaeton español conformado por 3 integrantes, este grupo se formo en 2013, teniendo una estetica underground.", 50, 363, 549, 80);
 if (opacidad < 255) {
    opacidad = opacidad + 4;  
}
  }
 

  else if (pantalla == 2){
  fill(0, opacidad);
  text("Fernando Galvez Gomez, conocido como Yung beef es un rapero y productor español,nació en Granada, España, en 1990, se lo conoce como el pionero del rap de habla hispana.,tambien creo su propio sello discografico", 50, 350, 540, 80);
  if (opacidad < 255) {
    opacidad = opacidad + 4;   
    }
    }
    else if (pantalla == 3 ){
      fill(0, opacidad);
  text("Daniel Gomez Carrero, mejor conocido como kaydy cain, es un rapero y reggaetonero español, nació el 12 de febrero de 1990 en Carabanchel, Madrid, y sus inicios se dieron apartir de Corredores De Bloque", 50, 350, 540, 80);
           if (opacidad < 255) {
    opacidad = opacidad + 4; 
}
}
      else if(pantalla == 4){
                 fill(0,opacidad);
  text("Jalid Rodriguez Saoud, mejor conocido como Khaled, es un rapero español nacido en el barrio del Albaicín, España. Es hijo de padre onubense y madre marroquí. su comienzos empezaron en Kefta Boyz", 50, 350, 540, 80);
    if (opacidad < 255){
      opacidad = opacidad + 4 ;
 }
   }
  
  }
              
