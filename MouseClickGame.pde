GameManager gameManager;

void setup(){ 
  size(750,750);
  
  gameManager = new GameManager();
}

void draw(){
 
  background(0);
  gameManager.update();
  gameManager.display();
  
}

void keyTyped(){
 
  if(key == ENTER){
    if(gameManager.stateManager.currentState == State.GAME_OVER){
      gameManager.restart();
    }
    else if(gameManager.stateManager.currentState == State.COOLDOWN){
      gameManager.waveManager.increaseWave();
    }
  }
  else if(key == 'p'){
    if(gameManager.stateManager.currentState == State.GAME){
      gameManager.stateManager.setState(State.PAUSE);
    }else if(gameManager.stateManager.currentState == State.PAUSE){
      gameManager.stateManager.setState(State.GAME);
    }
  }
  
}

// using mouse pressed to register when mouse has been clicked
void mousePressed(){
 
  if(gameManager.stateManager.currentState == State.GAME && mouseButton == LEFT){
    gameManager.player.shoot();
  }else if(gameManager.stateManager.currentState == State.COOLDOWN && mouseButton == LEFT){
    for(ShopItem item : gameManager.shopManager.shopItems){
      if(item != null){
        if(item.checkMouseInBounds()){
          item.onClick();
        }
      }
    }
  }else if(gameManager.stateManager.currentState == State.MAIN_MENU && mouseButton == LEFT){
    if(gameManager.userInterface.startGameButton.checkMouseInBounds()){
      gameManager.userInterface.startGameButton.onClick();
    }
  }
  
}
