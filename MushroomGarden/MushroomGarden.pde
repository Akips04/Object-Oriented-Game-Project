//This is the start of the game

//array list that stores the amount of mushrooms on the game
ArrayList<Mushroom> mushrooms;
//Arraylists for storing the fairies
ArrayList<Fairy> fairies;
//the amount of mushrooms harvested by the player
int harvest = 0;
//the amount of mushrooms the player let explode 
int explode = 0;
//determines game state, 0 = play, 1 = won, 2 = lose
int gameState = 0;


void setup()
{
  size(400,400);
  resetGame();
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
    while(mushrooms.size() < 3)
     {
       mushrooms.add(new Mushroom(random(45,355), random(120,345)));
     }
       
    for(int i = mushrooms.size() - 1; i >=0; i--)
    {
      Mushroom m = mushrooms.get(i);
      m.grow();
      
      if(m.size >= 45)
      {
        mushrooms.remove(i);
        explode++;
        resetFairyTarget();
      }
    }
    for(int i = 0; i < fairies.size(); i++)
    {
      Fairy f = fairies.get(i);
      f.moveFairy();
      if(f.doneEat())
      {
        mushrooms.remove(f.target);
        resetFairyTarget();
        fairies.set(i, spawnFairy());
        explode++;
      }
    }
    if(explode >= 3)
    {
      gameState = 2;
    }   
  }       
  for(int i = 0; i < mushrooms.size(); i++)
  {
    mushrooms.get(i).drawMush();
  }
  
  for(int i = 0; i < fairies.size(); i++)
  {
    fairies.get(i).drawFairy();
  }
  
  scoreBoard();
     
  if(gameState != 0)
  {
   endGame();
  }
}

Fairy spawnFairy()
{
  float x = -20;
  if(random(1) < 0.5) x = 420;
  return new Fairy(x, random(110, 335));
}

void resetGame()
{
  mushrooms = new ArrayList<Mushroom>();
  fairies = new ArrayList<Fairy>();
  
  for(int i = 0; i < 3; i ++)
  {
    mushrooms.add(new Mushroom(random(45,355),random(120, 345)));
  }
 
  
  for(int i = 0; i < 5; i++)
  {
    fairies.add(spawnFairy());
    
  }
  //the amount of mushrooms harvested by the player
  harvest = 0;
  //the amount of mushrooms the player let explode 
  explode = 0;
  //determines game state, 0 = play, 1 = won, 2 = lose
  gameState = 0;
}

void resetFairyTarget()
{
  for(int i = 0; i < fairies.size(); i++)
  {
    fairies.get(i).findMush();
  }
}

void endGame()
{
  print(explode);
  if(gameState == 2)
  {
    fill(100,0,0, 85);
    rect(0,0,400,400);
    fill(0);
    rect(0,0,400,10);
    rect(390,0,10,400);
    rect(0,390,400,10);
    rect(0,0,10,400);
  }
  else
  {
    fill(0,0,0,85);
    rect(0,0,400,400);
    fill(0);
    rect(0,0,400,10);
    rect(390,0,10,400);
    rect(0,390,400,10);
    rect(0,0,10,400);
  }
  
  textAlign(CENTER);
  textSize(40);
  text("Press space to restart!", 200, 200);
}

void keyPressed()
{
  if(gameState != 0)
  {
    if(key == ' ')
    {
      resetGame();
    }
  }
}

void mousePressed()
{
  if(gameState == 0)
  {
    for(int i = fairies.size() - 1; i >= 0; i--)
    {
      Fairy f = fairies.get(i);
      if(dist(mouseX, mouseY, f.pos.x, f.pos.y) < 14)
      {
        fairies.set(i, spawnFairy());
        return;
      }
    }
    
    for(int i = mushrooms.size() - 1; i >= 0; i--)
    {
      Mushroom m = mushrooms.get(i);
      if(m.size >= 25 && dist(mouseX, mouseY, m.pos.x, m.pos.y) < 45)
      {
        mushrooms.remove(i);
        harvest++;
        resetFairyTarget();
        if(harvest >= 15)
        {
          gameState = 1;
        }
        return;
      }
    }
  }
}

void scoreBoard()
{
  noStroke();
  for(int i = 0; i < 15; i++)
  {
    if(i < harvest)
    {
      fill(86, 231, 133);
    }
    else
    {
      fill(151, 177, 158);
    }
    rect(18 + i * 19, 32, 13, 13);
  }
  
  for(int i = 0; i < 3; i++)
  {
    if(i < explode)
    {
      fill(255,0,0);
    }
    else
    {
      fill(151, 177, 158);
    }
    ellipse(335 + i * 19, 38, 13, 13);
  }
}
