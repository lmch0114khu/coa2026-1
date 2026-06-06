class Cat {
  float x, y;

  Cat(float x, float y) {
    this.x = x;
    this.y = y;
  }

  void moveTo(float x, float y) {
    this.x = x;
    this.y = y;
  }

  void display() {
    stroke(0); 
    strokeWeight(2);
   
    fill(40, 110, 190, 150);
    ellipse(x, y + 20, 120, 20);
    
    
    fill(245, 180, 110);
    ellipse(x, y, 60, 50); 
    triangle(x-25, y-15, x-15, y-40, x-5, y-15); 
    triangle(x+25, y-15, x+15, y-40, x+5, y-15); 

    
    
    fill(230, 90, 80);
    rect(x - 20, y + 10, 40, 5, 2);
  }
}
