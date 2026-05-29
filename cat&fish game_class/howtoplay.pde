boolean showText = true;

void drawInstruction() {
  background(240);
  
  fill(200);
  rect(width - 120, 20, 100, 40);
  fill(0); textSize(20); textAlign(CENTER, CENTER);
  if (showText) text("PIC", width - 70, 40);
  else text("ENG", width - 70, 40);

  textSize(40);
  text("HOW TO PLAY", width/2, 80);

  if (showText) {
    textAlign(LEFT, CENTER); textSize(22);
    text("1. Move the mouse to control the cat.", 100, 160);
    text("2. Chase the moving fish.", 100, 210);
    text("3. Try to break your Best Record after Stage 10.", 100, 260);
  } else {
    miniCat(width/2 - 50, 200);
    text("-->", width/2, 200);
    miniFish(width/2 + 50, 200, 5, true);
  }

  fill(0, 255, 255);
  textAlign(CENTER, CENTER);
  rect(width/2 - 100, 300, 200, 60, 10);
  fill(0); textSize(30);
  text("START", width/2, 330);
}

void miniCat(float x, float y) {
  fill(245, 180, 110); ellipse(x, y, 40, 35);
  fill(0); circle(x-8, y, 4); circle(x+8, y, 4);
}

void miniFish(float x, float y, float d, boolean alive) {
  fill(56, 126, 176); ellipse(x, y, d*4, d*2.5);
}
