void keyPressed() {
  if (gameState == 0) gameState = 1; 
}

void mousePressed() {
  if (gameState == 1) {
    if (mouseX > width - 120 && mouseX < width - 20 && mouseY > 20 && mouseY < 60) {
      showText = !showText;
    }
    else if (mouseX > width/2 - 100 && mouseX < width/2 + 100 && mouseY > 300 && mouseY < 360) {
      initGame();
      gameState = 2;
    }
  } else if (gameState == 3) {
    N = min(N + 1, Nmax);
    initGame();
    gameState = 2;
  }
}

void mouseDragged() {
  if (gameState == 2) {
    cat.moveTo(mouseX, mouseY);
  }
}
