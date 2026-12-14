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

  void move() {
    if (dir == 0) y -= speed;
    if (dir == 1) x += speed;
    if (dir == 2) y += speed;
    if (dir == 3) x -= speed;
  }

  void display() {
    fill(255, 20, 50);
 //allows the bullet to fly diffent durections useing changes in x/y ect
    if (dir == 0 || dir == 2) {
      ellipse(x, y, 6, 12);
    } else {
      ellipse(x, y, 12, 6);
    }
  }
}
