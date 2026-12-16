// stephen
class Bullet {
  float x;
  float y;
  float speed = 5;
  int dir;
  boolean active = true;

  Bullet(float startX, float startY, int startDir) { //fyi Dir is short for direction
    x = startX;
    y = startY;
    dir = startDir;
  }


  void fire() {
    if (!active) return;
    if (dir == 0) y -= speed;
    if (dir == 1) x += speed;
    if (dir == 2) y += speed;
    if (dir == 3) x -= speed;

    int col = floor(x / TILE_SIZE);
    int row = floor(y / TILE_SIZE);
    int currentTile = map.getTile(col, row);
    
    if (enemy != null && !enemy.dead && hitsTank(enemy.x, enemy.y, enemy.w, enemy.h)) {
      active = false;
      score += 10;
      enemy.dead = true;
      return;
    }
    
    if (currentTile == 1 || currentTile == 4) {
      map.setTile(col, row, 0);
      active = false;
    } else if (currentTile == 2 || currentTile == 5 || currentTile == 6) {
      active = false;
    } else if (currentTile == 3) {
      active = false;
      screen = 'g';
    }


  }

  void display() {
    if (!active) return;
    fill(255, 20, 50);
    //allows the bullet to fly diffent durections useing changes in x/y ect
    if (dir == 0 || dir == 2) {
      ellipse(x, y, 6, 12);
    } else {
      ellipse(x, y, 12, 6);
    }
  }
  boolean hitsTank(float tx, float ty, float tw, float th) {
    return (x > tx && x < tx + tw && y > ty && y < ty + th);
  }
}
