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
    findMush();
  }
  
  void findMush()
  {
    eating = false;
    if(mushrooms.size() > 0)
    {
      target = int(random(mushrooms.size()));
    }
  }
  
  void moveFairy()
  {
    if(mushrooms.size() == 0)
    {
      eating = false;
      vel.mult(0);
      return;
    }
    
    if(target >= mushrooms.size())
    {
      findMush();
    }
    
    Mushroom m = mushrooms.get(target);
    float distance = dist(pos.x, pos.y, m.pos.x, m.pos.y);
    if(distance > 12)
    {
      eating = false;
      //subtracts the mushroom pos and fairy currently pos to direct direction whether negative or positive
      acc = PVector.sub(m.pos, pos);
      acc.mult(0.08);
      vel.add(acc);
      vel.limit(1);
      pos.add(vel);
    }
    else
    {
      vel.mult(0);
      if(!eating)
      {
        eating = true;
        eatTime = millis();
      }
    }
  }
  
  boolean doneEat()
  {
    return eating && millis() - eatTime >= 1000;
  }
  
  void drawFairy()
  {
    noStroke();
    fill(220,230,255);
    h.setRoughness(3);
    h.ellipse(pos.x - 8, pos.y - 4, 10, 12);
    h.ellipse(pos.x + 8, pos.y - 4, 10, 12);
    
    if(eating)
    {
      fill(95,12,56);
    }
    else
    {
      fill(7,51,103);
    }
    ellipse(pos.x, pos.y, 18, 18);
  }
}
