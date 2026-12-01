/*
Abi Marin
 Art 348
 Sp26
 Exercise 5
 Level A++
 
 Two Player Game:
 Player one:
 A cute little alien character made from ellipses is at the bottom of the screen standing on it's planet and moves
 right and left with the right and left arrow keys and
 when the spacebar is pressed it shoots lasers (ellipses) out of it's mouth that move up till they hit the goal
 Player two:
 A cute little spaceship is controlled by the mouse and has to try to avoid the lasers.
 It trails rocket fuel as it goes, allowing for cool patterns to be created by the player
 If it gets hit by one of the lasers Player one wins, if it can avoid it player two wins
 
 */
 
 
 //saving as pdf because my computer wont let me save from print
 import processing.pdf.*;
 
//defining gibi's x and y values, and the laser's y value
int gibiX;
int gibiY;
int laserY;

//defining beginning color through color index
int colorIndex = 1;

//identifying different colors
color teal = color(155, 255, 252);
color blue = color(155, 221, 255);
color purple = color(179, 155, 255);
color violet = color(241, 155, 255);
color magenta = color(255, 155, 255);

//setting shooting laser as false
boolean shooting = false;

//defining the particles, pX and pY are position, pVX and PVY are speed, pA is alpha/opacity, and pS is the size of the ellipses
int MAX_PARTICLES = 200;
float[] pX = new float[MAX_PARTICLES];
float[] pY = new float[MAX_PARTICLES];
float[] pVX = new float[MAX_PARTICLES];
float[] pVY = new float[MAX_PARTICLES];
float[] pA = new float[MAX_PARTICLES];
float[] pS = new float[MAX_PARTICLES];
int pIndex = 0;

//setting the game ending to be false
boolean gameOver = false;

void setup() {
  //setting size, background, starting gibi's position to begin at the bottom center of the screen, any size background should work
  size(400, 600);
  background(0);
  gibiX = width/2;
  gibiY = height - 80;
  //setting laser to begin at mouth height
  laserY = gibiY - 20;
}
//
void draw() {
  //redrawing background
  background(14, 12, 80);
  //if the game ends, normal gameplay stops
  if (gameOver) {
    //making the art still visible
    scene();
    //updating the trail so it fades out
    updateParticles();
    //adding end screen and game over
    gameOverScreen();
    //stopping the rest of draw() instructions from running
    return;
  }
  // draw instructions text
  instructions();
  //draw static background elements like the planets, etc
  scene();
  //gibi is present at gibiY and gibi X position
  gibi(gibiX, gibiY);
  //spaceship is present at spaceship X, and spaceship Y
  spaceship(mouseX, mouseY);
  // add a few particles at the rocket exhaust area each frame
  addParticle(mouseX, mouseY + 30);
  addParticle(mouseX + random(-6, 6), mouseY + 30 + random(0, 6));
  //update particles to fade out
  updateParticles();
  //if shooting is true a laser shoots out from gibi's mouth (which is located at gibi x, and then laserY)
  if (shooting == true) {
    laser(gibiX, laserY);
    laserY -= 20;
    //if laser hits gobo(mouse position) game becomes game over
    if (dist(gibiX, laserY, mouseX, mouseY - 10) < 18) {
      gameOver = true;
      shooting = false;
    }
    //laser resets to Gibi's mouth if it reaches the top of the screen after not hitting Gobo
    if (laserY <= 0) {
      //ellipse that forms laser changes position traveling up and off the screen
      shooting = false;
      laserY = gibiY - 20;
    }
  }
}


//laser function: draws laser if shooting is true, changes colors
void laser(int x, int y) {
  if (shooting == true) {
    stroke(255);
    colorChange();
    ellipse(x, y, 8, 8);
  }
}


void keyPressed() {
  //left arrow moves Gibi left
  if (keyCode == LEFT) {
    gibiX -= 20;
  }
  //right moves gibi right
  if (keyCode == RIGHT) {
    gibiX += 20;
  }
  //everytime spacebar is pressed shooting becomes true and laser shoots, also color in color index is changed
  if (key == ' ') {
    shooting = true;
    colorIndex += 1;
    if (colorIndex > 5) {
      colorIndex = 1;
    }
  }
  //contains Gibi's movement to not go off screen
  gibiX = constrain(gibiX, 25, width - 25);
}



// Gibi
void gibi(int x, int y) {
  stroke(76, 22, 106);
  //gibi's legs and arms
  fill(170, 94, 211);
  ellipse(x - 10, y + 18, 15, 15);
  ellipse(x + 10, y + 18, 15, 15);
  ellipse(x - 18, y, 15, 15);
  ellipse(x + 18, y, 15, 15);
  //gibi's body
  fill(214, 139, 255);
  ellipse(x, y, 30, 28);
  //gibi's ears
  fill(170, 94, 211);
  ellipse(x - 7, y-3, 12, 12);
  ellipse(x + 7, y-3, 12, 12);
  //gibi's head
  fill(214, 139, 255);
  ellipse(x, y - 12, 25, 25);
  //gibi's eyes
  fill(0);
  ellipse(x - 5, y-9, 7, 7);
  ellipse(x +5, y-9, 7, 7);
  //gibi's pupils
  fill(110, 30, 155);
  ellipse(x - 5, y-9, 6, 6);
  ellipse(x +5, y-9, 6, 6);
  //gibi's eye reflection
  fill(255);
  ellipse(x - 3, y-9, 3, 3);
  ellipse(x +7, y-9, 3, 3);
  //gibi's mouth
  fill(170, 94, 211);
  ellipse(x, y-18, 6, 3);
}


//Spaceship
void spaceship(int x, int y) {
  //back of rocket
  fill(purple);
  triangle(x-12, y + 30, x + 12, y + 30, x, y);
  //rocket wings
  triangle(x-15, y, x-15, y + 17, x - 25, y + 20);
  triangle(x+15, y, x+15, y + 17, x + 25, y + 20);
  //spaceship body
  fill(blue);
  rect(x - 15, y - 27.5, 30, 45);
  //spaceship window
  fill(teal);
  ellipse(x, y - 10, 25, 25);
  //gobo's ears
  fill(170, 94, 211);
  ellipse(x - 6, y-15, 10, 10);
  ellipse(x + 6, y-15, 10, 10);
  //gobo's head
  fill(214, 139, 255);
  ellipse(x, y - 8, 20, 20);
  //gobo's eyes
  fill(0);
  ellipse(x - 5, y-9, 7, 7);
  ellipse(x +5, y-9, 7, 7);
  //gobo's pupils
  fill(110, 30, 155);
  ellipse(x - 5, y-9, 6, 6);
  ellipse(x +5, y-9, 6, 6);
  //gobo's eye reflection
  fill(255);
  ellipse(x - 3, y-9, 3, 3);
  ellipse(x +7, y-9, 3, 3);
  //gobo's mouth
  fill(170, 94, 211);
  ellipse(x, y-2, 6, 3);
  //front of rocket
  fill(teal);
  triangle(x-15, y - 27.5, x + 15, y - 27.5, x, y - 50);
}



//function to assign colors to color index
void colorChange() {
  if (colorIndex == 1) fill(teal);
  else if (colorIndex == 2) fill(blue);
  else if (colorIndex == 3) fill(purple);
  else if (colorIndex == 4) fill(violet);
  else if (colorIndex == 5) fill(magenta);
}

//function for background details, the planets
void scene() {
  noStroke();
  ellipse(width/2, height, width, 80);
  fill(33, 30, 124);
  ellipse(width/3, height/4, 200, 200);
  fill(54, 21, 111);
  ellipse(width/5*3.2, height/7*5, 90, 90);
  fill(2, 62, 82);
  ellipse(width/7*5.5, height/2, 50, 50);
}

//function to create particles, store it and move it
void addParticle(float x, float y) {
  //starting position
  pX[pIndex] = x;
  pY[pIndex] = y;
  //random speeds to make it feel more organic
  pVX[pIndex] = random(-1.2, 1.2);
  pVY[pIndex] = random(2, 6);      // falling down
  //opacity begins at 255 (100%)
  pA[pIndex] = 255;
  //random size
  pS[pIndex] = random(4, 10);
  //move to the next particle spot
  pIndex = (pIndex + 1) % MAX_PARTICLES;
}

//loops through every particle  and moves it using it's speed, fades its opacity and draws it only if the opcaity is more than 0
void updateParticles() {
  noStroke();
  for (int i = 0; i < MAX_PARTICLES; i++) {
    if (pA[i] > 0) { //only draw visible particles
      pX[i] += pVX[i];
      pY[i] += pVY[i];
      pA[i] -= 8; // fade out gradually

      //draw particles as ellipses
      colorChange(); //same color palette as laser but created a function called getColorForIndex to get the values to add opacity manually
      fill(red(getColorForIndex()), green(getColorForIndex()), blue(getColorForIndex()), pA[i]);
      ellipse(pX[i], pY[i], pS[i], pS[i]);
    }
  }
}

//gets the RGB color based on colorIndex, needed in order to use opacity with the particles
color getColorForIndex() {
  if (colorIndex == 1) return teal;
  else if (colorIndex == 2) return blue;
  else if (colorIndex == 3) return purple;
  else if (colorIndex == 4) return violet;
  else return magenta;
}

//text in the rigght top corrner with instructions
void instructions() {
  fill(255);
  textAlign(RIGHT, TOP);
  textSize(14);
  text("Player One: Arrow keys move Gibi\nSpacebar shoots at Gobo\n\nPlayer Two: Use the mouse\nto dodge the lasers", width - 15, 15);
}

//game over screen
void gameOverScreen() {
  // dark overlay
  noStroke();
  fill(16, 28, 90, 180);
  rect(0, 0, width, height);
  // gam over text
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(min(width, height) * 0.08);
  text("GAME OVER", width/2, height/2 - 80);
  //player one wins text
  textSize(20);
  text("Player One Wins!", width/2, height/2 - 35);
  // button
  float bw = 160;
  float bh = 50;
  float bx = width/2 - bw/2;
  float by = height/2 + 20;
  // hover color change effect for button
  if (mouseX > bx && mouseX < bx + bw && mouseY > by && mouseY < by + bh) {
    fill(255);
  } else {
    fill(220);
  }
  rect(bx, by, bw, bh, 10);
  //start over text
  fill(52, 5, 90);
  textSize(18);
  text("Start Over", width/2, by + bh/2);
}
//if gameover is true and mouse is pressed over the button, game restarts
void mousePressed() {
  if (gameOver) {
    float bw = 160;
    float bh = 50;
    float bx = width/2 - bw/2;
    float by = height/2 + 20;

    if (mouseX > bx && mouseX < bx + bw && mouseY > by && mouseY < by + bh) {
      restartGame();
    }
  }
}
//sets gameover and shooting back to false, resets Gibi, resets particles to 0 opacity
void restartGame() {
  gameOver = false;
  shooting = false;

  gibiX = width/2;
  gibiY = height - 80;
  laserY = gibiY - 20;

  // clear particles
  for (int i = 0; i < MAX_PARTICLES; i++) {
    pA[i] = 0;
  }
}
