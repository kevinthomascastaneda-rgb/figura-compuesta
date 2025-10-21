class Figuras {
  float x;
  float y;
  float r;
  color colorRelleno;

  Figuras(float x_, float y_, float r_, color relleno) {
    this.x = x_;
    this.y = y_;
    this.r = r_;
    this.colorRelleno = relleno;
  }

  void dibujar() {
    fill(this.colorRelleno);
    circle(x, y, 2 * r);
  }
}
