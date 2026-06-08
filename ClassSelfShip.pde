class Self {
  float x, y;
  float uG, lG;
  boolean shotsFired;
  
  Self() {

  }
  
  void create_self(float x, float y, boolean shotsFired) {
    noCursor();
    uG = floor(random(-30,-20));
    lG = floor(random(0,10));
    
    pushMatrix();
    translate(x,y);
    scale(.5);
    noStroke();
    fill(255,0,0);
    rect(0,0,10,20);
    rect(-10,10,10,20);
    rect(10,10,10,20);
    rect(-20,40,10,30);
    rect(20,40,10,30);
    rect(-30,50,10,20);
    rect(30,50,10,20);
    
    fill(0,0,255);
    rect(-30,0,10,10);
    rect(30,0,10,10);
    rect(-40,10,10,10);
    rect(40,10,10,10);
    
    fill(150);
    rect(0,-70,10,70);
    rect(-10,-50,10,60);
    rect(10,-50,10,60);
    rect(-40,-10,10,20);
    rect(-20,-10,10,50);
    rect(20,-10,10,50);
    rect(40,-10,10,20);
    rect(-30,10,10,40);
    rect(30,10,10,40);
    rect(-70,20,10,60);
    rect(-40,20,10,30);
    rect(0,20,10,60);
    rect(40,20,10,30);
    rect(70,20,10,60);
    rect(-50,30,10,30);
    rect(-10,30,10,30);
    rect(10,30,10,30);
    rect(50,30,10,30);
    rect(-60,40,10,30);
    rect(60,40,10,30);
    popMatrix();
    
    pushMatrix(); 
    fill(255,0,0);
    if (shotsFired == true) {
      translate(x,y);
      scale(.5);
      rect(-40,uG,10,20);
      rect(40,uG,10,20);
      rect(-70,lG,10,20);
      rect(70,lG,10,20);
    } else {
      translate(x,y);
      scale(.5);
      rect(-40,-30,10,20);
      rect(40,-30,10,20);
      rect(-70,0,10,20);
      rect(70,0,10,20);
    }
    popMatrix();
  }
}
