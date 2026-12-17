// -- A global variable - an array of Strings
String[] names; // <-- This is where we will store lines of data from the text file.
 
void setup()
{
  size(800, 500);
  fill(64);
  textSize(16);            // <-- try changing the size of any text added with text();
  textAlign(LEFT,CENTER);  // <-- changes text alignment
 
  // -- load the text from the file into the array:
  names = loadStrings("namesData.txt"); // <-- or "https://jsndyks.github.io/cc26/data/namesData.txt"
}
 
void draw()
{
  background(255);
 
  // -- loop through all of the elements in array 'names[]' here :
  for (int lineNum=0; lineNum<names.length; lineNum++) {
 
    // -- add println() or text() in the loop :
    fill(64);
    text(names[lineNum], 20+lineNum, 20+lineNum*20);  // <-- positions of text vary with lineNum
     
    // -- split()
     String [] toks = split(names[lineNum],",");
     text(toks[0], 20+lineNum, 20+lineNum*20); 
    // -- float()  -> 1, 4
    fill(255,128,64,160);
    float bar = float(toks[1]);
    bar = map(bar,1945,10,2026,width/2);
    // -- map()
  }
 
  // -- stop the draw() loop for now :
  noLoop(); // <-- we don't need to print this 60 times per second!
}
