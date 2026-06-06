class BokCat extends Cat {
  BokCat(float x, float y) {
    super(x, y);
  }

  void display() {
    pushStyle();
    drawBokCharacter(x, y, 2.2);
    popStyle();
  }
}

class BearCat extends Cat {
  BearCat(float x, float y) {
    super(x, y);
  }

  void display() {
    pushStyle();
    drawBearCharacter(x, y, 0.35, 1);
    popStyle();
  }
}

class KimCat extends Cat {
  KimCat(float x, float y) {
    super(x, y);
  }

  void display() {
    pushStyle();
    drawKimCharacter(x, y, 0.6);
    popStyle();
  }
}

class MinCat extends Cat {
  MinCat(float x, float y) {
    super(x, y);
  }

  void display() {
    pushStyle();
    drawMinCharacter(x, y, 2.3);
    popStyle();
  }
}

void drawBokCharacter(float cx, float cy, float d) {
  float x1 = cx - 16*d;
  float y1 = cy - 10*d;
  noStroke();
  fill(255, 185, 239);
  ellipse(x1 + 29*d, y1 + 11*d, 5*d, 2*d);
  ellipse(x1 + 29*d, y1 + 10*d, 5*d, 2*d);
  fill(148);
  square(x1, y1, 20*d);
  circle(x1 + 20*d, y1 + 10*d, 20*d);
  triangle(x1 + 2*d, y1 - 7*d, x1 + 2*d, y1 + 27*d, x1 + 25*d, y1 + 10*d);
  fill(225);
  circle(x1 + 24*d, y1 + 5*d, 3*d);
  fill(0);
  circle(x1 + 24*d, y1 + 5*d, 2*d);
}

void drawBearCharacter(float x, float y, float s, float c) {
  noStroke();
  fill(0*c);
  ellipse(x - 65*s, y - 70*s, 80*s, 80*s);
  ellipse(x + 65*s, y - 70*s, 80*s, 80*s);
  fill(139*c, 87*c, 42*c);
  ellipse(x - 65*s, y - 70*s, 70*s, 70*s);
  ellipse(x + 65*s, y - 70*s, 70*s, 70*s);
  fill(101*c, 60*c, 24*c);
  ellipse(x - 65*s, y - 70*s, 40*s, 40*s);
  ellipse(x + 65*s, y - 70*s, 40*s, 40*s);
  fill(0*c);
  ellipse(x, y, 205*s, 165*s);
  fill(139*c, 87*c, 42*c);
  ellipse(x, y, 195*s, 155*s);
  fill(246*c, 204*c, 208*c);
  ellipse(x - 70*s, y + 10*s, 35*s, 22.5*s);
  ellipse(x + 70*s, y + 10*s, 35*s, 22.5*s);
  fill(0*c);
  ellipse(x - 40*s, y - 12.5*s, 17.5*s, 17.5*s);
  ellipse(x + 40*s, y - 12.5*s, 17.5*s, 17.5*s);
  fill(255*c);
  ellipse(x - 37.5*s, y - 15*s, 5*s, 5*s);
  ellipse(x + 42.5*s, y - 15*s, 5*s, 5*s);
  fill(243*c, 209*c, 175*c);
  ellipse(x, y + 30*s, 90*s, 75*s);
  fill(0*c);
  ellipse(x, y + 12.5*s, 20*s, 15*s);
  stroke(0);
  strokeWeight(2.5*s);
  fill(255*c, 255*c, 255*c, 0);
  line(x, y + 10*s, x, y + 32*s);
  arc(x - 8*s, y + 32*s, 16*s, 12*s, 0, PI);
  arc(x + 8*s, y + 32*s, 16*s, 12*s, 0, PI);
}

void drawKimCharacter(float x, float y, float s) {
  pushMatrix();
  translate(x - 30*s, y - 40*s);
  scale(s);
  fill(252, 246, 151);
  stroke(0);
  strokeWeight(2);
  rect(-30, 0, 20, 10);
  line(-10, 0, -10, 50);
  rect(70, -10, 20, 10);
  rect(10, 0, 80, 60);
  rect(-10, 50, 20, 10);
  rect(40, 60, 20, 10);
  rect(10, 70, 80, 20);
  fill(0);
  circle(30, 30, 18);
  circle(70, 30, 18);
  fill(225);
  circle(30, 30, 10);
  circle(70, 30, 10);
  fill(214, 107, 107);
  arc(50, 50, 20, 10, 0, PI);
  popMatrix();
}

void drawMinCharacter(float x, float y, float d) {
  noStroke();
  fill(255, 230, 170);
  ellipse(x, y, 26*d, 26*d);
  fill(240, 190, 80);
  ellipse(x - 6*d, y - 12*d, 7*d, 5*d);
  ellipse(x, y - 14*d, 8*d, 6*d);
  ellipse(x + 6*d, y - 12*d, 7*d, 5*d);
  noFill();
  stroke(220, 0, 0);
  strokeWeight(1*d);
  rect(x - 10*d, y - 3*d, 8*d, 6*d);
  rect(x + 2*d, y - 3*d, 8*d, 6*d);
  line(x - 2*d, y, x + 2*d, y);
  noStroke();
  fill(40);
  rect(x - 8*d, y - 1*d, 3*d, 2*d);
  rect(x + 5*d, y - 1*d, 3*d, 2*d);
  stroke(40);
  strokeWeight(1);
  line(x - 2*d, y + 7*d, x + 2*d, y + 7*d);
}
