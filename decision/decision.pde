void setup(){
  size(400,300);
  fill(203,118,122);
}

void draw(){
  background(255,236,149);
  //if the mouse is on the left
  if (mouseX < width/2)
  {
    //draw a circle
    ellipse(mouseX,mouseY,60,60);
  }
  //otherwise draw a rectangle
  else
  {
    rect(mouseX,mouseY,60,60);
  }
}
