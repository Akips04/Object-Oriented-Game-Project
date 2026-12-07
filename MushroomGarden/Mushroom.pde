//mushroom class
class Mushroom
{
  //the position of the mushroom
  PVector pos;
  //mushroom size as it grows
  float size;
  //the rate of change on the mushroom growing speed
  float diff;
  
  //recives random position of the mushroom and also the current rate of change or difficulty
  Mushroom(float x, float y, float z)
  {
    //set the position value
    pos = new PVector(x,y);
    
    //the rate of change will increases very slightly based on the difficulty of the game sent from the main sketch
    diff = z * 0.1;
    
    //mushrooms starts tiny
    size = 5;
  }
  
  //grow the size of the mushroom slowly and randomly so every mushroom is a bit different
  void grow()
  {
    //add the difficulty of the game
    size += random(0.5) + diff;
  }
  
 //draw the mushroom
 void drawMush()
 {
   noStroke();
   //the mushrooms stem offset from the position
   fill(243,220,185);
   rect(pos.x - 5, pos.y, 10, size);
   //the mushrooms subtle shadow at the bottom
   fill(75, 106, 42, 50);
   ellipse(pos.x, pos.y+20, size * 2, size *1.3);
   
   if(size >= 33)
   {
     fill(255,94,87); //red: mushroom is too ripe and is about to explode
   }
   else if(size >= 30)
   {
     fill(80,203,105); // green: mushroom is ready to harvest
   }
   else
   {
     fill(216,192,66); // yellow: mushroom is still growing 
   }
   //draw based on position and with the sketchy style
   h1.ellipse(pos.x, pos.y, size * 2, size * 1.3);
 }

}
