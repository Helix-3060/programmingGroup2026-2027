//stephen
class StartScreen {
  char screen; // 's' = start, 'p' = play, 'g' = game over, 'w' = win so yall understand

// runs the objects once when first ran progect 
  StartScreen() {
    screen = 's'; // please dont change this this is so it starts on this
  }

  void display(int score) {
    fill(255);
    textSize(20);

    switch (screen) {
      case 's':
        drawStart();
        break;
      case 'p':
        drawPlay(score);
        break;
      case 'g':
        drawGameOver(score);
        break;
      case 'w':
        drawWin(score);
        break;
    }
  }

  void drawStart() {
    text("Press SPACE to start", 30, 50);
  }

  void drawPlay(int score) {
    text("Playing", 30, 50);
    drawScorePanel(score);
  }

  void drawScorePanel(int score) {
    text("Score: " + score, 30, 85);
  }

  void drawGameOver(int score) {
    text("Game Over. Final score: " + score, 30, 50);
  }

  void drawWin(int score) {
    text("You win! Final score: " + score, 30, 50);
  }

  
  void handleKeyPressed() {
    if (screen == 's' && key == ' ') {
      screen = 'p';
    } 
    
    else if ((screen == 'g' || screen == 'w') && (key == 'r' || key == 'R')) {
      screen = 's';
    }
  }
}
