class Enemy {
  int lite = 0;
  int movement;
  color gr = color (0,255,0);
  color yell = color (#DFFF15);
  float lastTimeBlink = 0;
  float waitTimeBlink = 500;
  float ex,ey,newX;
  int enemyLife = 10;
  float enemyTime;
  int  enemyDeathAni = millis();
  
  Enemy(int movement) {
    this.movement = movement; 
    ex = width + 500;
    ey = -50;
  }
  
  void create_enemy() {
    if (ex >= width || ex <= 0) {
      ex = random(50,width-50);
      newX = ex;
      ey = -50;
      enemyTime = 0;
    }
  }
  
  void move_enemy() {
    if (ex > 0 && ex < width) {
      if (movement == 0) {
        ex = lerp(newX-25,newX+25, .5 * (sin(enemyTime) + .99));
      }
      
      if (lite == 0 && millis() - lastTimeBlink > waitTimeBlink) {
        gr = color (0,255,0);
        yell = color (#DFFF15);
        lastTimeBlink = millis();
        lite = 1;
      } 
      if (lite == 1 && millis() - lastTimeBlink > waitTimeBlink){
        gr = color (#DFFF15);
        yell = color (0,255,0);
        lastTimeBlink = millis();
        lite = 0;
      }
      pushMatrix();
      translate(ex,ey);
      scale(.4);
      noStroke();
      
      fill(0);
      rect(-20,-40,40,10);
      rect(-40,-30,20,10);
      rect(20,-30,20,10);
      rect(-50,-20,10,10);
      rect(40,-20,10,10);
      rect(-60,-10,10,20);
      rect(50,-10,10,20);
      rect(-70,10,10,30);
      rect(60,10,10,30);
      rect(-90,40,20,10);
      rect(70,30,10,10);
      rect(80,40,10,10);
      rect(-100,50,10,10);
      rect(90,50,10,10);
      rect(-110,60,10,20);
      rect(100,60,10,10);
      rect(-100,70,10,10);
      rect(90,70,10,10);
      rect(-90,80,20,10);
      rect(70,80,20,10);
      rect(-70,90,40,10);
      rect(30,90,40,10);
      rect(-30,100,60,10);
      
      fill(255);
      rect(0,0,20,10);
      rect(10,-10,10,10);
      
      fill(#0F02D3);
      rect(-20,-30,20,10);
      rect(-40,-20,30,10);
      rect(-50,-10,30,10);
      rect(-50,0,20,10);
      rect(-60,10,20,30);
      
      fill(#0DF5FF);
      rect(0,-30,20,10);
      rect(10,-20,30,10);
      rect(20,-10,30,10);
      rect(30,0,20,10);
      rect(40,10,20,30);
      
      fill(#009BE5);
      rect(-10,-20,20,20);
      rect(-20,-10,10,50);
      rect(-30,0,10,40);
      rect(-40,10,10,30);
      rect(-10,0,10,40);
      rect(0,10,40,30);
      rect(20,0,10,10);
      
      fill(100);
      rect(-70,40,10,10);
      rect(-90,50,20,10);
      rect(-100,60,10,10);
      rect(-90,70,20,10);
      rect(-70,80,20,10);
      
      fill(200);
      rect(60,40,20,10);
      rect(70,50,20,10);
      rect(80,60,10,10);
      
      fill(150);
      rect(-60,40,120,10);
      rect(-70,50,140,10);
      rect(-70,70,160,10);
      rect(-50,80,120,10);
      rect(-30,90,60,10);
      rect(-80,60,160,10);
      
      stroke(0);
      strokeWeight(.5);
      fill(gr);
      rect(-60,60,10,10);
      rect(0,60,10,10);
      rect(60,60,10,10);
      
      fill(yell);
      rect(-90,60,10,10);
      rect(-30,60,10,10);
      rect(30,60,10,10);
      rect(90,60,10,10);
      
      ey += .5;
      popMatrix();
      
      enemyTime += .05;
    }
  }
  
  void return_enemy(boolean isDead) {
    if (isDead == true) {
      enemyDeathAni = millis();
      enemyLife -= 1;
      isDead = false;
    }
    if (enemyLife <= 0 && isDead == false) {
      
      pushMatrix();
      translate(ex,ey);
      scale(.4);
      noStroke();
      
      fill(155,0,0);
      rect(-20,-40,40,10);
      rect(-40,-30,20,10);
      rect(20,-30,20,10);
      rect(-50,-20,10,10);
      rect(40,-20,10,10);
      rect(-60,-10,10,20);
      rect(50,-10,10,20);
      rect(-70,10,10,30);
      rect(60,10,10,30);
      rect(-90,40,20,10);
      rect(70,30,10,10);
      rect(80,40,10,10);
      rect(-100,50,10,10);
      rect(90,50,10,10);
      rect(-110,60,10,20);
      rect(100,60,10,10);
      rect(-100,70,10,10);
      rect(90,70,10,10);
      rect(-90,80,20,10);
      rect(70,80,20,10);
      rect(-70,90,40,10);
      rect(30,90,40,10);
      rect(-30,100,60,10);
      rect(0,0,20,10);
      rect(10,-10,10,10);
      rect(-20,-30,20,10);
      rect(-40,-20,30,10);
      rect(-50,-10,30,10);
      rect(-50,0,20,10);
      rect(-60,10,20,30);
      rect(0,-30,20,10);
      rect(10,-20,30,10);
      rect(20,-10,30,10);
      rect(30,0,20,10);
      rect(40,10,20,30);
      rect(-10,-20,20,20);
      rect(-20,-10,10,50);
      rect(-30,0,10,40);
      rect(-40,10,10,30);
      rect(-10,0,10,40);
      rect(0,10,40,30);
      rect(20,0,10,10);
      rect(-70,40,10,10);
      rect(-90,50,20,10);
      rect(-100,60,10,10);
      rect(-90,70,20,10);
      rect(-70,80,20,10);
      rect(60,40,20,10);
      rect(70,50,20,10);
      rect(80,60,10,10);
      rect(-60,40,120,10);
      rect(-70,50,140,10);
      rect(-70,70,160,10);
      rect(-50,80,120,10);
      rect(-30,90,60,10);
      rect(-80,60,160,10);
      
      stroke(0);
      strokeWeight(.5);
      rect(-60,60,10,10);
      rect(0,60,10,10);
      rect(60,60,10,10);
      
      rect(-90,60,10,10);
      rect(-30,60,10,10);
      rect(30,60,10,10);
      rect(90,60,10,10);
      
      popMatrix();

      if (millis() - enemyDeathAni >= 1000) {
        ex = width + 500;
        ey = 0;
        enemyLife = 10;
      }
    }
  }

}
