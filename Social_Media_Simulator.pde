PImage ceo;
int revenue = 50;
int satisfaction = 50;
int polarization = 50;

void setup(){
  size(600,400);
  ceo = loadImage("ceo.png");
}
  
void draw(){
  background(240);
  image(ceo, 300, 100, 300, 400);
  fill(0);
  textSize(24);
  text("Social Media Simulator", 160, 40);

fill(100, 150, 255);
rect(50,70,230,50);

fill(100,200,100);
rect(320,70,230,50);

fill(0);
textSize(16);
text("Maximize Engagement", 80, 100);
text("Reduce Polarized Content", 340, 100);

fill(0);
text("Company Revenue", 50, 160);
fill(50,180,80);
rect(50,170,revenue*5, 25);

fill(0);
text("User Satisfaction", 50, 230);
fill(50,100,220);
rect(50,240,satisfaction*5, 25);

fill(0);
text("Political Polarization", 50, 300);
fill(220,70,70);
rect(50,310,polarization*5, 25);
}

void mousePressed () {
 if (mouseX > 50 && mouseX < 280 && 
  mouseY > 70 && mouseY < 120){
    revenue = 90;
    satisfaction = 40;
    polarization = 85;
  }
  
  if (mouseX > 320 && mouseX < 550 &&
      mouseY > 70 && mouseY < 120){
        revenue = 55;
        satisfaction = 85;
        polarization = 30;
      }
}

void keyPressed(){
  if(key == 'r' || key == 'R'){
    revenue = 50;
    satisfaction = 50;
    polarization = 50;
  }
}
