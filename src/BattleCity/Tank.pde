// stephen's class, bradley helped
// colision looks interesting could we discuss more about how it works so i can better understand. and comment it in the code
class Tank {
  // member variable
  float x, y, w, h;
  int speed = 2;
  
  // bradley
  int rotation;
  int tileU, tileB, tileR, tileL;
  int tileUL, tileBL, tileUR, tileBR;
  boolean canMoveY, canMoveX;
  boolean dead;
  
  
  // ------------------------------
  
  
  // constructor
  Tank(float x, float y) {
    this.x = x * TILE_SIZE;
    this.y = y * TILE_SIZE;
    rotation = 0;
    w = 26;
    h = 26;
    dead = false;
  }
  
  
  // bradley all the below until ------------------------------
  
  void update() {// simple, this class is just to update the tanks position, thing to add is the WASD keys 
    int dx = 0, dy = 0; 
      if (keyUp) {dy -= 1;   rotation = 0;} if (keyRight) {dx += 1;rotation = 1;} 
      if (keyDown) {dy += 1; rotation = 2;} if (keyLeft) {dx -= 1; rotation = 3;} 
        move(dx, dy);
        if (bullet != null && bullet.active) {bullet.fire(); bullet.display();}
  }
  // Member Methods: behaviors of the tank.
  void move(int dx, int dy) {
    
    for (int i = 0; i < speed; i++) {// only moves as fast as speed variable. so if speed=2, then it runs twice. and moves 2 pixels
    
      float nextX = x + dx;float nextY = y + dy;
      
      collision(nextX, nextY); // before anything we need to find the tiles around the tank
      
      canMoveX = true; // makes it so the tank can move, so that when the game starts, the tank can move, 
      canMoveY = true;
      // there is one condition, (collisions)
        // going up
          if (solid(tileU) && nextY < y) canMoveY = false; // if the tile above is a brick, steel, water, or eagle, then it sets canMoveY to false
            else if (tileU == 6 && nextY < y) {canMoveX = false; dead = true;} // this right here, is for the lava tile.
        // going down
          if (solid(tileB) && nextY > y) canMoveY = false; // if the tile below is a brick, steel, water, or eagle, then it sets canMoveY to false
            else if (tileB == 6 && nextY > y) {canMoveX = false; dead = true;} // this right here, is for the lava tile.
        // goind left
          if (solid(tileL) && nextX < x) canMoveX = false; // if the tile to the left is a brick, steel, water, or eagle, then it sets canMoveX to false
            else if (tileL == 6 && nextX < x) {canMoveX = false; dead = true;} // this right here, is for the lava tile.
        // going right
          if (solid(tileR) && nextX > x) canMoveX = false; // if the tile to the right is a brick, steel, water, or eagle, then it sets canMoveX to false
            else if (tileR == 6 && nextX > x) {canMoveX = false; dead = true;} // this right here, is for the lava tile.
            
      // corners we also check the corners, because of a bug we found that you can clip into the walls
      
        // top
          if ((solid(tileUL) || solid(tileUR)) && nextY < y) canMoveY = false;
            else if ((tileUL == 6 || tileUR == 6) && nextY < y) {canMoveX = false; dead = true;}
        // bottom
          if ((solid(tileBL) || solid(tileBR)) && nextY > y) canMoveX = false;
            else if ((tileUL == 6 || tileUR == 6) && nextY > y) {canMoveX = false; dead = true;}
        // left
          if ((solid(tileUL) || solid(tileBL)) && nextX < x) canMoveX = false;
            else if ((tileUL == 6 || tileBL == 6) && nextX < x) {canMoveX = false; dead = true;}
        // right 
          if ((solid(tileUR) || solid(tileBR)) && nextX > x) canMoveX = false;
            else if ((tileUR == 6 || tileBR == 6) && nextX < x) {canMoveX = false; dead = true;}
        
        

      // if either canMoveX, or canMoveY is false then you cant move x, or y depending on if its false
      if (canMoveX) {x = nextX;}
      if (canMoveY) {y = nextY;}
    }
  }
  
  boolean solid(int t) {if (t == 1 || t == 2 || t == 3 || t == 5) {return true;} else {return false;}}
  
  void shooting() {if (bullet == null || !bullet.active) {println("null"); bullet = new Bullet(x + w/2, y + h/2, rotation);} // lucas HERE IT IS
                   
                 }
  
  
  // this right here, is simply displaying the tank, but in the condition that dead is false, if not the screen changes, and the tank is no longer displayed
  void display() {if (!dead) {
                      pushMatrix(); 
                    translate(x+w/2,y+h/2); 
                  rotate(rotation * HALF_PI); 
                image(playerImg, -w/2, -h/2, w,h); 
              popMatrix(); 
            update();
          } else {
         screen = 'g';
        }
      }
  

  // this function is used in move, it is simply to assign a location on the grid to check, and then checking it using a function in GameMap, 
  void collision(float nx, float ny) {
        
        // these variables decide where to check, right now it currently checks aorund the area of the tank.
        
         // is middle top of tank                    || is middle bottom
           int topX = floor((nx + w/2) / TILE_SIZE);    int bottomX = floor((nx + w/2) / TILE_SIZE);
           int topY = floor((ny) / TILE_SIZE);          int bottomY = floor((ny + h - 1) / TILE_SIZE);
         
         // is middle left                           || is middle right
           int leftX = floor((nx) / TILE_SIZE);         int rightX = floor((nx + w - 1) / TILE_SIZE);
           int leftY = floor((ny + h/2) / TILE_SIZE);   int rightY = floor((ny + h/2) / TILE_SIZE);
         // corners
           int topLeftX = floor((nx) / TILE_SIZE), topLeftY = floor((ny) / TILE_SIZE);
           
           int topRightX = floor((nx + w - 1) / TILE_SIZE), topRightY = floor((ny) / TILE_SIZE);
           
           int bottomLeftX = floor((nx) / TILE_SIZE), bottomLeftY = floor((ny + h - 1) / TILE_SIZE);
           
           int bottomRightX = floor((nx + w - 1) / TILE_SIZE), bottomRightY = floor((ny + h - 1) / TILE_SIZE);
           
           
          // this is for debugging. It was for knowing where it is checking, 
         
          /*
          stroke(1);
          //middles
            // top
          ellipse(nx+w/2, ny, 10, 10);
            // bottom
          ellipse(nx+w/2, ny+h-1, 10, 10);
            // left
          ellipse(nx, ny+h/2, 10, 10);
            // right
          ellipse(nx+w-1, ny+h/2, 10, 10);
          
          // corners
            // top left
              ellipse(nx, ny, 10, 10);
              
            // top right
              ellipse(nx+w-1, ny, 10, 10);
              
            // bottom left
              ellipse(nx, ny+h-1, 10, 10);
              
            // bottom right
              ellipse(nx+w-1, ny+h-1, 10, 10);
          */
          
          // now that we have positions to check, we can check them, using the function getTile()
            // top                            and bottom                                of tank.
              tileU = map.getTile(topX, topY);    tileB = map.getTile(bottomX, bottomY);
            // left                           and right                               of the tank.
              tileL = map.getTile(leftX, leftY);  tileR = map.getTile(rightX, rightY);
              
            // top left                                   &    top right
              tileUL = map.getTile(topLeftX, topLeftY);        tileUR = map.getTile(topRightX, topRightY);
            // bottom left                                &    bottom right
              tileBL = map.getTile(bottomLeftX, bottomLeftY);  tileBR = map.getTile(bottomRightX, bottomRightY);
          
          
   }

}
// ------------------------------
