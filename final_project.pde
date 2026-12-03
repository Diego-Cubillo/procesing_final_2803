int scene = 1;

boolean usedAI = false;
boolean homeworkCompleted = false;

int homeworkGrade = 0;
int examGrade = 0;

int startTime = 0;

String answer = "";
String feedback = "";

void setup() {
  size(1000, 650);
  textFont(createFont("Arial", 24));
}

void draw() {
  background(24, 35, 55);

  switch(scene) {
  case 1:
    scene1();
    break;
  case 2:
    scene2();
    break;
  case 3:
    scene3();
    break;
  case 4:
    scene4();
    break;
  case 5:
    scene5();
    break;
  case 6:
    scene6();
    break;
  case 7:
    scene7();
    break;
  }
}

void changeScene(int nextScene) {
  scene = nextScene;
  startTime = millis();
  answer = "";
  feedback = "";
}

void scene1() {
  drawTitle("One minute before midnight");

  // Floor
  fill(65, 55, 50);
  rect(0, 420, width, 230);

  // Clock
  fill(10, 15, 25);
  rect(70, 100, 200, 75, 10);

  fill(255, 90, 90);
  textAlign(CENTER, CENTER);
  textSize(35);
  text("11:59 PM", 170, 137);

  // Desk
  fill(130, 90, 60);
  rect(480, 350, 380, 25);
  rect(500, 375, 20, 130);
  rect(820, 375, 20, 130);

  // Monitor
  fill(10);
  rect(550, 150, 260, 170, 8);

  fill(70, 150, 110);
  rect(560, 160, 240, 150);

  fill(100, 180, 130);
  triangle(560, 310, 650, 190, 750, 310);

  fill(50);
  rect(665, 320, 30, 30);

  // Student
  drawStudent(350, 320);

  dialogue(
    "Student",
    "Oh shoot, I totally forgot about my assignment!"
    );

  drawHint("Click anywhere to continue");
}

void scene2() {
  drawTitle("Math Assignment");

  drawEquation(150);

  // AI option
  drawButton(140, 230, 320, 210, "");

  // Computer
  fill(15, 25, 40);
  rect(215, 255, 170, 100, 8);

  fill(100, 180, 255);
  textAlign(CENTER, CENTER);
  textSize(40);
  text("AI", 300, 305);

  fill(170);
  rect(200, 360, 200, 10, 3);

  fill(255);
  textSize(24);
  text("Use AI", 300, 410);

  // Manual option
  drawButton(540, 230, 320, 210, "");

  // Paper
  fill(250);
  rect(655, 250, 90, 125, 3);

  stroke(130);
  for (int i = 270; i < 365; i += 15) {
    line(670, i, 730, i);
  }
  noStroke();

  fill(255);
  textSize(24);
  text("Do it myself", 700, 410);

  dialogue(
    "Student",
    "Hmm... what should I do? If I turn the homework "
    + "in late, I will have a late penalty..."
    );
}

void scene3() {
  drawTitle("Completing the homework");

  if (usedAI) {
    drawAIHomework();
  } else {
    drawManualHomework();
  }
}

void drawAIHomework() {
  homeworkGrade = 100;
  homeworkCompleted = true;

  drawEquation(140);

  fill(40, 60, 85);
  rect(200, 200, 600, 180, 15);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(24);
  text("AI Response", 500, 240);

  fill(100, 230, 160);
  textSize(45);
  text("x = 28", 500, 310);

  drawGrade(homeworkGrade, 500, 440);

  dialogue(
    "Student",
    "Phew! That was a close one... But I got a 100%! "
    + "Back to playing video games!"
    );

  drawHint("Press RIGHT ARROW to continue");
}

void drawManualHomework() {
  drawEquation(140);

  if (!homeworkCompleted) {
    int remaining = getRemainingTime(10);

    drawTimer(remaining, 500, 220);
    drawAnswerBox(350, 300);

    fill(255, 120, 120);
    textAlign(CENTER, CENTER);
    textSize(20);
    text(feedback, 500, 400);

    dialogue(
      "Student",
      "I need to solve this before the deadline!"
      );

    drawHint("Type your answer and press ENTER");
  } else {
    drawGrade(homeworkGrade, 500, 300);

    if (homeworkGrade == 50) {
      dialogue(
        "Student",
        "Aw man, I missed the deadline. "
        + "At least I learned the material for the exam!"
        );
    } else {
      dialogue(
        "Student",
        "I managed to finish on time and learned "
        + "how to solve the problem!"
        );
    }

    drawHint("Press RIGHT ARROW to continue");
  }
}

void scene4() {
  drawTitle("Exam Day");

  int remaining = getRemainingTime(5);

  drawEquation(160);
  drawTimer(remaining, 500, 240);
  drawAnswerBox(350, 320);

  dialogue(
    "Student",
    "Test day! Not sure how I'll do, "
    + "but I'll try my best!"
    );

  drawHint("Only ONE attempt. Press ENTER to submit");

  if (millis() - startTime >= 5000) {
    examGrade = 0;
    changeScene(5);
  }
}

void scene5() {
  drawTitle("Exam Results");

  drawGrade(examGrade, 500, 260);

  if (examGrade == 100) {
    dialogue(
      "Student",
      "Oh! I know how to do this. That was easy."
      );
  } else {
    dialogue(
      "Student",
      "I don't know how to do this... Aw man, I failed."
      );
  }

  drawHint("Press RIGHT ARROW to continue");
}

void scene6() {
  drawTitle("Final Course Grade");

  float finalGrade =
    homeworkGrade * 0.1 + examGrade * 0.9;

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(25);

  text("Homework (10%): " + homeworkGrade + "%", 500, 150);
  text("Exam (90%): " + examGrade + "%", 500, 200);

  drawGrade(round(finalGrade), 500, 330);

  drawButton(400, 460, 200, 70, "WHY?");

  drawHint("Click WHY? to understand your results");
}

void scene7() {
  drawTitle("What does research tell us?");

  // Expert character
  drawStudent(150, 250);

  // Information panel
  fill(40, 60, 85);
  rect(280, 100, 650, 360, 15);

  fill(100, 230, 160);
  textAlign(CENTER, CENTER);
  textSize(65);
  text("+48%", 605, 165);

  fill(255);
  textSize(23);
  text("Practice performance", 605, 225);

  fill(255, 100, 100);
  textSize(65);
  text("-17%", 605, 310);

  fill(255);
  textSize(23);
  text("Independent exam performance", 605, 370);

  textSize(16);
  fill(180);
  text("Bastani et al. (2025)", 605, 425);

  dialogue(
    "Expert",
    "AI can improve immediate performance, but relying "
    + "on it for answers may undermine independent learning."
    );

  drawHint("Press R to restart the game");
}

void mousePressed() {
  if (scene == 1) {
    changeScene(2);
  } else if (scene == 2) {

    if (isInside(140, 230, 320, 210)) {
      usedAI = true;
      changeScene(3);
    } else if (isInside(540, 230, 320, 210)) {
      usedAI = false;
      changeScene(3);
    }
  } else if (scene == 6) {
    if (isInside(400, 460, 200, 70)) {
      changeScene(7);
    }
  }
}

boolean isInside(int x, int y, int w, int h) {
  return mouseX >= x && mouseX <= x + w
    && mouseY >= y && mouseY <= y + h;
}

void keyPressed() {

  // Restart game
  if (scene == 7 && (key == 'r' || key == 'R')) {
    resetGame();
    return;
  }

  // Advance scenes
  if (keyCode == RIGHT) {

    if (scene == 3 && homeworkCompleted) {
      changeScene(4);
    } else if (scene == 5) {
      changeScene(6);
    }

    return;
  }

  // Check whether the user can enter an answer
  boolean manualHomework =
    scene == 3 && !usedAI && !homeworkCompleted;

  boolean exam = scene == 4;

  if (manualHomework || exam) {

    if (key >= '0' && key <= '9') {
      if (answer.length() < 6) {
        answer += key;
      }
    } else if (key == BACKSPACE) {
      if (answer.length() > 0) {
        answer = answer.substring(0, answer.length() - 1);
      }
    } else if (key == ENTER || key == RETURN) {

      if (manualHomework) {
        submitHomework();
      } else if (exam) {
        submitExam();
      }
    }
  }
}

void submitHomework() {
  if (answer.equals("28")) {

    if (millis() - startTime < 10000) {
      homeworkGrade = 100;
    } else {
      homeworkGrade = 50;
    }

    homeworkCompleted = true;
    feedback = "";
  } else {
    feedback = "Incorrect! Try again.";
    answer = "";
  }
}

void submitExam() {
  if (answer.equals("28") &&
    millis() - startTime < 5000) {

    examGrade = 100;
  } else {
    examGrade = 0;
  }

  changeScene(5);
}

void resetGame() {
  usedAI = false;
  homeworkCompleted = false;

  homeworkGrade = 0;
  examGrade = 0;

  changeScene(1);
}

void drawTitle(String title) {
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(36);
  text(title, width / 2, 50);
}

void drawEquation(int y) {
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(32);
  text("Solve for x:  3x + 24 = 164 - 2x", 500, y);
}

void drawHint(String message) {
  fill(170, 185, 205);
  textAlign(CENTER, CENTER);
  textSize(17);
  text(message, width / 2, 625);
}

void drawButton(int x, int y, int w, int h, String label) {
  noStroke();

  if (isInside(x, y, w, h)) {
    fill(65, 105, 165);
  } else {
    fill(40, 65, 100);
  }

  rect(x, y, w, h, 12);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(25);
  text(label, x + w / 2, y + h / 2);
}

void drawGrade(int grade, int x, int y) {
  if (grade >= 90) {
    fill(100, 230, 160);
  } else if (grade >= 50) {
    fill(255, 200, 80);
  } else {
    fill(255, 100, 100);
  }

  textAlign(CENTER, CENTER);
  textSize(80);
  text(grade + "%", x, y);
}

void drawAnswerBox(int x, int y) {
  fill(245);
  rect(x, y, 300, 65, 8);

  fill(25, 35, 55);
  textAlign(LEFT, CENTER);
  textSize(30);

  String cursor = "";

  if (millis() / 500 % 2 == 0) {
    cursor = "|";
  }

  text("x = " + answer + cursor, x + 20, y + 32);
}

int getRemainingTime(int duration) {
  int elapsed = (millis() - startTime) / 1000;

  return max(0, duration - elapsed);
}

void drawTimer(int remaining, int x, int y) {
  textAlign(CENTER, CENTER);
  textSize(45);

  if (remaining == 0) {
    fill(255, 70, 70);
    text("LATE", x, y);
  } else if (remaining <= 3) {

    // Blinking effect
    if (millis() / 250 % 2 == 0) {
      fill(255, 70, 70);
      text("00:" + nf(remaining, 2), x, y);
    }
  } else {
    fill(255);
    text("00:" + nf(remaining, 2), x, y);
  }
}

void dialogue(String speaker, String message) {
  noStroke();

  fill(10, 18, 30);
  rect(30, 510, 940, 90, 12);

  fill(100, 180, 255);
  textAlign(LEFT, TOP);
  textSize(20);
  text(speaker, 50, 520);

  fill(255);
  textSize(20);
  text(message, 50, 550, 900, 48);
}

void drawStudent(int x, int y) {
  pushMatrix();
  translate(x, y);

  noStroke();

  // Body
  fill(70, 115, 190);
  rect(-40, 20, 80, 100, 15);

  // Head
  fill(235, 190, 145);
  ellipse(0, -20, 85, 95);

  // Hair
  fill(65, 40, 25);
  arc(0, -38, 88, 65, PI, TWO_PI);

  // Eyes
  fill(30);
  ellipse(-16, -22, 8, 10);
  ellipse(16, -22, 8, 10);

  // Mouth
  noFill();
  stroke(90, 50, 40);
  strokeWeight(3);
  arc(0, -5, 25, 15, 0, PI);

  noStroke();
  popMatrix();
}
