class ProtagLaser {
  float r,g,b, lx,ly;
  int turret;
  
  ProtagLaser() {
    
  }
  
  void fire_laser(float lx, float ly) {
    this.lx = lx;
    this.ly = ly;
    this.turret = int(random(4));
  }
  
  void laser_shoot() {
    float r = random(255);
    float g = random(255);
    float b = random(255);
    stroke(255,0,0);
    strokeWeight(.4);

    pushMatrix();
    translate(lx,ly);

    if (turret == 0){
      fill(r,g,b);
      ellipse(37,5,2,20);
    }
    
    if (turret == 1) {
      fill(g,b,r);
      ellipse(23.5,-10,2,20);
    }
    
    if (turret == 2) {
      fill(b,r,g);
      ellipse(-17,-10,2,20);
    }
    
    if (turret == 3) {
      fill(g,r,b);
      ellipse(-33,5,2,20);
    }
    
    ly -= 6;
    popMatrix();
    strokeWeight(1);
    
  }
  
  void return_laser() {
    ly = 750;
    lx = -500;
  }
  
}
