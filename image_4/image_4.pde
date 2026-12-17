PImage pic;

void setup(){
  size(800,800);
pic = loadImage("sl12.png");
image(pic,0,0,width,width*pic.height/pic.width);

println(pic.width);
println(pic.height);
}
