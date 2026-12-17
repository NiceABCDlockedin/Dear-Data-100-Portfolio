PImage img;
boolean needsSaving = true;
ArrayList<PVector> clicks;

void setup() {
  size(660, 370);
  img = loadImage("sl12.png");
  clicks = new ArrayList<PVector>();
}

void draw() {
  image(img, 0, 0);
  
  // Loop through all saved clicks and draw a circle for each one
  fill(255);
  noStroke();
  for (int i = 0; i < clicks.size(); i++) {
    PVector c = clicks.get(i);
    circle(c.x, c.y, 50);
  if (needsSaving) {
    save("sl12_"+(clicks.size()-1)+".png");
    needsSaving = false;
  }
 }
}

void mousePressed() {
  clicks.add(new PVector(mouseX, mouseY));
}
