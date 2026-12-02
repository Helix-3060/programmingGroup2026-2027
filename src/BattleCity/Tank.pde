// stephen
// colision looks interesting could we discuss more about how it works so i can better understand. and comment it in the code
class Tank {
  // member variable
  float x, y, w, h;
  int speed = 2;
  boolean isColliding;
  int lives;
  int lastTopX = -1, lastBottomX = -1, lastLeftX = -1, lastRightX = -1;   
  int lastTopY = -1, lastBottomY = -1, lastLeftY = -1, lastRightY = -1;
  int tileU, tileB, tileR, tileL;
  boolean canMoveY, canMoveX;
  // constructor
  Tank(float x, float y, boolean isColliding) {
    this.x = x;
    this.y = y;
    w = 26;
    h = 26;
    this.isColliding = isColliding;
  }
  void update() {int dx = 0, dy = 0; if (keyUp) {dy -= 1;} if (keyDown) {dy += 1;} if (keyLeft) {dx -= 1;} if (keyRight) {dx += 1;} move(dx, dy);}
  // Member Methods: behaviors of the buttons
  void move(int dx, int dy) {for (int i = 0; i < speed; i++) {float nextX = x + dx;float nextY = y + dy;
    collision(nextX, nextY); 
    canMoveX = true;
    canMoveY = true;
    if ((tileU == 1 || tileU == 2 || tileU == 3 || tileU == 4 || tileU == 5) && nextY < y) {canMoveY = false;} 

    if ((tileB == 1 || tileB == 2 || tileB == 3 || tileB == 4 || tileB == 5) && nextY > y) {canMoveY = false;} 

    if ((tileL == 1 || tileL == 2 || tileL == 3 || tileL == 4 || tileL == 5) && nextX < x) {canMoveX = false;} 

    if ((tileR == 1 || tileR == 2 || tileR == 3 || tileR == 4 || tileR == 5) && nextX > x) {canMoveX = false;} 

       
    if (canMoveX) {x = nextX;}
    if (canMoveY) {y = nextY;}
    }
  }
  void display() {image(playerImg,x,y, w,h); }
  
  void collision(float nx, float ny) {
  
        // these variables decide where to check, right now it currently checks within the area of the tank.
        
         // checks middle top of tank            || checks middle bottom
           int topX = int(nx + w/2) / TILE_SIZE;    int bottomX = int(nx + w/2) / TILE_SIZE;
           int topY = int(ny) / TILE_SIZE;          int bottomY = int(ny + h - 1) / TILE_SIZE;
         
         // checks middle left                   || checks middle right
           int leftX = int(nx) / TILE_SIZE;         int rightX = int(nx + w - 1) / TILE_SIZE;
           int leftY = int(ny + h/2) / TILE_SIZE;   int rightY = int(ny + h/2) / TILE_SIZE;
           
          //ellipse(topX, topY, 10, 10);
          
          // now that we have positions to check, we can check them, using the function getTile()
          
        // top and bottom of tank.
          tileU = map.getTile(topX, topY);    tileB = map.getTile(bottomX, bottomY);
        // sides of the tank.
          tileL = map.getTile(leftX, leftY);  tileR = map.getTile(rightX, rightY);
       }
}
