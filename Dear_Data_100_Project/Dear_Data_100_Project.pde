//Here I am defining all the variable names that I will be using. table represents the variable to store the CSV file I am loading in to Processing.
//The String variables are used to store all data from all the rows in the CSV file and I have defined them here so that they can be global and accessed through the entire program.
//Each variable uses the same name as the column in the CSV file so that it is easy to understand which variable relates to which row in the CSV file.
//I am using LocalDate and LocalTime as well as the formatter to ensure my data for time and date is stored as such and not as a String.
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import processing.sound.*;

Table table;
int[] ids;
LocalDate[] dates;
String[] types;
LocalTime[] touchIns;
String[] statuses;
LocalTime[] touchOuts;
String[] reasons;
//I am using a final data type to restrict changes to these variables below as they are used to control the volume of the music.
final float interactionSoundVolume = 0.35;
final float musicToInteractionVolume = 0.8;
SoundFile music;
SoundFile interactionSound;
//This boolean variable determines if the user is interacting with the balls or not by hovering their mouse over the balls.
boolean wasInteracting = false;
int interactionSoundMode = 0;
int interactionStartedAt;
int interactionSegmentStartedAt;
int departureStartedAt;
//This boolean variable determines whether the balls will follow the mouse or not.
boolean followMouseMode = false;
int followMouseStartX;
int followMouseStartY;
boolean gravityMode = false;
//This boolean variable is used for the B key to cycle through the different colours of the data and displays each one in seconds dependent on how many columns there are containing that data.
boolean colourCycleMode = false;
int colourCycleIndex = 0;
int colourCycleStartedAt;
color[] colourCycleColours;
int[] colourCycleDurations;
int colourCycleCount;
//This will hold all the values passed back from the TransportMethod class.
TransportMethod[] methods;


void setup() {
  size(1000,1000);
  music = new SoundFile(this, "External Questioning (Dear Data Remix).mp3");
  music.loop();
  music.amp(interactionSoundVolume * musicToInteractionVolume);
  interactionSound = new SoundFile(this, "External Questioning (Dear Data Remix).mp3");
  //Loads in the CSV file.
  table = loadTable("Dear Data Spreadsheet.csv", "header, csv");

  //Checks if the CSV file actually exists.
  if (table == null) {
    println("Error: Could not find or load the CSV file.");
    return;
  }

  //This gets the total number of rows to size the arrays.
  int totalRows = table.getRowCount();

  //I am initialising the arrays with the correct size so that all data from the CSV file can be stored in them.
  ids        = new int[totalRows];
  dates      = new LocalDate[totalRows];
  types      = new String[totalRows];
  touchIns   = new LocalTime[totalRows];
  statuses   = new String[totalRows];
  touchOuts  = new LocalTime[totalRows];
  reasons    = new String[totalRows];
  
  DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
  DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm");

  //This for loop will loop through the table and populate the arrays.
  for (int i = 0; i < totalRows; i++) {
    TableRow row = table.getRow(i);

    //Stores each column value into the corresponding array at index i.
    ids[i]        = row.getInt("ID"); //Stored as an integer since ID is numerical and increments by 1 for each row.
    types[i]      = row.getString("Type"); //Handles both text e.g. "BD" and numbers e.g. "24".
    statuses[i]   = row.getString("Status");
    reasons[i]    = row.getString("Reason");
    
    //Safely parses Date ensuring no N/A values can be passed.
    String dateStr = row.getString("Date");
    if (dateStr != null && !dateStr.trim().isEmpty()) {
      dates[i] = LocalDate.parse(dateStr, dateFormatter);
    } else {
      dates[i] = null;
    }

    //Safely parses Touch In as it handles N/A correctly.
    String touchInStr = row.getString("Touch In");
    if (touchInStr != null && !touchInStr.trim().isEmpty() && !touchInStr.equals("N/A")) {
      touchIns[i] = LocalTime.parse(touchInStr, timeFormatter);
    } else {
      touchIns[i] = null;
    }

    //Safely parses Touch Out as it handles N/A as buses dont have a touch out time.
    String touchOutStr = row.getString("Touch Out");
    if (touchOutStr != null && !touchOutStr.trim().isEmpty() && !touchOutStr.equals("N/A")) {
      touchOuts[i] = LocalTime.parse(touchOutStr, timeFormatter);
    } else {
      touchOuts[i] = null;
    }
  }
  
  //Find the earliest and latest dates to use as the boundaries for mapping for the y position in the class TransportMethod.
  //Find the first valid date to initialize minDate and maxDate.
  LocalDate minDate = null;
  LocalDate maxDate = null;
  for (LocalDate d : dates) {
    if (d != null) {
      if (minDate == null || d.isBefore(minDate)) minDate = d;
      if (maxDate == null || d.isAfter(maxDate)) maxDate = d;
    }
  }
  
  //Fallback just in case every single date was null.
  if (minDate == null) {
    minDate = LocalDate.now();
    maxDate = LocalDate.now();
  }
  
  //Initialise the methods array container before filling it.
  methods = new TransportMethod[totalRows];
  
  //Initalise each TransportMethod object by passing in the values.
  for (int i = 0; i < totalRows; i++) {
    methods[i] = new TransportMethod(
      dates[i],
      touchIns[i],
      types[i],
      reasons[i],
      statuses[i],
      minDate,
      maxDate,
      100,         //Top margin for Y position
      height - 100 //Bottom margin for Y position
    );
  }
  //This section of code is used to set up the colour cycle mode, which will cycle through the different colours of the data based on the type of transport used.
  colourCycleColours = new color[totalRows];
  colourCycleDurations = new int[totalRows];
  for (int i = 0; i < totalRows; i++) {
    String type = types[i] == null ? "" : types[i];
    int typeIndex = -1;
    for (int j = 0; j < colourCycleCount; j++) {
      if (type.equals(types[j] == null ? "" : types[j])) {
        typeIndex = j;
        break;
      }
    }

    if (typeIndex == -1) {
      typeIndex = colourCycleCount;
      colourCycleColours[typeIndex] = methods[i].getColourforType(type);
      colourCycleCount++;
    }
    colourCycleDurations[typeIndex]++;
  }
}

void draw() {
  boolean mouseInteracting = false;
  if (colourCycleMode) {
    updateColourCycle();
    background(colourCycleColours[colourCycleIndex]);
  } else {
    //Checks if following the mouse mode is active, otherwise will return the background to white for each loop of draw().
    if (!followMouseMode) {
      background(255);
    }
    stroke(0);
    strokeWeight(2);
    noStroke();
    //This for loop uses the methods array and calls the updateGravity() method for each ball to apply gravity and bouncing.
    if (gravityMode && !followMouseMode) {
      for (TransportMethod m : methods) {
        m.updateGravity();
      }
      //This nested for loop checks for collisions between all the balls and calls the collideWith method to handle the collision.
      for (int i = 0; i < methods.length; i++) {
        for (int j = i + 1; j < methods.length; j++) {
          methods[i].collideWith(methods[j]);
        }
      }
    }

    for (TransportMethod m : methods) {
      if (followMouseMode) {
        m.followMouse(mouseX - followMouseStartX, mouseY - followMouseStartY);
      } else if (!gravityMode && m.updatePosition()) {
        mouseInteracting = true;
      }
      m.draw();
    }
  }

  updateInteractionSound(mouseInteracting);

  fill(0);
  textAlign(LEFT, BOTTOM);
  if (colourCycleMode) {
    //Displays at the bottom of the screen to allow users to return to the main part of the program.
    text("Press B to return to the balls.", 20, height - 10);
  } else {
    //Displays at the bottom of the screen to allow users to see the instruction of the program.
    text("Move the mouse over the balls to nudge them. Press P to move all balls with the mouse; press P again to restore them.", 20, height - 30);
    text("Press G to toggle gravity and bouncing; press B to cycle through the data colours.", 20, height - 10);
  }
}

void keyPressed() {
  //Checks to see if the B key has been pressed and then activates colour cycle mode.
  if (key == 'b' || key == 'B') {
    colourCycleMode = !colourCycleMode;
    if (colourCycleMode) {
      colourCycleIndex = 0;
      colourCycleStartedAt = millis();
    } else {
      background(255);
    }
  }

  //Checks to see if the P key has been pressed and then activates mouse mode.
  if (!colourCycleMode && (key == 'p' || key == 'P')) {
    followMouseMode = !followMouseMode;
    if (followMouseMode) {
      gravityMode = false;
      followMouseStartX = mouseX;
      followMouseStartY = mouseY;
    } else if (methods != null) {
      for (TransportMethod m : methods) {
        m.position = m.dataPosition.copy();
      }
    }
  }
  //Checks to see if the G key has been pressed and then activates gravity mode, which will make the balls bounce around the screen.
  if (!colourCycleMode && (key == 'g' || key == 'G')) {
    gravityMode = !gravityMode;
    if (methods != null) {
      for (TransportMethod m : methods) {
        if (gravityMode) {
          followMouseMode = false;
          m.velocity.set(random(-2, 2), random(-1, 1));
        } else {
          m.position = m.dataPosition.copy();
          m.velocity.set(0, 0);
        }
      }
    }
  }
}

void updateColourCycle() {
  //This calculates the duration for the current color cycle based on the number of occurrences of that data type in the spreadsheet.
  int durationMillis = colourCycleDurations[colourCycleIndex] * 1000;
  //This checks if the time since the last change is greater or equal to the duration for the current cycle and increments the index if so.
  if (millis() - colourCycleStartedAt >= durationMillis) {
    colourCycleIndex = (colourCycleIndex + 1) % colourCycleCount;
    colourCycleStartedAt = millis();
  }
}

void updateInteractionSound(boolean interacting) {
  int now = millis();
  //This checks if the user is interacting with the balls and if the state has changed since the last frame.
  if (interacting != wasInteracting) {
    interactionSound.pause();

    if (interacting) {
      interactionSound.rate(1);
      interactionSound.amp(0);
      interactionSound.jump(111);
      interactionSoundMode = 1;
      interactionStartedAt = now;
      interactionSegmentStartedAt = now;
    } else {
      interactionSound.rate(1);
      interactionSound.amp(interactionSoundVolume);
      interactionSound.jump(114);
      interactionSoundMode = 2;
      departureStartedAt = now;
    }

    wasInteracting = interacting;
  }
  //This checks if the interactionSoundMode is 1, which means the user is interacting with the balls and will fade in the sound over 700 milliseconds.
  if (interactionSoundMode == 1) {
    float fadeIn = constrain((now - interactionStartedAt) / 700.0, 0, 1);
    interactionSound.amp(interactionSoundVolume * fadeIn);

    if (now - interactionSegmentStartedAt >= 2500) {
      interactionSound.jump(111);
      interactionSegmentStartedAt = now;
    }
  } else if (interactionSoundMode == 2 && now - departureStartedAt >= 2000) {
    interactionSound.pause();
    interactionSoundMode = 0;
  }
}

//Defining the class that I will be using to create a ball to represent each different transport method.
class TransportMethod {
  PVector dataPosition; //Fixed position mapped from the journey data
  PVector position; //Position of the ball
  PVector velocity = new PVector();
  float radius;     //Radius of the ball
  color colour;     //Colour to be used on the ball
  float yPos;
  
  //The constructor method takes in the travel details used to position and colour each ball.
  TransportMethod(LocalDate date, LocalTime touchIn, String type, String reason, String status, LocalDate minDate, LocalDate maxDate, float minY, float maxY) {
    radius = 15;
    
    //Making it so that the x position is mapped to the time which will give the total number of seconds using getHour(), getMinute() and the range will be between 0 and 86400.
    float x = 50;
    if (touchIn != null) {
      int totalSeconds = (touchIn.getHour() * 3600) + (touchIn.getMinute() * 60) + touchIn.getSecond();
      x = map(totalSeconds, 0, 86400, 50, width - 50);
    }
    
    //I am using a long variable type to define the y position to count the number of days since the Unix epoch and then minus these to find the y position, else if they are the same date add them both and divide by 2.
    yPos = (minY + maxY) / 2;
    if (date != null && minDate != null && maxDate != null) {
      long minDay = minDate.toEpochDay();
      long maxDay = maxDate.toEpochDay();
      if (minDay != maxDay) {
        yPos = map(date.toEpochDay(), minDay, maxDay, minY, maxY);
      }
    }
    
    //Creating a new PVector for each new ball created.
    dataPosition = new PVector(x, yPos);
    position = dataPosition.copy();
    
    if (type == null) {
      type = "";
    }
    //The transport type sets the base colour and the reason adds a tint and late journeys are darkened whereas on time journeys are not.
    colour = adjustColour(getColourforType(type), reason, status);
  }
  
  //From below this constructor are the methods I am using the find the colour to be associated based on the type of transportation used as well as to draw the ball and these will be associated with any instance of a TransportMethod object.
  //This is the method to get the ball colour and I am using switch to be a decision maker based on the different methods possibly used and return a color or return white if not any of those.
  color getColourforType(String type) {
    switch (type) {
      case "EL": return color(112,48,160);
      case "BD": return color(174,30,30);
      case "24": return color(255,0,0);
      case "SL": return color(255,51,0);
      case "LU": return color(15,0,204);
      case "NR": return color(255,255,0);
      case "LO": return color(255,192,0);
      case "TR": return color(146,208,80);
      case "DL": return color(0,176,240);
      case "BN": return color(0,32,96);
      default: return color(255,255,255);
    }
  }
  //This is the adjustColour method, and this takes in the original colour that was returned from getColourforType() and then takes in the reason and status as Strings and darkens the colour if the journey was Late and adds a tint based on the reason for travel.
  color adjustColour(color baseColour, String reason, String status) {
    color adjustedColour = baseColour;

    if (reason != null) {
      if (reason.trim().equalsIgnoreCase("University")) {
        //lerpColor() is used to blend the base colour with a new colour
        adjustedColour = lerpColor(adjustedColour, color(100, 160, 255), 0.12);
      } else if (reason.trim().equalsIgnoreCase("Leisure")) {
        adjustedColour = lerpColor(adjustedColour, color(255, 190, 100), 0.12);
      }
    }

    if (status != null && status.trim().equalsIgnoreCase("Late")) {
      adjustedColour = color(
        red(adjustedColour) * 0.8,
        green(adjustedColour) * 0.8,
        blue(adjustedColour) * 0.8
      );
    }

    return adjustedColour;
  }
  
  //Temporarily nudges balls away from the mouse while keeping their data positions unchanged.
  boolean updatePosition() {
    float influenceRadius = 120;
    float distance = dist(dataPosition.x, dataPosition.y, mouseX, mouseY);
    float targetX = dataPosition.x;
    float targetY = dataPosition.y;

    if (distance < influenceRadius) {
      float dx = dataPosition.x - mouseX;
      float dy = dataPosition.y - mouseY;
      if (distance < 0.001) {
        dy = -1;
        distance = 1;
      }

      float push = 45 * (1 - distance / influenceRadius);
      targetX += dx / distance * push;
      targetY += dy / distance * push;
    }

    //Constrains the target positipon so that the ball does not go off the screen.
    targetX = constrain(targetX, radius, width - radius);
    targetY = constrain(targetY, radius, height - radius);
    //Moves the ball towards the target position.
    position.x = lerp(position.x, targetX, 0.15);
    position.y = lerp(position.y, targetY, 0.15);
    return dist(dataPosition.x, dataPosition.y, targetX, targetY) > 0.5;
  }
  //This method allows the balls to follow the mouse when the P key is pressed, moving their position based on the mouse's movement.
  void followMouse(float offsetX, float offsetY) {
    position.x = dataPosition.x + offsetX;
    position.y = dataPosition.y + offsetY;
  }

  //This method applies gravity to the balls and reflects the ball from the edges of the screen.
  void updateGravity() {
    velocity.x += random(-0.12, 0.12);
    velocity.y += 0.14 + random(-0.08, 0.08);
    velocity.limit(8);
    position.add(velocity);
    //This checks if the ball has hit the edges of the screen and reflects it back into the screen.
    if (position.x < radius) {
      position.x = radius;
      velocity.x = abs(velocity.x);
    } else if (position.x > width - radius) {
      position.x = width - radius;
      velocity.x = -abs(velocity.x);
    }
    //This checks if the ball has hit the top or bottom of the screen and reflects it back into the screen.
    if (position.y < radius) {
      position.y = radius;
      velocity.y = abs(velocity.y);
    } else if (position.y > height - radius) {
      position.y = height - radius;
      velocity.y = -abs(velocity.y);
    }
  }

  //Separates overlapping balls and transfers momentum when they collide.
  void collideWith(TransportMethod other) {
    float dx = other.position.x - position.x;
    float dy = other.position.y - position.y;
    float distance = sqrt(dx * dx + dy * dy);
    float minDistance = radius + other.radius;

    //This checks if the balls are overlapping and handles the collision.
    if (distance >= minDistance) {
      return;
    }

    if (distance < 0.001) {
      dx = 1;
      dy = 0;
      distance = 1;
    }
    //Calculates the normal vector and overlap distance to ensure seperation of the balls.
    float normalX = dx / distance;
    float normalY = dy / distance;
    float overlap = minDistance - distance;
    position.x -= normalX * overlap * 0.5;
    position.y -= normalY * overlap * 0.5;
    other.position.x += normalX * overlap * 0.5;
    other.position.y += normalY * overlap * 0.5;
    //Calculates the relative velocity using the normal vector.
    float relativeVelocityX = other.velocity.x - velocity.x;
    float relativeVelocityY = other.velocity.y - velocity.y;
    float velocityAlongNormal = relativeVelocityX * normalX + relativeVelocityY * normalY;
    //This checks if the balls are moving towards each other and applies an impulse to separate them.
    if (velocityAlongNormal < 0) {
      float impulse = -(1 + 0.9) * velocityAlongNormal * 0.5;
      velocity.x -= impulse * normalX;
      velocity.y -= impulse * normalY;
      other.velocity.x += impulse * normalX;
      other.velocity.y += impulse * normalY;
    }
    //Constrains the balls to stay within the screen boundaries after collision.
    position.x = constrain(position.x, radius, width - radius);
    position.y = constrain(position.y, radius, height - radius);
    other.position.x = constrain(other.position.x, other.radius, width - other.radius);
    other.position.y = constrain(other.position.y, other.radius, height - other.radius);
  }

  //This is the draw method which will draw the ball at the current position.
  void draw() {
      noStroke();
      fill(colour);
      ellipse(position.x, position.y, radius * 2, radius * 2);
  }
}
