int selectedCharacter = 0;
String[] characterNames = {"CAT", "BOK", "BEAR", "KIM", "MIN"};

void drawCharacterSelect() {
  background(240);
  textAlign(CENTER, CENTER);
  textSize(38);
  fill(0);
  text("CHOOSE CHARACTER", width/2, 55);

  for (int i = 0; i < characterNames.length; i++) {
    float cardX = 80 + i * 130;
    boolean selected = i == selectedCharacter;

    stroke(selected ? color(50, 120, 230) : color(170));
    strokeWeight(selected ? 4 : 2);
    fill(selected ? color(225, 240, 255) : color(255));
    rect(cardX - 50, 95, 100, 145, 10);

    pushStyle();
    Cat preview = createCatByIndex(i, cardX, 155);
    preview.display();
    popStyle();

    fill(0);
    textSize(18);
    text(characterNames[i], cardX, 220);
  }

  noStroke();
  fill(0, 255, 255);
  rect(width/2 - 100, 300, 200, 60, 10);
  fill(0);
  textSize(30);
  text("START", width/2, 330);
}

boolean selectCharacterAt(float mx, float my) {
  for (int i = 0; i < characterNames.length; i++) {
    float cardX = 80 + i * 130;
    if (mx > cardX - 50 && mx < cardX + 50 && my > 95 && my < 240) {
      selectedCharacter = i;
      return true;
    }
  }
  return false;
}

boolean isCharacterStartButton(float mx, float my) {
  return mx > width/2 - 100 && mx < width/2 + 100 && my > 300 && my < 360;
}

Cat createSelectedCat(float x, float y) {
  return createCatByIndex(selectedCharacter, x, y);
}

Cat createCatByIndex(int index, float x, float y) {
  if (index == 1) return new BokCat(x, y);
  if (index == 2) return new BearCat(x, y);
  if (index == 3) return new KimCat(x, y);
  if (index == 4) return new MinCat(x, y);
  return new Cat(x, y);
}
