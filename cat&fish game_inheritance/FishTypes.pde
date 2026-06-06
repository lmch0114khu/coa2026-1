class NormalFish extends Fish {
  NormalFish(float x, float y) {
    super(x, y);
    vx = random(2, 4);
    vy = random(2, 4);
  }
}

class FastFish extends Fish {
  FastFish(float x, float y) {
    super(x, y);
    d  = random(3, 5);
    vx = random(5, 7);
    vy = random(5, 7);
  }

  void show() {
    drawBody();
    if (alive) {
      fill(224, 75, 74);
      ellipse(x, y, d*2, d*2);
    }
  }
}

class ZigzagFish extends Fish {
  float t = 0;

  ZigzagFish(float x, float y) {
    super(x, y);
    vx = random(2, 3);
    vy = 0;
  }

  void move() {
    if (!alive) return;
    x += vx;
    y += sin(t) * 3;
    t += 0.2;
    if (x < 0 || x > width) vx *= -1;
  }

  void show() {
    drawBody();
    if (alive) {
      fill(150, 90, 200);
      arc(x, y - d, d*3, d*2, PI, TWO_PI);
    }
  }
}
