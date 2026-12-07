//fairy class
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
  
  //recieves the x and y pos from the main sketch in the spawnFairy sketch
  Fairy(float x, float y)
  {
    //assigns pos, velocity and acceleration
    pos = new PVector(x,y);
    vel = new PVector(0,0);
    acc = new PVector(0,0);
    //call the find mush function to find the target
    findMush();
  }
  
  //fucntion for the fairies to target a mushroom
  void findMush()
  { 
    //reset their eating boolean to false as they are serching
    eating = false;
    //the the target will be a random index in the mushrooms array
    target = int(random(mushrooms.size()));
  }
  
  //function for moving around the fairy
  void moveFairy()
  {
    //grab the mushroom in the array that the fairy is targeting
    Mushroom m = mushrooms.get(target);
    //if the distance between the fairy and the target mushroom is greater than 12 the fairy continues moving
    float distance = dist(pos.x, pos.y, m.pos.x, m.pos.y);
    if(distance > 12)
    {
      //eating remains false
      eating = false;
      //subtracts the mushroom pos and fairy currently pos to direct direction whether negative or positive
      acc = PVector.sub(m.pos, pos);
      //multiply acc slowly
      acc.mult(0.08);
      //add to the velocity
      vel.add(acc);
      //limit it at 1.5 so it doesn't end up teleporting around
      vel.limit(1.5);
      //add to the fairies position
      pos.add(vel);
    }
    else
    {
      //if the fairy is close enough to their mushroom then stop their movement
      vel.mult(0);
      if(!eating)
      {
        //if the fairy isn't already eating then the boolean turns to true
        eating = true;
        //start the timer of the fairy eating
        eatTime = millis();
      }
    }
  }
  
  //boolean function to check if the fairy is done eating their mushroom
  boolean doneEat()
  {
    //if the boolean of eating is still true and half a second has passed then return main sketch true so it may remove the mushroom
    if(eating && millis() - eatTime >= 500)
    {
      return true;
    }
    else
    {
      //otherwise it remains
      return false;
    }
  }
  
  //function to draw the fairy
  void drawFairy()
  {
    noStroke();
    fill(220,230,255);
    //higher roughnes make the wings look like its flapping
    h.setRoughness(3);
    //draw based on current position but offset a bit for the wings
    h.ellipse(pos.x - 8, pos.y - 4, 10, 12);
    h.ellipse(pos.x + 8, pos.y - 4, 10, 12);
    
    //if the fairy is currently eating then make the colour a sort of purplish red
    if(eating)
    {
      fill(95,12,56);
    }
    else
    {
      //otherwise defualt colour is blue
      fill(7,51,103);
    }
    //draw based on current position
     ellipse(pos.x, pos.y, 18, 18);
  }
}
