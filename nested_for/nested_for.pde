void setup(){
  size(1500,1500);
}

void draw(){
for (int i = 0; i < 10; i = i+1) {
  for (int a = 0; a < 10; a = a+1) {
    rect(40+a*100,50+i*40,80,80);
  }
}
}
