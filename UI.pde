// class used for all UI elements in the game
class UI{
 
  GameManager gameManager;
  
  // start game button
  StartGameButton startGameButton;
  
  public UI(GameManager GM){
    gameManager = GM;
    startGameButton = new StartGameButton(width/2, height/2, 300, 100, color(0,0,255), color(0,0,0), true, gameManager);
  }
  
  // display the players current score at the top center of the screen
  void displayScore(){
    fill(255);
    textAlign(CENTER);
    textSize(64);
    text(gameManager.player.score, width/2, 64);
  }
  
  // display the wave number in the top left corner of the window
  void displayWave(){
    fill(255);
    textAlign(LEFT);
    textSize(32);
    text("wave: " + gameManager.waveManager.waveNumber, 10, 32);
  }
  
  void displayHealth(){
    fill(255);
    textAlign(RIGHT);
    textSize(32);
    text("health: " + gameManager.player.health, width-10, 32);
  }
  
  void displayMoney(){
  
    fill(255);
    textAlign(CENTER);
    textSize(64);
    text("money: " + gameManager.player.money, width/2, 200);
  
  }
  
  // overloaded method, for custom position of money text
  void displayMoney(float x, float y){
    fill(255);
    textAlign(CENTER);
    textSize(64);
    text("money: " + gameManager.player.money,x, y);
  }
  
  void displayAmmo(){
    fill(255);
    textAlign(RIGHT);
    textSize(32);
    text("ammo: " + gameManager.entityManager.bulletsRemaining, width-10, 64);
  }
  
  void displayGameOver(){
  
    fill(255,0,0);
    textAlign(CENTER);
    textSize(128);
    text("Game Over", width/2, height/2);
    fill(255);
    textSize(32);
    text("points: " + gameManager.player.score, width/2, height/2 + 32);
    text("wave: " + gameManager.waveManager.waveNumber, width/2, height/2 + 64);
  
  }
  
  void displayMainMenu(){
    startGameButton.display();
  }
  
  void displayPause(){
    fill(255);
    textAlign(CENTER);
    textSize(128);
    text("PAUSE", width/2, height/2);
    
    textSize(32);
    text("press 'p' to return", width/2, height/2 + 64);
    
    displayMoney(width/2, height-64);
  }
  
}
