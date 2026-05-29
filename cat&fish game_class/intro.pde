int bubbleCount = 40;
Bubble[] bubbles = new Bubble[bubbleCount];
int frames = 0;

void initIntro() {
  for (int i = 0; i < bubbleCount; i++) {
    bubbles[i] = new Bubble(i);
  }
}

void drawIntro() {
  background(10, 40, 80); 
  frames++;

  noStroke();
  fill(255, 255, 255, 80); 
  for (int i = 0; i < bubbleCount; i++) {
    bubbles[i].display();
    bubbles[i].move(frames);
  }

  float dynamicSize = 70 + sin(frames * 0.04) * 3.5;
  fill(255, 215, 0); 
  textSize(dynamicSize);
  text("HANTURNMANJO", width/2 - 250, height/2 - 20); 

  if ((frames / 30) % 2 == 0) {
    fill(255, 180);
    textSize(22);
    text("PRESS ANY KEY TO START", width/2 - 130, 320);
  }
}

class Bubble {
  float x, y, diameter, speed;
  int index;

  Bubble(int index) {
    this.index = index;
    reset(true);
  }

  void display() {
    ellipse(x, y, diameter, diameter);
  }

  void move(int frameValue) {
    y -= speed; 
    x += sin(frameValue * 0.02 + index) * 0.5; 
    
    if (y < -20) {
      reset(false);
    }
  }

  void reset(boolean startBelowScreen) {
    x = random(width);
    if (startBelowScreen) {
      y = random(height, height + 400); 
    } else {
      y = height + 20;
    }
    diameter = random(5, 15);
    speed = random(1, 3);
  }
}
