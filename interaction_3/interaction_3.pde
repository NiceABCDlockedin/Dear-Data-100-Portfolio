float x, y, r;                                     // <-- variables define the shape
boolean isYellow, isRed, isInside, showMousePos;   // <-- variables capture the state
 
void setup () {
  size(600, 600);
  x = random(width*0.1, width*0.9); // <-- position in x is random, not at edge
  y = random(width*0.1, width*0.9); // <-- position in y is random, not at edge                // <-- radius is random, not tiny, not huge
}
 
void draw () {
  r = random(40, 80);
  if (isYellow) {
    background(255,255,32);
  } else {
    background(256);
  }
  // -- if inside : circle isOrange :
   if(dist(x,y,mouseX,mouseY) < r/2) {
     fill(255,128,64);
   } else {
     fill(64);
   }
  ellipse (x, y, r, r);
}
 
void mouseClicked() {
  // -- move ellipse - to mouseY,mouseX
  x = mouseY;
  y = mouseX;
  // -- if inside : isRed
  if (isInside) {
    isRed = true;
  }
  background(255,0,0);
}
 
void mousePressed() {
  // -- background isYellow
 isYellow = !isYellow;
}
 
void mouseReleased() {
}
 
void mouseMoved() {
  // -- showMousePos
 
  // -- isInside?
}
 
void mouseDragged() {
  // -- move ellipse : to mouseX,mouseY
  x = mouseX;
  y = mouseY;
}
