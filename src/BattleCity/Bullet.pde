// Stephen
class Bullet {
  float x, y;
  float speed = 5;
  int dir;
  boolean active = true;
  boolean firedByEnemy = false;

  Bullet(float startX, float startY, int startDir) {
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
    int tile = map.getTile(col, row);

    // Only player bullets can hit the enemy tank.
    if (!firedByEnemy && enemy != null && !enemy.dead &&
        hitsTank(enemy.x, enemy.y, enemy.w, enemy.h)) {
      active = false;
      enemy.dead = true;
      score += 10;
      return;
    }

    if (tile == 1 || tile == 4) {
      map.setTile(col, row, 0);
      active = false;
    } else if (tile == 2 || tile == 5 || tile == 6) {
      active = false;
    } else if (tile == 3) {
      active = false;
      // The base stops enemy bullets.
      if (!firedByEnemy) screen = 'g';
    }
  }

  boolean hitsTank(float tx, float ty, float tw, float th) {
    return x > tx && x < tx + tw && y > ty && y < ty + th;
  }

  void display() {
    if (!active) return;

    fill(255, 20, 50);
    if (dir == 0 || dir == 2) {
      ellipse(x, y, 6, 12);
    } else {
      ellipse(x, y, 12, 6);
    }
  }
}
