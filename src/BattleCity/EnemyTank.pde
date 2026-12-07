// --- BATTLE CITY ENGINE (Main Tab) ---
// Bradley
//stephen ---------------
//-----------------------
final int GRID_ROWS = 13;  final int GRID_COLS = 13;
            final int TILE_SIZE = 30;


int playStartedAt;
int ellapsed;
int secondsLeft;

// Game States

String selectedDifficulty = "Normal";
boolean cheatsEnabled = false;       boolean useRandomMap = false; // Default to pre-made levels

int currentLevel = 1;            int maxLevels = 10;
int enemiesRemainingToSpawn = 0; int spawnTimer = 0;int score = 0;

PImage brickImg;PImage metalImg;PImage grassImg;
      PImage waterImg;PImage eagleImg;

PImage enemyBasicImg;PImage enemyArmorImg;
PImage enemyPowerImg;PImage enemySpeedImg;

PImage playerImg;

PImage endScreen;
// Tile Types
char screen = 's';

boolean keyUp, keyDown, keyLeft, keyRight, keySpace;
Tank player;
EnemyTank enemy;
GameMap map;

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
  player = new Tank(4* TILE_SIZE, 12* TILE_SIZE, false);
  enemy = new EnemyTank(0, 0);

}

void draw() {
//stephen--------
background(23, 57, 82);

  // this draws witch screen is in effect
  fill(255);
  textSize(20);
  // we put active gameplay loops here stephen made this
  switch (screen) {
    case 's': drawStart();     break;
    case 'p': drawPlay(); ellapsed = millis() - playStartedAt; secondsLeft = (10000 - ellapsed) / 10;if (ellapsed >= 10000) {screen = 'g';} map.display(); player.display();
    enemy.update();
    enemy.display();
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

//stephen--------
// this lets the class switch whitch screen via a key update thing
    if (screen == 's' && key == ' ') {
      screen = 'p';
       map.firstMap();
       playStartedAt = millis();
    }

    else if ((screen == 'g' || screen == 'w') && (key == 'r' || key == 'R')) {
      screen = 's';
      score = 0;
        map = new GameMap();
        player = new Tank(4* TILE_SIZE, 12* TILE_SIZE, false);
        enemy = new EnemyTank(0, 0);
    }

}

void keyReleased() {
  if (keyCode == UP)    keyUp = false;
  if (keyCode == DOWN)  keyDown = false;
  if (keyCode == LEFT)  keyLeft = false;
  if (keyCode == RIGHT) keyRight = false;
}

// stephen made this aswell as me
void drawStart() {
  text("Press SPACE to start", 30, 50);
}

void drawPlay() {
  text("Playing", 390, 50);
  drawScorePanel();
}

void drawScorePanel() {
  text("Score: " + score, 390, 85);
  text("time: " + secondsLeft/100, 390, 120);
}
void drawGameOver() {

  text("Game Over. Final score: " + score, 30, 50);
  text("Time: " + ellapsed/100, 30, 120);
  image(endScreen, 225, 225, 250, 250);
}
void drawWin() {
  text("You win! Final score: " + score, 30, 50);
}
