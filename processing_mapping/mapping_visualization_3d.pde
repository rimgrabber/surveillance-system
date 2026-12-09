import processing.serial.*;

Serial myPort;
ArrayList<PVector> points = new ArrayList<PVector>();
float angle = 0;

void setup() {
  size(800, 800, P3D);
  smooth(8);
  background(0);

  // Windows: "COM3". On Linux/macOS use e.g. "/dev/ttyUSB0" or "/dev/tty.usbmodem...".
  // Run println(Serial.list()); once to see the available ports.
  myPort = new Serial(this, "COM3", 115200);
}

void draw() {
  background(0);
  translate(width/2, height/2, -600);   // centre the cloud (was: width, height)
  scale(1, -1, 1);                      // flip Y so "up" is up
  rotateY(angle);
  rotateX(-0.25);
  angle += 0.01;

  // Read all pending serial lines
  while (myPort.available() > 0) {
    String line = myPort.readStringUntil('\n');
    if (line != null) {
      line = trim(line);
      if (line.length() == 0) continue;
      if (line.contains("SCAN_DONE")) break;   // end of one sweep

      String[] data = split(line, ',');
      if (data.length == 3) {
        float x = float(data[0]);
        float y = float(data[1]);
        float z = float(data[2]);

        // metres -> pixels
        x *= 200;
        y *= 200;
        z *= 200;
        points.add(new PVector(x, y, z));
      }
    }
  }

  // Keep memory bounded
  if (points.size() > 40000) {
    points.remove(0);
  }

  // Draw points, coloured by height
  for (PVector p : points) {
    float c = map(p.z, -200, 200, 50, 255);
    stroke(c, 0, 255 - c);
    strokeWeight(2);
    point(p.x, p.z, p.y);   // y and z swapped so forward distance becomes depth
  }
}
