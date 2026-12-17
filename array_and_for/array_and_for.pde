float[] diameters;            // -- Declare 'diameters' as an array of floats
 
void setup()
{
  size(1000,200);
  fill(180,50,50,100);
  noStroke();
 
  diameters = new float[500];  // -- Set the array size to 5 using the 'new' syntax 
  for (int i=0; i<diameters.length;i = i+1) {
    diameters[i] = random(1+i,50);
  }
}
 
void draw()
{
  background(255);
  float xPos = 50;
 
  for (int i=0; i<diameters.length; i = i+1)
  {
    circle(xPos,100,diameters[i]);
    xPos = xPos + 2;
  }
}
