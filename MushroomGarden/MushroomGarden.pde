//This is the start of the game

//harvest 15 mushrooms to win
//hungry fairies try to eat them so swat them away
//letting 3 mushrooms get eaten or explode is game over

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

int totalScore = 0;

float diff = 0;

import processing.sound.*;
SoundFile ScoreCom;
SoundFile pop;

//import the handy sketchy style
import org.gicentre.handy.*;
//declare two variables of the sketchy style
HandyRenderer h, h1;

void setup()
{
  size(400,400);
  
  //initialize coloured pencil and marker visual
  h = HandyPresets.createColouredPencil(this);
  h1 = HandyPresets.createMarker(this);
  ScoreCom = new SoundFile(this, "Shine.mp3");
  pop = new SoundFile(this, "pop.mp3");
  //game starts at the resetGame function
  resetGame();
}

void draw()
{

  //top border with the score
  fill(59,96,76);
  rect(0,0,400,65);
  //grassy field
  fill(102,158,102);
  rect(0,65,400,335);

  //code only runs when game is on (0 = game is running)
  if(gameState == 0)
  {
    //the game will always have 3 mushrooms growing
    while(mushrooms.size() < 3)
     {
       //add mushroom in a random position
       mushrooms.add(new Mushroom(random(45,355), random(120,345), diff));
     }
     
    //check through all of the mushrooms to update or explode them
    for(int i = mushrooms.size() - 1; i >=0; i--)
    {
      //grab the object in the array with the current index
      Mushroom m = mushrooms.get(i);
      //grow the mushroom from the mushroom class
      m.grow();
      
      //once it reaches its max size at 45 it pops
      //adds total explodes
      //make the fairies find a new target
      if(m.size >= 45)
      {
        mushrooms.remove(i);
        explode++;
        pop.stop();
        pop.play();
        pop.amp(0.1);
        resetFairyTarget();
      }
    }
    //check through all the fairies to update them
    for(int i = 0; i < fairies.size(); i++)
    {
      //grab the object in the array with the current index
      Fairy f = fairies.get(i);
      //move the current fairy within in the move funtion in the class
      f.moveFairy();
      //check to see if the fairy has ate the mushroom based on the true boolean in fairy class function
      if(f.doneEat())
      {
        //the mushroom that the fairy was targeting gets removed 
        mushrooms.remove(f.target);
        //reset the fairys target
        resetFairyTarget();
        //add into total explosions
        explode++;
        pop.stop();
        pop.play();
        pop.amp(0.1);
      }
    }
    //once there are 3 explosions, the gameState turns to 2 (loss)
    if(explode >= 3)
    {
      gameState = 2;
    }   
  }  
  
  //draw and assign all of the mushrooms in the list
  for(int i = 0; i < mushrooms.size(); i++)
  {
    mushrooms.get(i).drawMush();
  }
  
  //draw and assign all of the fairies in the list
  for(int i = 0; i < fairies.size(); i++)
  {
    fairies.get(i).drawFairy();
  }
  
  //call to scoreBoard function to draw
  scoreBoard();
  
  //any time gameState isn't 0, call to the end game
  //from there review whether it's a loss or a win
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
  
  h1.setRoughness(1);
  
  for(int i = 0; i < 3; i ++)
  {
    mushrooms.add(new Mushroom(random(45,355),random(120, 345), diff));
    Mushroom m = mushrooms.get(i);
    m.size += i * 4;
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
  
  totalScore = 0;
  
  diff =0;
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
    fill(255,0,0);
    h1.setRoughness(0.5);
    h1.rect(0,0,400,10);
    h1.rect(390,0,10,400);
    h1.rect(0,390,400,10);
    h1.rect(0,0,10,400);
  }
  else
  {
    fill(0,0,0,85);
    rect(0,0,400,400);
    fill(0,255,0);
    h1.setRoughness(0.5);
    h1.rect(0,0,400,10);
    h1.rect(390,0,10,400);
    h1.rect(0,390,400,10);
    h1.rect(0,0,10,400);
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
      if(dist(mouseX, mouseY, f.pos.x, f.pos.y) < 25)
      {
        fairies.set(i, spawnFairy());
        return;
      }
    }
    
    for(int i = mushrooms.size() - 1; i >= 0; i--)
    {
      Mushroom m = mushrooms.get(i);
      if(m.size >= 30 && dist(mouseX, mouseY, m.pos.x, m.pos.y) < 45)
      {
        mushrooms.remove(i);
        harvest++;
        resetFairyTarget();
        if(harvest >= 15)
        {
          totalScore += 200;         
          ScoreCom.stop();
          ScoreCom.play();
          ScoreCom.amp(0.1);
          harvest = 0;
          diff++;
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
    textSize(15);
    fill(255);
    text("Score: " + totalScore, 25, 60);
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
