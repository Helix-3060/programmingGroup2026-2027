// Lucas
class EnemyTank extends Tank {
  int dir = 2;
  Bullet enemyBullet;

  EnemyTank(float x, float y) {
    super(x, y);
    speed = 1;
  }

  void update() {
    // Move the enemy bullet and check if it hits the player.
    if (enemyBullet != null && enemyBullet.active) {
      enemyBullet.fire();

      if (enemyBullet.active &&
          enemyBullet.x >= player.x && enemyBullet.x < player.x + player.w &&
          enemyBullet.y >= player.y && enemyBullet.y < player.y + player.h) {
        enemyBullet.active = false;
        player.dead = true;
        screen = 'g';
      }

      enemyBullet.display();
    }

    if (screen != 'p' || dead) return;

    float dx = (player.x + player.w / 2) - (x + w / 2);
    float dy = (player.y + player.h / 2) - (y + h / 2);

    if (frameCount % 30 == 0) {
      // Move toward the player along the axis with the bigger gap.
      if (abs(dx) > abs(dy)) {
        if (dx > 0) dir = 1;
        else dir = 3;
      } else {
        if (dy > 0) dir = 2;
        else dir = 0;
      }

      // Shoot when lined up with the player.
      if ((abs(dx) < 10 || abs(dy) < 10) &&
          (enemyBullet == null || !enemyBullet.active)) {
        enemyBullet = new Bullet(x + w / 2, y + h / 2, dir);
        return;
      }
    }

    float oldX = x;
    float oldY = y;

    if (dir == 0) move(0, -1);
    if (dir == 1) move(1, 0);
    if (dir == 2) move(0, 1);
    if (dir == 3) move(-1, 0);

    // Pick a random direction if movement was blocked.
    if (x == oldX && y == oldY) dir = int(random(4));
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
