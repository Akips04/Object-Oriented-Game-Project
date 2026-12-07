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
//timer to grow new mushrooms
int spawnTimer = 0;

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
 
  
  for(int i = 0; i < 2; i++)
  {
    fairies.add(spawnFairy());
    
  }
  //the amount of mushrooms harvested by the player
  harvest = 0;
  //the amount of mushrooms the player let explode 
  explode = 0;
  //determines game state, 0 = play, 1 = won, 2 = lose
  gameState = 0;
  //timer to grow new mushrooms
  spawnTimer = 0;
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
    fill(255,0,0);
    rect(0,0,400,400);
  }
  else
  {
    fill(0,255,0);
    rect(0,0,400,400);
  }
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
      if(m.size >= 19 && dist(mouseX, mouseY, m.pos.x, m.pos.y) < m.size)
      {
        mushrooms.remove(i);
        harvest++;
        resetFairyTarget();
        if(harvest >= 10)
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
  for(int i = 0; i < 10; i++)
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
