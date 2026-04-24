// Jack Feller
// April 2026
// Memory imitation

float w = 0;
float b = 0;

color Deeptwilight = #03045E;
color Frenchblue = #023E8A;
color Tealblue = #0077B6;
color Bluegreen = #0096C7;
color Turquoisesurf = #00B4D8;
color Skyaqua = #48CAE4;
color Frostedblue = #90E0EF;
color Lightcyan = #CAF0F8;

void setup() {
  size(600, 600, P2D);
  w = 0;
  b = 0;
}

void draw() {
  println(mouseX, mouseY);
  background(Lightcyan);
  
  
  
  
}

void wave(int x, int y, float timer, color c, float amp, float freq) {
  pushMatrix();
  translate(x, y);
  
  noStroke();
  fill(Skyaqua);
  
    int spacing = 55;
  int count = width / spacing + 2;

  for (int i = 0; i < count; i++) {
    float baseX = i * spacing - (timer * 40) % spacing;

    // Tip bobs up/down with sin unique offset per triangle
    float tipY = -amp + sin(timer + i * freq * 10) * (amp * 0.5);

    // Ocean-coloured wave body
    fill(c);
    triangle(
      baseX,          0,
      baseX + spacing/2, tipY,
      baseX + spacing, 0
  
  
  popMatrix();
}

void beach(int x, int y, float b) {
  pushMatrix();
  
  
  
  popMatrix();
}
