class Fairy
{
  //Pvector variables for fairy position, velocity, and acceleration
  PVector pos;
  PVector vel;
  PVector acc;
  //timer for when the fairy starts eating the mushroom
  int eatTime = 0;
  //the mushroom a fairy will target in the arraylist
  int target = 0;
  //true or false checking if a fairy is currently on a mushroom eating
  boolean eating = false;
  
  Fairy(float x, float y)
  {
    pos = new PVector(x,y);
    vel = new PVector(0,0);
    acc = new PVector(0,0);
  }
  
  void drawFairy()
  {
    noStroke();
    fill(220,230,255);
  }
}
