//lucas
class EnemyTank extends Tank {
  
  int dir = 2;

  EnemyTank(float x, float y) {
    super(x, y);
    speed = 1;
  }

  void update() {
    if (dead) return;
    if (frameCount % 60 == 0) {
      if (abs(player.x - x) > abs(player.y - y)) {
        if (player.x > x) dir = 1;
        else dir = 3;
      } else {
        if (player.y > y) dir = 2;
        else dir = 0;
      }
    }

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

  void display() {
    if (dead) return;
    pushMatrix();
    translate(x + w/2, y + h/2);
    rotate(dir * HALF_PI);
    image(enemyBasicImg, -w/2, -h/2, w, h);
    popMatrix();
  }
}
