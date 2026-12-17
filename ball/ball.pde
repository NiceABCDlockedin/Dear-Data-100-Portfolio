import processing.sound.*; // Import the library that does the sound handling.

SoundFile song; // The background song to play
boolean isPlaying;

class Ball {
  PVector position;  // Position of the ball.
  PVector velocity;  // Amount it moves on each redraw.
  float diameter;    // Size of ball.
  color colour;      // Colour of ball.
  boolean rebound;

  // Initialises the ball's state.
  Ball() {
    position = new PVector(width/2, height/2);
    velocity = new PVector(random(-2, 2), random(-2, 2));
    diameter = 30;
    colour = color(214, 93, 69);
    rebound = false;
  }

  // Draws the ball at its current position.
  void draw() {
    noStroke();
    fill(colour);
    circle(position.x, position.y, diameter);
  }

  // Moves the ball according to its current velocity.
  void move() {
    position.x = position.x + velocity.x;
    position.y = position.y + velocity.y;
    rebound = false;
    
    // Check left boundary
    if (position.x < diameter/2) {
      velocity.x *= -1; // Fixed: Multiplied by a number, not a string
      position.x = diameter/2; // Keeps the ball from getting stuck in the wall
      rebound = true;
    }
    // Check right boundary
    else if (position.x > width - diameter/2) {
      velocity.x *= -1; // Fixed
      position.x = width - diameter/2; 
      rebound = true;
    }
    
    // Check top boundary
    if (position.y < diameter/2) {
      velocity.y *= -1; // Fixed
      position.y = diameter/2; 
      rebound = true;
    }
    // Check bottom boundary
    else if (position.y > height - diameter/2) {
      velocity.y *= -1; // Fixed
      position.y = height - diameter/2; 
      rebound = true;
    }
  }
}

Ball ball;
SoundFile boing;

void setup() {
  size(400, 300);
  ball = new Ball();
  
  // Note: Ensure these files are saved in your sketch's "data" folder
  song = new SoundFile(this, "External Doubt.mp3");
  song.play();
  
  boing = new SoundFile(this, "boing.wav");
  isPlaying = true;
}

void draw() {
  background(254, 244, 232);
  ball.draw();
  ball.move();
  
  if (ball.rebound) {
    boing.play();
  }
}
