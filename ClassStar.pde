class Star {
  float r; 
  float b; 
  float g; 
  int x;
  int y;
    
  Star(int y) {
    r = floor(random(255));
    x = floor(random(width));
    this.y = y;
  }
  
  void create_star() {
    pushMatrix();
    strokeWeight(1);
    
    if (r > 200) {
      fill(255);
      stroke(#A57F00);
      translate(x, y);
      rect(-2.5,-7.5,5,5);
      rect(-7.5,-2.5,5,5);
      rect(-2.5,2.5,5,5);
      rect(2.5,-2.5,5,5);
      fill(150);
      rect(-2.5,-2.5,5,5);
      y += 4;
    }
    
    if ((r <= 200) && (r > 130)) {
      fill(200);
      stroke(#A59500);
      translate(x, y);
      rotate(PI/4);
      rect(-2,-2,4,4);
      rect(-2,-6,4,4);
      rect(-6,-2,4,4);
      rect(-2,2,4,4);
      rect(2,-2,4,4);
      y += 3;
    }
    
    if (r <= 130) {
      fill(200);
      //stroke(#937601);
      noStroke();
      translate(x, y);
      //rotate(PI/4);
      rect(-1.5,-4.5,3,3);
      rect(-4.5,-1.5,3,3);
      rect(-1.5,1.5,3,3);
      rect(1.5,-1.5,3,3);
      fill(150);
      rect(-1.5,-1.5,3,3);
      y += 2;
    }
    
    if (y >= height) {
      y = 0;
      x = floor(random(width));
    }
    popMatrix();
  }
  
}
