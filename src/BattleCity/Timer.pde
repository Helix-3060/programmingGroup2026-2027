// Example 10-5: Object-oriented timer,bradley changed, originally created by DANIEL SHIFFMAN

class Timer {
  boolean running=false; // bradley
  int savedTime; // When Timer started
  int totalTime; // How long Timer should last

  Timer(int tempTotalTime) {
    totalTime = tempTotalTime*1000;
    running = true;
  }

  // Starting the timer
  void start() {
    // When the timer starts it stores the current time in milliseconds.
    if (!running) {
      savedTime = millis();
    }
    running = true;
  }

  // The function isFinished() returns true if 5,000 ms have passed.
  // The work of the timer is farmed out to this method.
  boolean isFinished() {
    // Check how much time has passed
    int passedTime = millis() - savedTime;
    if (passedTime > totalTime) {
      running = false;
      return true;
    } else {
      return false;
    }
  }

// this added by bradley
  int getPassedTime() {
    if (running) {
      return millis()-savedTime;
    } else {return totalTime;}
  }
}
