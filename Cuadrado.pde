class Cuadrado extends Figuras {
  Cuadrado(float x_, float y_, float r_, color relleno) {
    super(x_, y_, r_, relleno);
  }

  void dibujar() {
    rectMode(CENTER);
    fill(this.colorRelleno);
    rect(x, y, 2 * r, 2 * r);
  }
}
