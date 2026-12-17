int angle;

void setup() {
  size(500,500,P3D);
}

void draw() {
  background(255);
  stroke(255,0,0);
  strokeWeight(5.0);
  translate(160,160,160);
  pushMatrix();
  rotateX(radians(angle));
  rotateY(radians(angle));
  rotateZ(radians(angle));
  scale(0.2,4,2);
  box(60,60,60);
  angle = angle + 1;
  popMatrix();
  sphere(80);
  directionalLight(51,102,126,-1,0,0);
}
