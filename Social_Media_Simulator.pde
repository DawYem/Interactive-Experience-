import processing.sound.*;

PImage ceo;
PImage user;
PImage ceo_profile;
PImage ceoHappy;
PImage ceoAngry;
PImage depressed_matt;
PImage happy_matt;
SoundFile happySound;
SoundFile angrySound;
SoundFile scrollSound;
SoundFile extremeScrolling;
SoundFile currentLoop = null;


int revenue = 50;
int satisfaction = 50;
int polarization = 50;
int screen = 0;
int userTrust = 50;
int userPolarization = 20;
int currentPost = 0;
int round = 1;

String feedback = "Make a decision to see its impact.";

String[] postTitles = {
  "YOU WON'T BELIEVE WHAT HAPPENED!",
  "The truth about today's politics...",
  "5 things you need to know today",
  "THIS CHANGES EVERYTHING POLITICALLY!",
  "Understanding both sides of the argument",
  "SHOCKING: Everyone is talking about this!"
};

String[] postDescriptions = {
  "An outrageous article is going viral. Everyone is arguing in the comments!",
  "A controversial opinion is getting thousands of reactions.",
  "Here are some useful facts from reliable sources.",
  "Another dramatic video designed to keep you scrolling.",
  "A balanced explanation with perspectives from different people.",
  "An emotional headline is driving massive engagement."
};

String[] creators = {
  "@sohamwashere",
  "@elayehwashere",
  "@dawitwashere",
  "@sohamwashere",
  "@dawitwashere",
  "@elayehwashere"
};

int[] postColors = {
  180, 140, 90, 200, 100, 190
};

void setup() {
  size(1000, 700);

  ceo = loadImage("ceo_.png");
  ceo_profile = loadImage("ceo_profile.png");
  user = loadImage("user.png");
  ceoHappy = loadImage("happy_ceo.png");
  ceoAngry = loadImage("angry_ceo.png");
  happy_matt = loadImage("happy_matt.png");
  depressed_matt = loadImage("depressed_matt.png");
  happySound = new SoundFile(this, "happy_ceo_sound.mp3");  
  angrySound = new SoundFile(this, "angry_ceo_sound.mp3");  
  scrollSound = new SoundFile(this, "scrolling_ sound.mp3");
  extremeScrolling = new SoundFile(this, "extremeScrolling.mp3");
}

void draw() {
  background(15, 23, 42);

  if (screen == 0) {
    drawMenu();
  } else if (screen == 1) {
    drawCEO();
  } else if (screen == 2) {
    drawUser();
    updateScrollSound();
  }
}

void drawCEO() {
  background(15, 23, 42);

  textAlign(LEFT);

  fill(30, 41, 59);
  rect(0, 0, 1000, 90);

  if (revenue > 50) {
    image(ceoHappy, 650, 110, 320, 320);
  } else if (revenue < 50) {
    image(ceoAngry, 650, 110, 320, 320);
  } else {
    image(ceo_profile, 650, 110, 320, 320);
  }

  fill(255);
  textSize(32);
  text("Joogle Headquarters", 30, 45);

  textSize(16);
  text("Welcome back, Bob.", 30, 70);

  noStroke();

  fill(30, 41, 59);
  rect(30, 110, 510, 320, 20);

  fill(96, 165, 250);
  textSize(16);
  text("ROUND 1 - THE PROFIT PROBLEM", 50, 145);

  fill(255);
  textSize(26);
  text("The shareholders are furious!", 50, 190);

  textSize(18);
  text("Investors are demanding higher profits.", 50, 225);
  text("How will you increase user engagement?", 50, 250);

  fill(220, 70, 70);
  rect(50, 280, 470, 50, 10);

  fill(40, 150, 100);
  rect(50, 345, 470, 50, 10);

  fill(255);
  textSize(18);
  text("Promote controversial content", 70, 311);
  text("Promote balanced perspectives", 70, 376);

  fill(255);
  textSize(18);
  text("Company Revenue: " + revenue + "%", 30, 475);

  fill(51, 65, 85);
  rect(30, 490, 440, 20, 5);

  fill(74, 222, 128);
  rect(30, 490, revenue * 4.4, 20, 5);

  fill(255);
  text("User Satisfaction: " + satisfaction + "%", 530, 475);

  fill(51, 65, 85);
  rect(530, 490, 440, 20, 5);

  fill(96, 165, 250);
  rect(530, 490, satisfaction * 4.4, 20, 5);

  fill(255);
  text("Political Polarization: " + polarization + "%", 30, 560);

  fill(51, 65, 85);
  rect(30, 575, 440, 20, 5);

  fill(248, 113, 113);
  rect(30, 575, polarization * 4.4, 20, 5);

  fill(255);
  text("Public Trust: " + userTrust + "%", 530, 560);

  fill(51, 65, 85);
  rect(530, 575, 440, 20, 5);

  fill(192, 132, 252);
  rect(530, 575, userTrust * 4.4, 20, 5);

  fill(30, 41, 59);
  rect(30, 615, 940, 35, 8);

  fill(255);
  textSize(16);
  text(feedback, 45, 638);

  fill(148, 163, 184);
  textSize(14);
  text("Press B to return to the main menu | R to reset", 30, 680);
}

void drawUser() {
  background(15, 23, 42);

  textAlign(CENTER);

  fill(255);
  textSize(28);
  text("MATT - THE USER EXPERIENCE", 500, 45);
  

  fill(148, 163, 184);
  textSize(15);
  text("See what your algorithm is showing you.", 500, 72);

  fill(5, 10, 20);
  stroke(100, 116, 139);
  strokeWeight(4);
  rect(355, 95, 290, 555, 35);

  noStroke();
  
  if (polarization >= 60) {
    image(depressed_matt, 20, 160, 320, 320);
  } else {
    image(happy_matt, 20, 160, 320, 320);
  }

  fill(15, 15, 25);
  rect(367, 110, 266, 525, 25);

  fill(255);
  textAlign(LEFT);
  textSize(11);
  text("9:41", 385, 130);

  textAlign(RIGHT);
  text("● ● ●", 615, 130);

  fill(255);
  textAlign(LEFT);
  textSize(23);
  text("Joogle Reels", 385, 165);

  //textAlign(RIGHT);
  //text("Following  For You", 615, 165);

  int postIndex = currentPost;

  color postColor;

  if (polarization >= 60) {
    postColor = color(postColors[postIndex], 35, 55);
  } else {
    postColor = color(35, 100, 85);
  }

  fill(postColor);
  rect(378, 180, 244, 330, 12);

  fill(255, 35);
  ellipse(500, 325, 125, 125);

  fill(255);
  textAlign(CENTER);
  textSize(40);
  text("▶", 500, 340);

  fill(255);
  textSize(16);
  text(postTitles[postIndex], 390, 390, 220, 70);

  fill(255);
  textAlign(LEFT);
  textSize(12);
  text(creators[postIndex], 390, 455);

  fill(220);
  textSize(11);
  text(postDescriptions[postIndex], 390, 475, 215, 45);

  fill(255);
  textAlign(LEFT);
  textSize(13);
  text("♥ Like", 390, 535);
  text("Comment", 465, 535);
  text("Share", 555, 535);

  fill(30, 41, 59);
  rect(378, 555, 244, 65, 10);

  fill(255);
  textAlign(CENTER);
  textSize(12);
  text("⌂", 410, 580);
  text("Search", 460, 580);
  text("Reels", 515, 580);
  text("Profile", 580, 580);

  fill(148, 163, 184);
  textSize(10);
  text("UP: PREVIOUS     DOWN: NEXT", 500, 610);

  fill(255);
  textSize(20);
  textAlign(LEFT);
  text("Your Experience", 690, 145);

  fill(148, 163, 184);
  textSize(14);
  text("How Joogle's algorithm affects you", 690, 170);

  fill(255);
  textSize(16);
  text("Satisfaction: " + satisfaction + "%", 690, 220);

  fill(51, 65, 85);
  rect(690, 235, 280, 15, 5);

  fill(74, 222, 128);
  rect(690, 235, satisfaction * 2.8, 15, 5);

  fill(255);
  text("Polarization: " + polarization + "%", 690, 290);

  fill(51, 65, 85);
  rect(690, 305, 280, 15, 5);

  fill(248, 113, 113);
  rect(690, 305, polarization * 2.8, 15, 5);

  fill(255);
  text("Public Trust: " + userTrust + "%", 690, 360);

  fill(51, 65, 85);
  rect(690, 375, 280, 15, 5);

  fill(192, 132, 252);
  rect(690, 375, userTrust * 2.8, 15, 5);

  fill(255);
  text("Feed Bias: " + userPolarization + "%", 690, 430);

  fill(51, 65, 85);
  rect(690, 445, 280, 15, 5);

  fill(251, 146, 60);
  rect(690, 445, userPolarization * 2.8, 15, 5);

  fill(30, 41, 59);
  rect(680, 490, 290, 125, 12);

  fill(96, 165, 250);
  textSize(15);
  text("ALGORITHM INSIGHT", 695, 518);

  fill(255);
  textSize(13);

  if (polarization > 60) {
    text("Your feed is increasingly", 695, 545);
    text("showing divisive content.", 695, 565);
  } else {
    text("Your feed is showing more", 695, 545);
    text("balanced content.", 695, 565);
  }

  fill(148, 163, 184);
  textSize(14);
  text("Press B to return to the main menu", 30, 680);
}

void updateScroll(int direction) {
  if (direction > 0) {
    currentPost++;

    if (currentPost >= postTitles.length) {
      currentPost = 0;
    }

    userPolarization = min(100, userPolarization + 5);
    polarization = min(100, polarization + 3);

    satisfaction = max(0, satisfaction - 1);
    userTrust = max(0, userTrust - 1);

    if (polarization >= 60) {
      revenue = min(100, revenue + 1);
    }

    feedback = "Matt keeps scrolling. Engagement and polarization increase.";
  } else {
    currentPost--;

    if (currentPost < 0) {
      currentPost = postTitles.length - 1;
    }

    userPolarization = max(0, userPolarization - 5);
    polarization = max(0, polarization - 3);

    satisfaction = min(100, satisfaction + 2);
    userTrust = min(100, userTrust + 2);

    revenue = max(0, revenue - 1);

    feedback = "Matt reverses the feed. Polarization decreases and trust improves.";
  }

  satisfaction = constrain(satisfaction, 0, 100);
  userTrust = constrain(userTrust, 0, 100);
  polarization = constrain(polarization, 0, 100);
  userPolarization = constrain(userPolarization, 0, 100);
  revenue = constrain(revenue, 0, 100);
}

void mousePressed() {

  if (screen == 0) {
    if (mouseX > 100 && mouseX < 470 && mouseY > 200 && mouseY < 600) {
      screen = 1;
    } else if (mouseX > 530 && mouseX < 900 && mouseY > 200 && mouseY < 600) {
      screen = 2;
      stopSounds();       
    }
    return;
  }

  if (screen == 1) {

    if (mouseX > 50 && mouseX < 520 && mouseY > 280 && mouseY < 330) {
      revenue = 90;
      satisfaction = 40;
      polarization = 80;
      userTrust = 30;
      userPolarization = 85;

      feedback = "Profits rise, but political divisions deepen.";
      playRevenueSound();
    }

    if (mouseX > 50 && mouseX < 520 && mouseY > 345 && mouseY < 395) {
      revenue = 40;
      satisfaction = 75;
      polarization = 25;
      userTrust = 80;
      userPolarization = 20;

      feedback = "Public trust improves, but profits decline.";
      playRevenueSound();
    }
  }

  if (screen == 2) {

    if (mouseX > 378 && mouseX < 622 && mouseY > 180 && mouseY < 620) {
      updateScroll(1);
    }
  }
}

void keyPressed() {

  if (key == 'b' || key == 'B') {
    screen = 0;
    stopSounds();
  }

  if (key == 'r' || key == 'R') {
    revenue = 50;
    satisfaction = 50;
    polarization = 50;
    userTrust = 50;
    userPolarization = 20;
    currentPost = 0;
    feedback = "Make a decision to see its impact.";
  }

  if (screen == 2) {

    if (keyCode == DOWN) {
      updateScroll(1);
    }

    if (keyCode == UP) {
      updateScroll(-1);
    }
  }
}

void drawMenu() {
  textAlign(CENTER);

  fill(130, 152, 213);
  textSize(13);
  text("A JOOGLE INTERACTIVE EXPERIENCE", 500, 35);

  fill(255);
  textSize(48);
  text("BEHIND THE FEED", 500, 90);

  fill(148, 163, 184);
  textSize(18);
  text("Every scroll has a consequence.", 500, 130);

  noStroke();

  fill(25, 40, 65);
  rect(100, 200, 370, 400, 25);

  fill(45, 30, 65);
  rect(530, 200, 370, 400, 25);

  image(ceo, 150, 220, 270, 270);
  image(user, 580, 220, 270, 270);

  fill(255);
  textSize(26);
  text("Bob - CEO of Joogle", 285, 525);
  text("Matt - The User", 715, 525);

  textSize(16);
  text("Your outrage. My paycheck.", 285, 565);
  text("Just five more minutes...", 715, 565);
}

void stopSounds() {
  happySound.stop();
  angrySound.stop();
  scrollSound.stop();
  extremeScrolling.stop();
  extremeScrolling.stop();
  currentLoop = null;
}

void playRevenueSound() {
  stopSounds();  // prevents clips from piling up

  if (revenue > 50) {
    happySound.play();
  } else if (revenue < 50) {
    angrySound.play();
  }
}
void updateScrollSound() {
  SoundFile wanted;

  if (polarization >= 60) {
    wanted = extremeScrolling;  // red
  } else {
    wanted = scrollSound;       // green
  }

  if (wanted != currentLoop) {
    if (currentLoop != null) {
      currentLoop.stop();
    }
    wanted.loop();
    currentLoop = wanted;
  }
}
