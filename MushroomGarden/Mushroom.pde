class Mushroom
{
  //the position of the mushroom
  PVector pos;
  //mushroom size as it grows
  float size;
  
  //recives random position of the mushroom
  Mushroom(float x, float y)
  {
    //set the position value
    pos = new PVector(x,y);
    //mushrooms starts tiny
    size = 8;
  }
  
  //grow the size of the mushroom slowly
  void grow()
  {
    size += random(0.5);
  }
  
 //draw the mushroom
 void drawMush()
 {
   noStroke();
   fill(243,220,185);
   rect(pos.x - 5, pos.y, 10, size);
   
   if(size >= 26)
   {
     fill(255,94,87); //red: mushroom is too ripe and is about to explode
   }
   else if(size >= 19)
   {
     fill(80,203,105); // green: mushroom is ready to harvest
   }
   else
   {
     fill(216,192,66); // yellow: mushroom is still growing 
   }
   
   ellipse(pos.x, pos.y, size * 2, size * 1.3);
 }

}
