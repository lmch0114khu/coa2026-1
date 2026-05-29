int N = 3, Nmax = 10, Ncatch = 0;
Fish[] fishes;
Cat cat;

void initGameVars() {
  fishes = new Fish[Nmax];
}

void playGame() {
  background(161, 216, 255);
  move();
  checkCatch();
  for (int i = 0; i < N; i++) {
    fishes[i].display();
  }
  cat.display();
}

void move() {
  for (int i = 0; i < N; i++) {
    fishes[i].move();
  }
}

void checkCatch() {
  for (int i = 0; i < N; i++) {
    if (fishes[i].catchBy(cat)) {
      Ncatch++;
    }
  }
  fill(0); textSize(20);
  text("Catch: " + Ncatch + "/" + N, width - 80, 40);
  if (Ncatch == N) {
    if (N == Nmax) saveRecord();
    gameState = 3;
  } 
}

void initGame() {
  for (int i = 0; i < N; i++) {
    fishes[i] = new Fish();
  }
  cat = new Cat(width/2, height/2);
  Ncatch = 0;
  startTimer();
}

class Fish {
  float x, y, d, vx, vy;
  boolean alive;

  Fish() {
    x = random(width);
    y = random(height);
    vx = random(2, 4);
    vy = random(2, 4);
    d = random(5, 7);
    alive = true;
  }

  void move() {
    if (alive) {
      x += vx;
      y += vy;
      if (x < 0 || x > width) vx *= -1;
      if (y < 0 || y > height) vy *= -1;
    }
  }

  void display() {
    fill(56, 126, 176);
    if (alive) {
      ellipse(x, y, d*8, d*4); 
      ellipse(x-d*5, y+d, d*4, d*2);
    } else {
      fill(95, 176, 121);
      ellipse(x, y, d*3, d*3);
    }
  }

  boolean catchBy(Cat cat) {
    if (alive && dist(x, y, cat.x, cat.y) < 40) {
      alive = false;
      return true;
    }
    return false;
  }
}
