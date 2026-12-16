// --- BATTLE CITY ENGINE (Main Tab) ---
// Bradley
//stephen ---------------
//Lucas（for Adaptability with enemytank.pde and music)-----------------------

import processing.sound.*;
SoundFile music;

final int GRID_ROWS = 13;  final int GRID_COLS = 13; 
            final int TILE_SIZE = 30; 

int time = 60;
int playStartedAt;
int ellapsed;
int secondsLeft;

// Game States (all are not being used right now)

String selectedDifficulty = "Normal";
boolean cheatsEnabled = false;       boolean useRandomMap = false; // Default to pre-made levels

int currentLevel = 1;            int maxLevels = 10;
int enemiesRemainingToSpawn = 0; int spawnTimer = 0; int score = 0;
//----------
PImage brickImg;PImage metalImg;PImage grassImg;
      PImage waterImg;PImage eagleImg;

PImage enemyBasicImg;PImage enemyArmorImg;
PImage enemyPowerImg;PImage enemySpeedImg;

PImage playerImg;

PImage endScreen;
// start screen
char screen = 's';

boolean keyUp, keyDown, keyLeft, keyRight, keySpace;
Tank player;
EnemyTank enemy;
GameMap map;
Timer timer;
Bullet bullet;

void setup() {
  size(495, 495);

  frameRate(60);
  background(0);
  brickImg = loadImage("Brick.png");
  metalImg = loadImage("Metal.png");
  grassImg = loadImage("Grass.png");
  waterImg = loadImage("Water.png");
  eagleImg = loadImage("GoldenEagle.png");
  playerImg = loadImage("PlayerTank.png");
  enemyBasicImg = loadImage("EnemyBasicTank.png");
  endScreen = loadImage("RoughUI.png");



  map = new GameMap();
  player = new Tank(4, 12);
  enemy = new EnemyTank(0, 0);
  timer = new Timer(10);
  timer = new Timer(time);

if (platform == WINDOWS) {
  MultiChannel.usePortAudio();
}

music = new SoundFile(this, "BGM.mp3");
music.amp(1);
music.loop();


}

void draw() {
//stephen--------
background(23, 57, 82);

  // this draws witch screen is in effect
  fill(255);
  textSize(20);
  // we put  gameplay loops here stephen made this
  switch (screen) {

    // stephen made the case, bradley added stuff to case 'p' which is play
    case 's': drawStart();     break;

    case 'p': 


    drawPlay();
    if (timer.isFinished()) {screen = 'g'; println("finished");}
    map.display(); player.display(); enemy.update(); enemy.display();
    break;
    case 'g': drawGameOver();      break;
    case 'w': drawWin();      break;
  }



}

void keyPressed() {
  if (keyCode == UP) {keyUp = true;}
  if (keyCode == DOWN) {keyDown = true;}
  if (keyCode == LEFT) {keyLeft = true;}
  if (keyCode == RIGHT) {keyRight = true;}
  
  if (screen == 'p' && key == '1') {currentLevel = 1; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}
  if (screen == 'p' && key == '2') {currentLevel = 2; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}
  if (screen == 'p' && key == '3') {currentLevel = 3; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}
  if (screen == 'p' && key == '4') {currentLevel = 4; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}
  if (screen == 'p' && key == '5') {currentLevel = 5; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}
  if (screen == 'p' && key == '6') {currentLevel = 6; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}
  if (screen == 'p' && key == '7') {currentLevel = 7; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}
  if (screen == 'p' && key == '8') {currentLevel = 8; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}
  if (screen == 'p' && key == '9') {currentLevel = 9; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}
  if (screen == 'p' && key == '0') {currentLevel = 10; map = new GameMap(); map.maps(); player = new Tank(4, 12); enemy = new EnemyTank(0, 0);}

  

//stephen--------
// this lets the class switch whitch screen via a key update thing
    if (screen == 's' && key == ENTER) {
      screen = 'p';
       map.maps();
       playStartedAt = millis();
       timer.start();
    }  if (screen == 'p' && key == ' ') {player.shooting();}
    // bradley added the following:
    else if ((screen == 'g' || screen == 'w') && (key == 'r' || key == 'R')) {
      screen = 'p';
      score = 0;
        map = new GameMap(); // this
        map.maps();
        player = new Tank(4, 12); // and this
        enemy = new EnemyTank(0, 0); // lucas added this
        
        timer = new Timer(time);
        timer.start();
    }
}

void keyReleased() {
  if (keyCode == UP)    keyUp = false;
  if (keyCode == DOWN)  keyDown = false;
  if (keyCode == LEFT)  keyLeft = false;
  if (keyCode == RIGHT) keyRight = false;
}

// stephen made this. bradley added some things
void drawStart() {
  text("Press ENTER to start", 30, 50);
  text("Controls: Arrow Keys, Space, R, Number Pad", 30, 100);
  text("made with the prossesing envierment", 30, 450);
  image(endScreen, 200, 150, 250, 250);
}

void drawPlay() {
  text("Playing", 390, 50);
  drawScorePanel();
}

void drawScorePanel() {
  text("Score: " + score, 390, 85);
  text("time: " + timer.getTimeLeft()/1000, 390, 120);
}

void drawGameOver() {
  text("Game Over. Final score: " + score, 30, 50);
  text("Time: " + timer.getPassedTime()/1000, 30, 120);
  text("Press R to Restart...", 30, 180);
  image(endScreen, 225, 225, 250, 250);
}

void drawWin() {
  text("You win! Final score: " + score, 30, 50);
  text("Press R to Restart...", 30, 120);
}
