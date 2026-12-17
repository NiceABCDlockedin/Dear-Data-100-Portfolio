// -- Global variable is an array of Strings to hold each row of the data file:
String [] lines = loadStrings("someData.csv");
println(lines.length);
 
println(lines[1]);
println(lines[2]);

String [] tokens = split(lines[2],",");
println(tokens.length);
println(tokens[0],tokens[1],tokens[2]);
printArray(tokens);
float[] data = float(tokens);
print(data[0] + data[1]);
