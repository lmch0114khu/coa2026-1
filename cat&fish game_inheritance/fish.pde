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
    fishes[i].show();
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
    gameState = 4;
  }
}

void initGame() {
  for (int i = 0; i < N; i++) {
    float r = random(1);
    if      (r < 0.5) fishes[i] = new NormalFish(random(width), random(height));
    else if (r < 0.8) fishes[i] = new FastFish (random(width), random(height));
    else              fishes[i] = new ZigzagFish(random(width), random(height));
  }
  cat = createSelectedCat(width/2, height/2);
  Ncatch = 0;
  startTimer();
}

class Fish {
  float x, y, d, vx, vy;
  boolean alive = true;

  Fish() { }
  Fish(float x, float y) {
    this.x = x;
    this.y = y;
    this.d = random(5, 7);
  }

  void move() {
    if (!alive) return;
    x += vx;  y += vy;
    if (x < 0 || x > width)  vx *= -1;
    if (y < 0 || y > height) vy *= -1;
  }

  void drawBody() {
    if (alive) {
      fill(56, 126, 176);
      ellipse(x, y, d*8, d*4);
      ellipse(x - d*5, y + d, d*4, d*2);
    } else {
      fill(95, 176, 121);
      ellipse(x, y, d*3, d*3);
    }
  }

  void show() {
    drawBody();
  }

  boolean catchBy(Cat cat) {
    if (alive && dist(x, y, cat.x, cat.y) < 40) {
      alive = false;
      return true;
    }
    return false;
  }
}
