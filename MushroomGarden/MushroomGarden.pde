//This is the start of the game

//array list that stores the amount of mushrooms on the game
ArrayList<Mushroom> mushrooms;
//the amount of mushrooms harvested by the player
int harvest = 0;
//the amount of mushrooms the player let explode 
int explode = 0;
//determines game state, 0 = play, 1 = won, 2 = lose
int gameState = 0;
//timer to grow new mushrooms
int spawnTimer = 0;

//temp to test fairy and appearnce 
Fairy myfairy;

void setup()
{
  size(400,400);
  mushrooms = new ArrayList<Mushroom>();
  
  //temp to test fairy and appearnce 
  myfairy = new Fairy(200,200);
}

void draw()
{
  //grassy background
  background(59,96,76);
  noStroke();
  fill(102,158,102);
  rect(0,65,400,335);
  
  myfairy.drawFairy();
  myfairy.findMush();
  myfairy.moveFairy();
  
  //code only runs when game is on
  if(gameState == 0)
  {
    spawnTimer++;
    
    if(spawnTimer >= 65)
    {
      if(mushrooms.size() < 6)
      {
        mushrooms.add(new Mushroom(random(45,355), random(120,345)));
      }
      spawnTimer = 0;
    }
    
    for(int i = mushrooms.size() - 1; i >=0; i--)
    {
      Mushroom m = mushrooms.get(i);
      m.grow();
      
      if(m.size >= 30)
      {
        mushrooms.remove(i);
        explode++;
      }
    }
  }
  
  for(int i = 0; i < mushrooms.size(); i++)
  {
    mushrooms.get(i).drawMush();
  }

}
