
int[] checks = {
  0,1,0,0,0,1,0,0,1,0,
  0,0,1,0,1,0,0,1,0,0,
  0,0,2,1,0,2,0,2,0,2,
  2,1,0,2,1,0,0,1,2,0,
  1,0,0,1,2,1,0,0,0,2,
  1,0,1,0,2,1,0,0,1,0,
  1,2,0,1,0,0,1,0,2,1,
  0,1,0,2,1,0,0,1,2,0,
  1,0,1,2,0,1,0,1,2,0,
  1,0,1,2,0,1,0,1,2,0
};

void setup()
{
  size(800, 800);
}

void draw()
{
  background(245, 240, 230);

  // Background title
  fill(30, 30, 30);
  textSize(30);
  text("My Phone Checks", 290, 35);

  textSize(14);
  text("Dear Data 100 - 100 observations", 300, 58);

  // Outer phone
  fill(25, 25, 25);
  noStroke();
  rect(205, 75, 390, 685, 40);

  // Phone screen
  fill(255, 252, 250);
  rect(225, 120, 350, 590, 25);

  // Speaker
  fill(110);
  rect(365, 91, 75, 6, 5);

  // Camera
  fill(90);
  ellipse(345, 94, 9, 9);

  // Screen title
  fill(30);
  textSize(18);
  text("My lecture activity", 320, 155);

  textSize(11);
  text("Each circle represents one observation", 275, 178);

  // 100 observations
  for (int i = 0; i < 100; i++)
  {
    int x = 260 + (i % 10) * 29;
    int y = 215 + (i / 10) * 27;

    // Choose colour
    if (checks[i] == 0)
    {
      fill(244, 162, 97);
    }
    else if (checks[i] == 1)
    {
      fill(167, 139, 250);
    }
    else
    {
      fill(163, 163, 163);
    }

    // Draw observation circle
    noStroke();
    ellipse(x, y, 23, 23);

    // Observation number
    fill(30);
    textSize(8);
    text(i + 1, x - 5, y + 3);
  }

  // Legend heading
  fill(30);
  textSize(15);
  text("COLOUR KEY", 265, 505);

  // Deliberate
  fill(244, 162, 97);
  ellipse(280, 535, 15, 15);
  fill(30);
  textSize(12);
  text("Deliberate checks", 295, 539);

}
