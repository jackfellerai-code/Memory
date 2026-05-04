// Jack Feller
// April 2026
// Memory imitation
float c = 200;
float a = 200;

float w = 0;
float b = 0;
//beach
color Golden = #e0b000;
//Ocean colors
color Deeptwilight = #03045E;
color Frenchblue = #023E8A;
color Tealblue = #0077B6;
color Bluegreen = #0096C7;
color Turquoisesurf = #00B4D8;
color Skyaqua = #48CAE4;
color Frostedblue = #90E0EF;
color Lightcyan = #CAF0F8;
//sunset colors
color Inkblack = #03071E;
color Night = #370617;
color Blackcherry = #6A040F;
color Ox = #9D0208;
color Brick = #D00000;
color Redo = #DC2F02;
color Cay = #E85D04;
color Deep = #F48C06;
color Orange = #FAA307;
color Amber = #FFBA08;
color Gold = #ffd000;


void setup() {
  size(600, 600, P2D);
  w = 0;
  b = 0;
  c = 1;
}

void draw() {
  println(mouseX, mouseY);
  background(Golden);

  
  sunset(0, 0);
  
  fill(255);
  quad(0, 300, 600, 300, 600, 465, 0, 465);
  wave(0, 330, w, Tealblue, 14, 0.020);
  wave(0, 360, w + 1.2, Bluegreen, 18, 0.018);
  wave(0, 395, w + 2.5, Turquoisesurf, 22, 0.015);
  wave(0, 430, w + 0.7, Skyaqua, 26, 0.013);
  wave(0, 465, w + 0.5, Frostedblue, 30, 0.011);

  c = c + 1.5;
  if (c > width + 150) c = -150;

  cloud(150, 150, c, false);
  cloud(75, 200, c, false);
  cloud(40, 225, c, false);

  a = a + 0.5;
  if (a > width + 50) a = -50;
  cloud(0, 20, a, false);
  cloud(0, 60, a, false);
  //cloud(0, 530, a, true);
  //cloud(0, 580, a, true);

  w += 0.045;
}

color[] colors = {Inkblack, Night, Blackcherry, Ox, Brick, Redo, Cay, Deep, Orange, Amber, Gold };

//

void sunset(int a, int b) {
  pushMatrix();
  //int d = 600;


  int i = 0;
  for (int y = 0; y <= 300; y += 30) {

    //if (i < 10)
    fill(colors[i]);
    rect(0, y, width, 30);
    i=i+1;
    fill(Gold);
    circle(300, 300, 215);
    //d = d - 30;
  }



  //fill(


  popMatrix();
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

    float tipY = -amp + sin(timer + i * freq * 10) * (amp * 0.5);

    fill(c);
    triangle(
      baseX, 0,
      baseX + spacing/2, tipY,
      baseX + spacing, 0);
  }
  popMatrix();
}

void cloud(int x, int y, float c, boolean shadow) {
  pushMatrix();
  translate(x+c, y);
  if (shadow) {
    fill(0, 0, 0, 60);  // dark semi-transparent shadow colour
  } else {
    fill(255);
  }
  noStroke();
  circle(0, 0, 60);
  circle(10, 20, 60);
  circle(10, -25, 60);
  circle(25, 0, 60);
  circle(45, -35, 60);
  circle(80, -7, 60);
  circle(45, 35, 60);
  circle(70, 10, 60);
  popMatrix();
}

void beach(int x, int y, float b) {
  pushMatrix();



  popMatrix();
  {
  }
}


//color Inkblack = #03071E;
//color Night = #370617;
//color Blackcherry = #6A040F;
//color Ox = #9D0208;
//color Brick = #D00000;
//color Redo = #DC2F02;
//color Cay = #E85D04;
//color Deep = #F48C06;
//color Orange = #FAA307;
//color Amber = #FFBA08;

//color[] colors = {Inkblack, Night, Blackcherry, Ox, Brick, Redo, Cay, Deep, Orange, Amber };

////

//void sunset(int x, int y) {
//  pushMatrix();
//  int d = 600;
//  for (int i = 0; i < 10; i = i + 1) {
//     fill(colors[i]);
//     rect(300, 300, d);
//     d = d - 30;
//  }

////fill(


//  popMatrix();
//}
