class FiguraCompuesta {
  Pelota centro;
  Cuadrado[] cuadrados = new Cuadrado[4];
  float angulo = 0;   
  float distancia;    

  FiguraCompuesta(float x_, float y_, float r_, color rellenoCentro, color rellenoCuadrados) {
    centro = new Pelota(x_, y_, r_, rellenoCentro);
    distancia = r_ * 2;

    for (int i = 0; i < cuadrados.length; i++) {
      cuadrados[i] = new Cuadrado(0, 0, r_ * 0.8, rellenoCuadrados);
    }
  }

  void rotarDerecha(float velocidad) {
    angulo += velocidad;
  }

  void dibujar() {
    pushMatrix();
    translate(centro.x, centro.y);
    rotate(angulo);
    cuadrados[0].x = -distancia;
    cuadrados[0].y = -distancia;
    cuadrados[1].x =  distancia;
    cuadrados[1].y = -distancia;
    cuadrados[2].x = -distancia;
    cuadrados[2].y =  distancia;
    cuadrados[3].x =  distancia;
    cuadrados[3].y =  distancia;

    for (Cuadrado c : cuadrados) {
      c.dibujar();
    }

    popMatrix();
    centro.dibujar();
  }
}
