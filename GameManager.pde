class GameManager {

  // main player instance
  Player player;

  // aspect handling
  EntityManager entityManager;
  StateManager stateManager;
  WaveManager waveManager;
  ShopManager shopManager;
  UI userInterface;
  AnimationManager animationManager;

  // global variables
  boolean spawning; 
  int enemySpawnCounter;
  int maxEnemySpawnCounter;

  // constructor
  public GameManager() {
    waveManager = new WaveManager(this);
    entityManager = new EntityManager(this);
    stateManager = new StateManager(State.MAIN_MENU);
    shopManager = new ShopManager(this);
    userInterface = new UI(this);
    animationManager = new AnimationManager();
    spawning = true;
    
    maxEnemySpawnCounter = 60;
    enemySpawnCounter = maxEnemySpawnCounter;

    player = new Player(width/2, height/2, 100, this);
  }

  // main update method
  public void update() {
    switch(stateManager.currentState){
      // GAME state
      case GAME:
        player.update();
        entityManager.updateEnemies();
        entityManager.updateBullets();
        waveManager.update();
        enemySpawnCounter--;
        
        if (enemySpawnCounter <= 0 && spawning) {
          entityManager.spawnEnemy();
          enemySpawnCounter = maxEnemySpawnCounter;
        }
        break;
      default:
        break;
      
    
    }
   
  }

  public void display() {
    switch(stateManager.currentState){
      // code for drawing to the screen in the main menu state
      case MAIN_MENU:
        userInterface.displayMainMenu();
        break;
      // code for drawing to the screen in the game state
      case GAME:
        player.display();
        entityManager.displayEnemies();
        entityManager.displayBullets();
    
        animationManager.playAnimations();
    
        userInterface.displayScore();
        userInterface.displayWave();
        userInterface.displayHealth();
        userInterface.displayAmmo();
        break;
      // code for drawing to the screen in the game over state
      case GAME_OVER:
        player.display();
        entityManager.displayEnemies();
        entityManager.displayBullets();
        
        userInterface.displayGameOver();
        userInterface.displayHealth();
        break;
      // code for drawing to the screen in the cooldown state
      case COOLDOWN:
        player.display();
        entityManager.displayEnemies();
        entityManager.displayBullets();
        
        userInterface.displayMoney();
        //shopManager.displayItems();
        shopManager.displayShopMenu();
        break;
      // code for drawing to the screen in the pause state
      case PAUSE:
        player.display();
        entityManager.displayEnemies();
        entityManager.displayBullets();
        
        userInterface.displayScore();
        userInterface.displayHealth();
        userInterface.displayAmmo();
        userInterface.displayWave();
        userInterface.displayPause();
        break;
      default:
        break;
      
    }
    
  }
  
  // reset all values 
  public void restart(){
    player.maxHealth = 10;
    player.health = player.maxHealth;
    player.bulletDamage = player.originalBulletDamage;
    player.score = 0;
    entityManager.resetEnemies();
    entityManager.resetBullets();
    waveManager.resetWaves();
    stateManager.setState(State.GAME);
  }
  
  public void gameOver(){
    stateManager.setState(State.GAME_OVER);
  }
  
}
