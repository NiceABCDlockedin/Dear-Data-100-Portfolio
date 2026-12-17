void setup()
{
  size(400, 300);
  background(255, 236, 149);
  fill(203, 118, 122);
}
 
void draw()
{
  rect(frameCount%200, mouseY, 120, 80);
  circle(mouseX,frameCount%200,50);
}
