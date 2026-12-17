// -- set up the things that don't change ...
boolean isitj = false;
boolean doaclear = false;
void setup() {
  size(400, 400);
  background(220);
  textSize(18);
  fill(64);
}
 
// -- nothing in here for now - an empty draw loop ...
void draw() {
  if (doaclear) {
    if (isitj) {
      background(250,250,32);
    } else {
      background(250);
    }
 }
  doaclear = false;
  text(key,random(20,width-20),random(20,height-20));
  // -- this still runs 60 times per second!
}
 
// -- Processing calls this method whenever a key is pressed:
void keyPressed() {
  // -- put the value of 'key' in a random position on the canvas (but not near the edge):
  if (key == 'j') {
    isitj = true;
  } else {
    isitj = false;
  }
  doaclear = true;
  println(key,frameCount%width,100);
}
