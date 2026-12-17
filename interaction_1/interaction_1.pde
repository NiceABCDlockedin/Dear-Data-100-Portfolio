// -- set up the things that don't change ...
  void setup() {
    size(400, 400);
    textSize(256);      // <-- try changing this
    textAlign(CENTER);  // -- It chffanges how arguments 2 and 3 used in a call to text(), are used by the method.
                         // -- This method will make these arguments define the text centre point rather than the top left.
  }
 
  // -- do these things 60 times per second ...
  void draw() {
 
    // -- clear the canvas:
    background(220,134,134);              // <-- try a different colour
    if (key=='j') {
      fill(255,0,0);
    } else {
      fill(255);
    }
    // -- show the value of the key variable in the middle of the canvas:
    text(key,width/2,height/2);   // <-- try a different position
  }
