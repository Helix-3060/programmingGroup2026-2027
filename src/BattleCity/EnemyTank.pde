// Lucas
class EnemyTank extends Tank {
  int dir = 2;
  int nextShotFrame = 0;
  Bullet enemyBullet;

  EnemyTank(float x, float y) {
    super(x, y);
    speed = 1;
  }

  void update() {
    // Move the bullet and check if it hits the player.
    if (enemyBullet != null && enemyBullet.active) {
      enemyBullet.fire();
      if (enemyBullet.active &&
          enemyBullet.hitsTank(player.x, player.y, player.w, player.h)) {
        enemyBullet.active = false;
        player.dead = true;
        screen = 'g';
      }
      enemyBullet.display();
    }

    if (dead || screen != 'p') return;

    // Turn toward the player once per second.
    if (frameCount % 60 == 0) {
      if (abs(player.x - x) > abs(player.y - y)) {
        if (player.x > x) dir = 1;
        else dir = 3;
      } else {
        if (player.y > y) dir = 2;
        else dir = 0;
      }
    }

    // Stop for one frame when firing.
    if (shootAtPlayer()) return;

    float oldX = x;
    float oldY = y;

    if (dir == 0) move(0, -1);
    if (dir == 1) move(1, 0);
    if (dir == 2) move(0, 1);
    if (dir == 3) move(-1, 0);

    if (x == oldX && y == oldY) {
      dir = int(random(4));
    }
  }

  boolean shootAtPlayer() {
    if (frameCount < nextShotFrame) return false;
    if (enemyBullet != null && enemyBullet.active) return false;

    float cx = x + w / 2;
    float cy = y + h / 2;
    float dx = player.x + player.w / 2 - cx;
    float dy = player.y + player.h / 2 - cy;

    // Aim when the tanks line up vertically or horizontally.
    if (abs(dx) < 12 && abs(dy) >= 12) {
      if (dy < 0) dir = 0;
      else dir = 2;
    } else if (abs(dy) < 12 && abs(dx) >= 12) {
      if (dx > 0) dir = 1;
      else dir = 3;
    } else {
      return false;
    }

    enemyBullet = new Bullet(cx, cy, dir);
    enemyBullet.firedByEnemy = true;
    nextShotFrame = frameCount + 60;
    return true;
  }

  void display() {
    if (dead) return;

    pushMatrix();
    translate(x + w / 2, y + h / 2);
    rotate(dir * HALF_PI);
    image(enemyBasicImg, -w / 2, -h / 2, w, h);
    popMatrix();
  }
}
