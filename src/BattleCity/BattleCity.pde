// --- BATTLE CITY ENGINE (Main Tab) ---
// Bradley
//stephen ---------------
StartScreen gameScreen;
int scoreg = 0;
//-----------------------
final int GRID_ROWS = 15;  final int GRID_COLS = 15; 
            final int TILE_SIZE = 30; 
            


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

// Tile Types


boolean keyUp, keyDown, keyLeft, keyRight, keySpace;
Tank player;
GameMap map;

void setup() {
  size(453, 453);

  frameRate(60);
  background(0);
  brickImg = loadImage("Brick.png");
  metalImg = loadImage("Metal.png");
  grassImg = loadImage("Grass.png");
  waterImg = loadImage("Water.png");
  eagleImg = loadImage("GoldenEagle.png");
  playerImg = loadImage("PlayerTank.png");
  enemyBasicImg = loadImage("EnemyBasicTank.png");

//stephen ------------
gameScreen = new StartScreen(); // create
//--------------------
  
  map = new GameMap();
  player = new Tank(3* TILE_SIZE, 3* TILE_SIZE, false);
  
  map.setTile(1, 2, 0);
  map.setTile(1, 3, 1);
  map.setTile(1, 4, 2);
  map.setTile(1, 5, 3);
  map.setTile(1, 6, 4);
  map.setTile(1, 7, 5);
}

void draw() {
//stephen--------
background(23, 57, 82);
  
  // this draws witch screen is in effect
  gameScreen.display(score);
  
  // we put active gameplay loops here
  if (gameScreen.screen == 'p') {
    // such as: move player, check collisions, update score yada yada
  }
//---------------
map.display();
   
   player.update();
   player.display();
   
}

void keyPressed() {
  if (keyCode == UP) {keyUp = true;}
  if (keyCode == DOWN) {keyDown = true;}
  if (keyCode == LEFT) {keyLeft = true;}
  if (keyCode == RIGHT) {keyRight = true;}

//stephen--------
// this lets the class switch whitch screen via a key update thing
  gameScreen.handleKeyPressed();
  
  // da controls for screen transistions 
  if (gameScreen.screen == 'p') {
    if (key == 'g') gameScreen.screen = 'g'; // Press 'g' to test Game Over
    if (key == ';') gameScreen.screen = ';'; // Press ';' to test Win
    if (keyCode == UP) score += 10;          // Press UP arrow to add points
  }
  
  // dis restets the score when pressing "r" or "R" but it dont work right now 
  if (gameScreen.screen == 's') {
    scoreg = 0;
  }
//--------------
}

void keyReleased() {
  if (keyCode == UP)    keyUp = false;
  if (keyCode == DOWN)  keyDown = false;
  if (keyCode == LEFT)  keyLeft = false;
  if (keyCode == RIGHT) keyRight = false;
}
