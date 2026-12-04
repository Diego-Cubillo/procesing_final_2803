int scene = 1;

int homeworkMethod = 0; // 0 = Manual, 1 = AI, 2 = AI Tutor
boolean homeworkCompleted = false;
int homeworkGrade = 0;

int examGrade = 0;

int startTime = 0;
int TIME_LIMIT = 10000;

String answer = "";
String feedback = "";

void setup() {
  size(1000, 650);
}

void draw() {
  background(24, 35, 55);

  switch(scene) {
    case 1: scene1(); break;
    case 2: scene2(); break;
    case 3: scene3(); break;
    case 4: scene4(); break;
    case 5: scene5(); break;
    case 6: scene6(); break;
    case 7: scene7(); break;
  }
}


void changeScene(int nextScene) {
  scene = nextScene;
  startTime = millis();
  answer = "";
  feedback = "";
}

// SCENE 1: Introduction
void scene1() {
  drawTitle("One minute before midnight");

  drawFloor();
  drawClock();
  drawDesk();
  drawMonitor();
  drawStudent(350, 320);

  dialogue("Student", "Oh shoot, I totally forgot about my assignment!");
  drawText("Click anywhere to continue", 500, 625, 17, color(180));
}


// SCENE 2: Choose homework method
void scene2() {
  drawTitle("Math Assignment");

  drawButton(50, 230, 280, 210, "");
  drawButton(360, 230, 280, 210, "");
  drawButton(670, 230, 280, 210, "");

  // Regular AI
  drawComputer(190, "AI", color(100, 180, 255));
  drawText("Use AI", 190, 410, 24, color(255));

  // AI Tutor
  drawComputer(500, "AI TUTOR", color(100, 230, 160));
  drawText("Specialized AI Tutor", 500, 410, 24, color(255));

  // Manual homework
  drawPaper();
  drawText("Do it myself", 810, 410, 24, color(255));

  dialogue("Student", "Hmm... what should I do? If I turn the homework in late, I will have a late penalty...");
}

// SCENE 3: Complete homework
void scene3() {
  drawTitle("Completing the homework");
  drawText("Solve for x: 3x + 24 = 164 - 2x", 500, 120, 32, color(255));

  // Display homework results
  if (homeworkCompleted) {
    drawGrade(homeworkGrade, 500, 300);

    if (homeworkMethod == 1) {
      dialogue("Student", "Phew! I got 100%! Back to playing video games!");
    } else if (homeworkGrade == 50) {
      dialogue("Student", "I missed the deadline, but I learned the material!");
    } else {
      dialogue("Student", "I finished on time and learned the material!");
    }

    drawText("Press RIGHT ARROW to continue", 500, 625, 17, color(180));
    return;
  }

  // Additional help from the AI Tutor
  if (homeworkMethod == 2) {
    fill(color(40, 60, 85));
    rect(200, 160, 600, 180, 15);

    drawText("AI Tutor", 500, 190, 24, color(100, 230, 160));
    drawText("3x + 2x = 164 -n  24", 500, 235, 30, color(255));
    drawText("5x = 140", 500, 275, 30, color(255));
    drawText("Can you isolate x now?", 500, 315, 20, color(100, 230, 160));

    dialogue("Student", "The AI tutor helped me! Now I just need to isolate x.");

  } else {
    dialogue("Student", "I need to solve this before the deadline!");
  }

  // Shared by manual homework and AI Tutor
  drawTimer(500, 375);
  drawAnswerBox(350, 410);
  drawText(feedback, 500, 490, 18, color(255, 100, 100));

  drawText("Type your answer and press ENTER", 500, 625, 17, color(180));
}


// SCENE 4: Exam
void scene4() {
  drawTitle("Exam Day");
  drawText("Solve for x: 3x + 24 = 164 - 2x", 500, 160, 32, color(255));

  drawTimer(500, 240);
  drawAnswerBox(350, 320);

  dialogue("Student", "Test day! Not sure how I'll do, but I'll try my best!");
  drawText("Only ONE attempt. Press ENTER to submit", 500, 625, 17, color(180));

  if (millis() - startTime >= TIME_LIMIT) {
    examGrade = 0;
    changeScene(5);
  }
}


// SCENE 5: Exam results
void scene5() {
  drawTitle("Exam Results");
  drawGrade(examGrade, 500, 260);

  if (examGrade == 100) {
    dialogue("Student", "Oh! I know how to do this. That was easy.");
  } else {
    dialogue("Student", "I don't know how to do this... Aw man, I failed.");
  }

  drawText("Press RIGHT ARROW to continue", 500, 625, 17, color(180));
}


// SCENE 6: Final grade
void scene6() {
  drawTitle("Final Course Grade");

  int finalGrade = round(homeworkGrade * 0.1 + examGrade * 0.9);

  drawText("Homework (10%): " + homeworkGrade + "%", 500, 150, 25, color(255));
  drawText("Exam (90%): " + examGrade + "%", 500, 200, 25, color(255));

  drawGrade(finalGrade, 500, 330);
  drawButton(400, 460, 200, 70, "WHY?");

  drawText("Click WHY? to understand your results", 500, 625, 17, color(180));
}


// SCENE 7: Research
void scene7() {
  drawTitle("What does research tell us?");
  drawStudent(140, 250);

  fill(color(40, 60, 85));
  rect(250, 100, 700, 360, 15);

  // Column divider
  stroke(130, 150, 175);
  line(600, 120, 600, 410);
  noStroke();

  // Unrestricted AI
  drawText("Unrestricted AI", 425, 135, 28, color(255));
  drawText("+48%", 425, 200, 58, color(100, 230, 160));
  drawText("Practice performance", 425, 250, 21, color(255));
  drawText("-17%", 425, 320, 58, color(255, 100, 100));
  drawText("Exam performance", 425, 370, 21, color(255));

  // AI Tutor
  drawText("AI Tutor", 775, 135, 28, color(255));
  drawText("+127%", 775, 200, 58, color(100, 230, 160));
  drawText("Practice performance", 775, 250, 21, color(255));
  drawText("No significant change", 775, 320, 26, color(180));
  drawText("Exam performance", 775, 370, 21, color(255));

  drawText("Bastani et al. (2025) - Compared to the control group",
    600, 425, 16, color(180));

  dialogue("Expert", "Both AI tools improved practice performance, but unrestricted AI harmed independent exam performance. AI tutors largely avoided this effect.");

  drawText("Press R to restart the game", 500, 625, 17, color(180));
}


// MOUSE INPUT
void mousePressed() {
  if (scene == 1) {
    changeScene(2);

  } else if (scene == 2) {

    if (isInside(50, 230, 280, 210)) {
      homeworkMethod = 1;
      homeworkGrade = 100;
      homeworkCompleted = true;

    } else if (isInside(360, 230, 280, 210)) {
      homeworkMethod = 2;

    } else if (isInside(670, 230, 280, 210)) {
      homeworkMethod = 0;

    } else {
      return;
    }

    changeScene(3);

  } else if (scene == 6 && isInside(400, 460, 200, 70)) {
    changeScene(7);
  }
}


// KEYBOARD INPUT
void keyPressed() {
  // Restart
  if (scene == 7 && (key == 'r' || key == 'R')) {
    resetGame();
    return;
  }

  // Advance scenes
  if (keyCode == RIGHT) {
    if ((scene == 3 && homeworkCompleted) || scene == 5) {
      changeScene(scene + 1);
    }
    return;
  }

  // Only accept answers during homework or exam
  boolean doingHomework = (scene == 3 && !homeworkCompleted);

  if (!doingHomework && scene != 4) {
    return;
  }

  if (key >= '0' && key <= '9' && answer.length() < 6) {
    answer += key;

  } else if (key == BACKSPACE && answer.length() > 0) {
    answer = answer.substring(0, answer.length() - 1);

  } else if (key == ENTER || key == RETURN) {
    if (doingHomework) {
      submitHomework();
    } else {
      submitExam();
    }
  }
}


// GRADING
void submitHomework() {
  if (!answer.equals("28")) {
    feedback = "Incorrect! Try again.";
    answer = "";
    return;
  }

  if (millis() - startTime < TIME_LIMIT) {
    homeworkGrade = 100;
  } else {
    homeworkGrade = 50;
  }

  homeworkCompleted = true;
}


void submitExam() {
  if (answer.equals("28") && millis() - startTime < TIME_LIMIT) {
    examGrade = 100;
  } else {
    examGrade = 0;
  }

  changeScene(5);
}


void resetGame() {
  homeworkMethod = 0;
  homeworkCompleted = false;
  homeworkGrade = 0;
  examGrade = 0;

  changeScene(1);
}


// ------------- DRAWING HELPER FUNCTIONS ------------- // 

void drawText(String message, int x, int y, int size, color c) {
  fill(c);
  textAlign(CENTER, CENTER);
  textSize(size);
  text(message, x, y);
}

void drawTitle(String title) {
  drawText(title, 500, 50, 36, color(255));
}

boolean isInside(int x, int y, int w, int h) {
  return mouseX >= x && mouseX <= x + w
    && mouseY >= y && mouseY <= y + h;
}

void drawButton(int x, int y, int w, int h, String label) {
  noStroke();

  if (isInside(x, y, w, h)) {
    fill(65, 105, 165);
  } else {
    fill(color(40, 60, 85));
  }

  rect(x, y, w, h, 12);
  drawText(label, x + w / 2, y + h / 2, 25, color(255));
}

void drawComputer(int x, String label, color c) {
  fill(15, 25, 40);
  rect(x - 85, 255, 170, 100, 8);

  fill(170);
  rect(x - 100, 360, 200, 10, 3);

  drawText(label, x, 305, 30, c);
}

void drawGrade(int grade, int x, int y) {
  color gradeColor;

  if (grade >= 90) {
    gradeColor = color(100, 230, 160);
  } else if (grade >= 50) {
    gradeColor = color(255, 200, 80);
  } else {
    gradeColor = color(255, 100, 100);
  }

  drawText(grade + "%", x, y, 80, gradeColor);
}


void dialogue(String speaker, String message) {
  noStroke();
  fill(10, 18, 30);
  rect(30, 510, 940, 90, 12);

  textAlign(LEFT, TOP);
  textSize(20);

  fill(color(100, 180, 255));
  text(speaker, 50, 520);

  fill(color(255));
  text(message, 50, 550, 900, 48);
}

void drawAnswerBox(int x, int y) {
  fill(245);
  rect(x, y, 300, 65, 8);

  fill(25, 35, 55);
  textAlign(LEFT, CENTER);
  textSize(30);
  text("x = " + answer + "|", x + 20, y + 32);
}

void drawTimer(int x, int y) {
  int elapsed = (millis() - startTime) / 1000;
  int remaining = max(0, TIME_LIMIT / 1000 - elapsed);

  if (remaining == 0) {
    drawText("LATE", x, y, 45, color(255, 100, 100));
  } else if (remaining <= 3) {
    drawText("00:" + nf(remaining, 2), x, y, 45, color(255, 100, 100));
  } else {
    drawText("00:" + nf(remaining, 2), x, y, 45, color(255));
  }
}

void drawPaper() {
  fill(250);
  rect(765, 250, 90, 125, 3);

  stroke(130);
  for (int i = 270; i < 365; i += 15) {
    line(780, i, 840, i);
  }
  noStroke();
}

void drawFloor() {
  fill(65, 55, 50);
  rect(0, 420, width, 230);
}

void drawClock(){
  fill(10, 15, 25);
  rect(70, 100, 200, 75, 10);
  drawText("11:59 PM", 170, 137, 35, color(255, 100, 100));
}

void drawDesk() {
  fill(130, 90, 60);
  rect(480, 350, 380, 25);
  rect(500, 375, 20, 130);
  rect(820, 375, 20, 130);
}

void drawMonitor() {
  fill(10);
  rect(550, 150, 260, 170, 8);
  fill(70, 150, 110);
  rect(560, 160, 240, 150);
  fill(100, 180, 130);
  triangle(560, 310, 650, 190, 750, 310);
  fill(50);
  rect(665, 320, 30, 30);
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
  stroke(90, 50, 25);
  strokeWeight(3);
  arc(0, -5, 25, 15, 0, PI);

  noStroke();
  strokeWeight(1);
  popMatrix();
}