String s = "I took the SL12 then the Elizabeth line this morning";
char splitter = ' '; // Fixed: Chars must use single quotes ''

void setup() {
  size(600, 400);
  textSize(16);
}

void draw() {
  background(34); // Clears the screen every frame so changes are visible
  
  // Split using the dynamic splitter variable
  String[] words = split(s, splitter);
  
  int y = 40;
  for (String t : words) {
    float len = t.length();
    
    // Draw the background rectangle for the text
    fill(100); // Changed from 25 to 100 so it's visible against background(34)
    len = map(len, 0, 10, 0, width - 40);
    rect(20, y - 14, len, 20); // Tweaked positioning to align nicely with text
    
    // Draw the text
    fill(255);
    text(t, 25, y);
    
    y = y + 25; // Increased spacing so the rectangles don't overlap vertically
  }
}

void keyPressed() {
  // Changes the splitter dynamically when you type a key
  splitter = key; 
}
