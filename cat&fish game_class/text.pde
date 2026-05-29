String best, cur;

void drawGameOver() {
  textAlign(CENTER, CENTER);

  if (N == Nmax) {
    fill(245, 149, 181, 150);
    rect(width/2 - 160, height/2 - 90, 320, 180, 10);
    fill(255);
    textSize(40);
    text("GAME OVER", width/2, height/2 - 55);
    textSize(20);
    if (bestRecord < 0) {
      best = "---";
    } else {
    best = int(bestRecord) + "." + int(bestRecord * 10) % 10 + int(bestRecord * 100) % 10 + " s";
    }
    cur = int(currentRecord) + "." + int(currentRecord * 10) % 10 + int(currentRecord * 100) % 10 + " s";
    text("Best Score:  " + best, width/2, height/2 - 5);
    text("Score:  " + cur,  width/2, height/2 + 30);
    text("Click to Restart", width/2, height/2 + 65);
  } else {
    fill(245, 149, 181, 150);
    rect(width/2 - 150, height/2 - 60, 300, 120, 10);
    fill(255);
    textSize(40);
    text("Stage Complete !", width/2, height/2 - 10);
    textSize(18);
    text("Click to Move on", width/2, height/2 + 35);
  }
}
