PImage ceo;
int revenue = 50;
int satisfaction = 50;
int polarization = 50;
int screen = 0;
int userTrust = 50;
int userPolarization = 20;
int currentPost = 0;
int round = 1;
PImage user;
PImage ceo_profile;
PImage ceoHappy;
PImage ceoAngry;
String feedback = "Make a decision to see its impact.";

void setup(){
  size(1000, 700);
  ceo = loadImage("ceo_.png");
  ceo_profile = loadImage("ceo_profile.png");
  user = loadImage("user.png");
  ceoHappy = loadImage("happy_ceo.png");
  ceoAngry = loadImage("angry_ceo.png");
}

void draw(){
  background(15, 23, 42);
  if(screen == 0){
    drawMenu();
  } else if(screen == 1){
    drawCEO();
  }
}
void drawCEO(){
  background(15, 23, 42);
  textAlign(LEFT);
  fill(30, 41, 59);
  rect(0, 0, 1000, 90);
  if (revenue > 50) {
  image(ceoHappy, 650, 110, 320, 320);
} else if (revenue < 50) {
  image(ceoAngry, 650, 110, 320, 320);
} else {
  image(ceo_profile, 650, 110, 320, 320); }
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
  text("Promote balanced perspectives", 70, 376);fill(255);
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
  fill(148, 163, 184);
  textSize(16);
  text("Press B to return to the main menu", 30, 670);
  fill(30, 41, 59);
  rect(30, 615, 940, 35, 8);
  fill(255);
  textSize(16);
  text(feedback, 45, 638);
}

void mousePressed () {
  if(screen == 0){
  if(mouseX > 100 && mouseX < 470 && mouseY > 200 && mouseY < 600){
    screen = 1;
  } else if(mouseX > 530 && mouseX < 900 && mouseY > 200 && mouseY < 600){
    screen = 2;
  }
  return;
}
 if (screen == 1) {
  if (mouseX > 50 && mouseX < 520 && mouseY > 280 && mouseY < 330) {
    revenue = 90; satisfaction = 40;
    polarization = 80; userTrust = 30;
    feedback = "Profits rise, but political divisions deepen.";
  }
  if (mouseX > 50 && mouseX < 520 && mouseY > 345 && mouseY < 395) {
    revenue = 40; satisfaction = 75;
    polarization = 25; userTrust = 80;
    feedback = "Public trust improves, but profits decline.";
  }
}
}

void keyPressed(){
  if(key == 'b' || key == 'B'){
  screen = 0;
}
  if(key == 'r' || key == 'R'){
    revenue = 50;
    satisfaction = 50;
    polarization = 50;
  }
}

void drawMenu(){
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
