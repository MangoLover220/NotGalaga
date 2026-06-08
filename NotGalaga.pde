JSONObject scores;
int[] HighScores = new int[5];

float selfX,selfY;
float lastTimeShot = 0;
float waitTime = 100;
int laser = 0;
int mode = 0;
int menu = 0;
int scoreMulti = 100;
int enemyKills = 0;
int score = enemyKills * scoreMulti;

float lastTimeEnemy;
float waitTime2 = 2500;
int enemyNum = 0;

boolean firing = false;
boolean up, down, left, right;
boolean gameOver = false;

Star[] stars = new Star[30];
Enemy[] enema = new Enemy[20];
ProtagLaser[] lasers = new ProtagLaser[100];

Self self = new Self();

void setup() {
   size(1000,1000, P2D);
   frameRate(120);
   lastTimeEnemy = millis();
   
   scores = loadJSONObject(dataPath("scores.json"));
   HighScores[0] = scores.getInt("1.");
   HighScores[1] = scores.getInt("2.");
   HighScores[2] = scores.getInt("3.");
   HighScores[3] = scores.getInt("4.");
   HighScores[4] = scores.getInt("5.");
   
   for (int i = 0; i < stars.length; i++) {
     stars[i] = new Star(-30 * i);
   }
   for (int i = 0; i < lasers.length; i++) {
     lasers[i] = new ProtagLaser();
   }
   for (int i = 0; i < enema.length; i++) {
     enema[i] = new Enemy(i % 2);
   }
}

void draw() {
  background(0,0,25);
  for (int each = 0; each < stars.length; each++) {
    stars[each].create_star();
  }

  if (mode == 0) {
    selfX = 500;
    selfY = 750;
    rectMode(CENTER);
    if (keyPressed) {
      if ((key == 'w' || key == 'W' || keyCode == UP) && millis() - lastTimeShot > waitTime) {
        menu -= 1;
        lastTimeShot = millis();
        if (menu < 0) {
          menu = 2;
        }
      }
      if ((key == 's' || key == 'S' || keyCode == DOWN) && millis() - lastTimeShot > waitTime) {
        menu += 1;
        lastTimeShot = millis();
        if (menu > 2) {
          menu = 0;
        }
      }
      if (key == ' ') {
        if (menu == 0) {
          mode = 1;
        }
        if (menu == 1) {
          mode = 2;
        }
        if (menu == 2) {
          exit();
        }
      }
    }
    if (menu == 0) {
      fill(216,177,15);
      rect(width/2,height/4+100,375,125);
    }
    if (menu == 1) {
      fill(216,177,15);
      rect(width/2,height/2+100,375,125);
    }
    if (menu == 2) {
      fill(216,177,15);
      rect(width/2,height*3/4+100,375,125);
    }

    fill(155,155,155,200);
    textAlign(CENTER);
    rect(width/2,height/4+100,350,100);
    rect(width/2,height/2+100,350,100);
    rect(width/2,height*3/4+100,350,100);
    textSize(150);
    fill(216,177,15);
    text("\"Not Galaga!!\"",width/2,180);
    fill(255);
    textSize(30);
    text("Use WASD and the spacebar to select!", width/2,250);
    fill(255,255,255,150);
    textSize(75);
    text("PLAY",width/2,height/4+125);
    text("SCORES",width/2,height/2+125);
    text("QUIT",width/2,height*3/4+125);
    rectMode(CORNER);
  }
  
  if (mode == 1) {
    fill(255); 
    textSize(30);
    text(score, width-100,50);
    
  if (!gameOver) {
    if (up && selfY >= 40) selfY -= 3;
    if (down && selfY <= height - 50) selfY += 3;
    if (left && selfX >= 40) selfX -= 3;
    if (right && selfX <= width - 50) selfX += 3;
  }
    
    if (millis() - lastTimeEnemy > waitTime2) {
      enema[enemyNum].create_enemy();
      lastTimeEnemy = millis();
      enemyNum++;
      if (enemyNum >= enema.length) {
        enemyNum = 0;
      }
    }
    
    for (int i = 0; i < enema.length; i++) {
      enema[i].move_enemy();
      if (enema[i].enemyLife == 0) {
        enema[i].return_enemy(true);
        enemyKills++;
        score = enemyKills * scoreMulti;
      } else {enema[i].return_enemy(false);}
      if (enema[i].ey >=height) {
        gameOver = true;
        textAlign(CENTER);
        textSize(50);
        fill(#D8B10F);
        text("GAME OVER",width/2,height/2);
        fill(#D8B10F);
        rectMode(CENTER);
        rect(width/2,height/2 + 60,150,45);
        fill(255,0,0);
        textSize(25);
        text("Press SPACE",width/2,height/2 + 65);
        for (int sc = 0; sc < HighScores.length; sc++) {
          if (score >= HighScores[sc]) {
            HighScores[sc] = score;
            fill(255);
            text("Congratulations!\nHigh score!!",width/2,height/3);
            break;
          }
        }
        rectMode(CORNER);
        if (keyPressed) {
          if (key == ' '){
            enemyKills = 0;
            scoreMulti = 100;
            for (int e = 0; e < enema.length; e++) {
              enema[e].return_enemy(true);
              enema[e].enemyDeathAni = 0;
            }
            mode = 0;
            gameOver = false;
            lastTimeShot = millis();
            score = enemyKills * scoreMulti;
            scores.setInt("1.", HighScores[0]);
            scores.setInt("2.", HighScores[1]);
            scores.setInt("3.", HighScores[2]);
            scores.setInt("4.", HighScores[3]);
            scores.setInt("5.", HighScores[4]);
            saveJSONObject(scores, dataPath("scores.json"));
          }
        }
      }
    }
  
    
    if (gameOver == false && firing == true && millis() - lastTimeShot > waitTime) {
      lasers[laser].fire_laser(selfX,selfY);
      lastTimeShot = millis();
      laser++;
      if (laser >= lasers.length) {
        laser = 0;
      }
    }
    
    for (int i = 0; i < lasers.length; i++) {
      
      lasers[i].laser_shoot();
      if (lasers[i].ly < 0 || lasers[i].lx < 0) {
        lasers[i].return_laser();
      }
    }
    
    for (int e = 0; e < enema.length; e++) {
      for (int l = 0; l < lasers.length; l++) { 
        if (((lasers[l].turret == 0 && lasers[l].lx <= enema[e].ex + 5 && lasers[l].lx >= enema[e].ex - 75) ||
        (lasers[l].turret == 1 && lasers[l].lx <= enema[e].ex + 15 && lasers[l].lx >= enema[e].ex - 60) ||
        (lasers[l].turret == 2 && lasers[l].lx <= enema[e].ex + 55 && lasers[l].lx >= enema[e].ex - 25) ||
        (lasers[l].turret == 3 && lasers[l].lx <= enema[e].ex + 70 && lasers[l].lx >= enema[e].ex - 5))
        && (sqrt(abs(lasers[l].ly - enema[e].ey)*abs(lasers[l].ly - enema[e].ey)) <= 10)) {
          enema[e].enemyLife -= 1;
          lasers[l].return_laser();
          enema[e].ey -= 5;
          float ex = random(enema[e].ex-30,enema[e].ex+30);
          float ey = random(enema[e].ey-30,enema[e].ey+30);
          fill(#D8B10F);
          ellipse(ex,ey,25,25);
          fill(255,0,0);
          ellipse(ex,ey, 12.5,12.5);
        }
      }
    }
    
    
    self.create_self(selfX,selfY,firing);
  }
  
  if (mode == 2) {
    rectMode(CENTER);
    fill(0);
    stroke(#D8B10F);
    rect(width/2,height/2,500,500);
    noStroke();
    rectMode(CORNER);
    textSize(150);
    fill(216,177,15);
    text("High Scores",width/2,200);
    fill(255);
    textSize(55);
    text("1.\n2.\n3.\n4.\n5.\n", width/3, height/3);
    int i = 0;
    for (int each : HighScores) {
      text(each, width/2, height/3 + i*90);
      i++;
    }
    textSize(25);
    text("Press backspace to return to the main menu",width/2,775);
    if (keyPressed) {
      if (key == BACKSPACE) {
        mode = 0;
      }
    }
  }
}

void keyPressed() {
  if (key == 'w' || key == 'W' || keyCode == UP) up = true;
  if (key == 's' || key == 'S' || keyCode == DOWN) down = true;
  if (key == 'a' || key == 'A' || keyCode == LEFT) left = true;
  if (key == 'd' || key == 'D' || keyCode == RIGHT) right = true;

  if (key == ' ') firing = true;
}

void keyReleased() {
  if (key == 'w' || key == 'W' || keyCode == UP) up = false;
  if (key == 's' || key == 'S' || keyCode == DOWN) down = false;
  if (key == 'a' || key == 'A' || keyCode == LEFT) left = false;
  if (key == 'd' || key == 'D' || keyCode == RIGHT) right = false;

  if (key == ' ') firing = false;
}
