int gameState = 0; 

void setup() {
  size(700, 400); 
  initIntro();    
  initGameVars(); 
  initGame();     
  noStroke();
}

void draw() {
  if (gameState == 0) {
    drawIntro();      
  } else if (gameState == 1) {
    drawInstruction(); 
  } else if (gameState == 2) {
    drawCharacterSelect();        
  } else if (gameState == 3) {
    playGame();        
  } else if (gameState == 4) {
    drawGameOver();    
  }
}
