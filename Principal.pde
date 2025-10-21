FiguraCompuesta figura;

void setup() {
  size(400, 400);
  figura = new FiguraCompuesta(width/2, height/2, 40, color(255, 150, 0), color(0, 150, 255));
}

void draw() {
  background(255);
  figura.rotarDerecha(0.02); 
  figura.dibujar();
}
