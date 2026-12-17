// -- Declare a new PImage called 'i' as a global variable:
PImage i;                 


void setup () {
    size(1000,667);
     
    // -- Load an image into the PImage object from your sketch folder:
    i = loadImage("sl12.png");
    imageMode(CENTER);

}
 
void draw() {
  background(255);
    // -- Use the 'image()' method to draw the image on the canvas (60 times per second - overkill!):
    image(i,mouseX,mouseY,width,height);
}
