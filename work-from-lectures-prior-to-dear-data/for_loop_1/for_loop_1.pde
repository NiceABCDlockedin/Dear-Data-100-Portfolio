void setup() {
  size(1000,1000);
  fill(180,50,50,100);
  noStroke();
}

void draw(){
for (int i=0; i<9; i=i+1) {
  rect(40 + i*100, 50, 80,80);
  }
}
