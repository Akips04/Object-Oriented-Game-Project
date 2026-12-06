//This is the start of the game

//temporary to test mushroom spawn
Mushroom mush;

//array list that stores the amount of mushrooms on the game
ArrayList<Mushroom> mushroom;
//the amount of mushrooms harvested by the player
int harvest = 0;
//the amount of mushrooms the player let explode 
int explode = 0;
//determines game state, 0 = play, 1 = won, 2 = lose
int gameState = 0;
//timer to grow new mushrooms
int spawnTimer = 0;

void setup()
{
  size(400,400);
  
  //temp to test mushroom spawn
  mush = new Mushroom(random(45, 355), random(120, 345));
}

void draw()
{
  //grassy background
  background(59,96,76);
  noStroke();
  fill(102,158,102);
  rect(0,65,400,335);
  
  //code only runs when game is on
  if(gameState == 0)
  {
    spawnTimer++;
    
    //mush growth test
    mush.drawMush();
    mush.grow();
  }
  
  
}
