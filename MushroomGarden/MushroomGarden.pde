//This is the start of the game

//harvest 15 mushrooms to advance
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
//to count the total score after player collects 15 mushrooms
int totalScore = 0;
//increases the rate of speed for mushroom growth per round
float diff = 0;

//import library for sound
import processing.sound.*;
//declare variabe for sfx when player harvest 15 mushroom
SoundFile ScoreCom;
//declare variable for sfx when a mushroom pops or is eaten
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
  //initalize pop and harvest combo sfx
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
      if(m.size >= 45)
      {
        mushrooms.remove(i);
        //adds total explosions
        explode++;
        //stop whatever pop sound is currently playing
        pop.stop();
        //play pop sound at low volume so its not annoying
        pop.play();
        pop.amp(0.1);
        //make the fairies find a new target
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
        //stop whatever pop sound is currently playing
        pop.stop();
        //play pop sound at low volume so its not annoying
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

//calls to Fairy class to create a fairy
Fairy spawnFairy()
{
  //create 50% odds for the fairy to either come from the right or left of the screen
  float x;
  if(random(1) < 0.5)
  {
    x = 420;
  }
  else
  {
    x = -20;
  }
  //create and return the created fairy at a random height and chosen x position
  return new Fairy(x, random(110, 335));
}

//function for reseting the game
void resetGame()
{
  //reset the mushroom growth speed
  diff = 0;
  //reset / create the mushroom and fairy arrays
  mushrooms = new ArrayList<Mushroom>();
  fairies = new ArrayList<Fairy>();
  
  //standarize the roughness for the mushrooms again
  h1.setRoughness(1);
  
  //add the first 3 mushrooms at random locations and send the growth speed
  for(int i = 0; i < 3; i ++)
  {
    mushrooms.add(new Mushroom(random(45,355),random(120, 345), diff));
    //grab the current mushroom in the array from the for loop
    Mushroom m = mushrooms.get(i);
    //have it's size determined by the index multiplied by 4 so all 3 mushrooms don't expire close to the same time
    m.size += i * 4;
  }
 
 //add and create the two fairies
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
  //the total score of the player added from harvesting 15 mushrooms
  totalScore = 0;
}

//function for reseting the fairies mushroom target
void resetFairyTarget()
{
  //search through all the fairies and call the findMush function in the Fairy class
  for(int i = 0; i < fairies.size(); i++)
  {
    fairies.get(i).findMush();
  }
}

//function for showing the 2nd screen
void endGame()
{  //end screen for if its a game loss
  if(gameState == 2)
  {
    //slighty transparent red over the game
    fill(255,0,0, 85);
    rect(0,0,400,400);
    fill(255,0,0);
    //for animated border but less rought
    h1.setRoughness(0.2);
    h1.rect(0,0,400,10);
    h1.rect(390,0,10,400);
    h1.rect(0,390,400,10);
    h1.rect(0,0,10,400);
  }
  //reduntant code for if the game needed a wincon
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
  //centre text telling player to hit space to restart
  textAlign(CENTER);
  textSize(40);
  text("Press space to restart!", 200, 200);
}

//called when a key is pressed
void keyPressed()
{
  //only if the game is not currently playing
  if(gameState != 0)
  {
    //reset the game is the player hits their space bar
    if(key == ' ')
    {
      resetGame();
    }
  }
}

//called when the mouse is pressed
void mousePressed()
{
  ///only while the game is active
  if(gameState == 0)
  {
    //check through all the fairies
    for(int i = fairies.size() - 1; i >= 0; i--)
    {
      //assign current fairy in the array with the index
      Fairy f = fairies.get(i);
      //if the mouse was pressed at a generous distance to or on the fairy, replace it
      if(dist(mouseX, mouseY, f.pos.x, f.pos.y) < 18)
      {
        fairies.set(i, spawnFairy());
        //return just in the fairy section so a play can't swat a fairy and collect a mushroom at the same time
        return;
      }
    }
    
    //check through all the mushrooms
    for(int i = mushrooms.size() - 1; i >= 0; i--)
    {
      //grab the mushroom in the array at current index
      Mushroom m = mushrooms.get(i);
      //if the mouse was pressed at a generous distance on or close to the mushroom
      if(m.size >= 30 && dist(mouseX, mouseY, m.pos.x, m.pos.y) < 45 )
      {
        //remove the current mushroom 
        mushrooms.remove(i);
        //increase the harvest
        harvest++;
        //reset the fairy target
        resetFairyTarget();
        //if player makes 15 harvests 
        if(harvest >= 15)
        {
          //incerase total score by 200
          totalScore += 200;   
          //stop any score sfx to not mess with the amp
          ScoreCom.stop();
          //play the score sfx
          ScoreCom.play();
          //low volume
          ScoreCom.amp(0.1);
          //reset the harvest counter
          harvest = 0;
          //increase the difficulty with the speed of the mushrooms growing
          diff++;
        }
      }
    }
  }
}

//function for displaying the scoreboard
void scoreBoard()
{
  noStroke();
  //for loop to draw out the 15 harvest squares
  for(int i = 0; i < 15; i++)
  {
    //if the current index is less than the amount harvest fill the square with green
    if(i < harvest)
    {
      fill(86, 231, 133);
    }
    //other wise just made it an empty grey
    else
    {
      fill(151, 177, 158);
    }
    //draw the square moving closer to the right based on the index
    rect(18 + i * 19, 32, 13, 13);
    textSize(15);
    fill(255);
    //show the player the total score so far
    text("Score: " + totalScore, 50, 60);
  }
  
  //for loop to draw out the 3 explosion circles
  for(int i = 0; i < 3; i++)
  {
    //if the current index is less than the amount explosions fill the circle with red
    if(i < explode)
    {
      fill(255,0,0);
    }
    //otherwise leave it empty grey
    else
    {
      fill(151, 177, 158);
    }    
    //draw the circle moving closer to the right based on the index
    ellipse(335 + i * 19, 38, 13, 13);
  }
}
