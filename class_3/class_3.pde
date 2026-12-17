PVector screenPos;  // -- Declare a PVector object called 'screenPos' that will store a screen position.
 
void setup()
{
  size(400,400);
  stroke(150,74,50);
  fill(150,74,50);
  strokeWeight(6);
  screenPos = new PVector(width/2,height/2);    // -- Initialise screenPos - a PVector object - with two values.
}
 
void draw()
{
  background(243,142,45);
  // -- Access the 'x' and 'y' fields in the screenPos object and use them in calls to ...
  circle(screenPos.x,screenPos.y,12);             // -- circle() - to draw a circle
  line(screenPos.x,screenPos.y,mouseX,mouseY);  // -- line()   - to draw a line
}
 
void mousePressed()
{
  screenPos.x = mouseX;        // <-- this sets the x field of the screenPos PVector to the x position of the mouse (cursor)
  screenPos.y = mouseY;        // <-- this sets the y field of the screenPos PVector to the y position of the mouse (cursor)
}
