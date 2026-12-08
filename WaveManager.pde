class WaveManager{
 
  GameManager gameManager;
  
  // the minimum/original values for each attribute
  final int MIN_DIFFICULTY = 0;
  final int MIN_MAXENEMIES = 5;
  final int MIN_SPAWNRATE = 1;
  final int MIN_WAVENUMBER = 1;
  final int MIN_PASS = 10;
  
  // difficulty used to decide which enemies can be spawned
  int currentDifficulty;
  // the maximum number of enemies at the current wave
  int currentMaxEnemies;
  // the spawn rate of enemies (enemies per second)
  int enemySpawnRate;
  // the score needed to move onto the next wave
  int passScore;
  
  // the number of the current wave
  int waveNumber;
  
  // to keep track of the current number of enemies killed
  int currentKilled;

  
  public WaveManager(GameManager GM){
    gameManager = GM;
    //all attributes start on their minimum values
    currentDifficulty = MIN_DIFFICULTY;  
    currentMaxEnemies = MIN_MAXENEMIES;
    enemySpawnRate = MIN_SPAWNRATE;
    passScore = MIN_PASS;
    waveNumber = MIN_WAVENUMBER;
    
    currentKilled = 0;
  }
  
  public void update(){
    if(currentKilled >= passScore){
      // stop spawning new enemies once all enemies have been killed for this wave
      gameManager.spawning = false;
      // if the user has killed enough enemies and there are no enemies left then the wave can be incremented
      if(gameManager.entityManager.enemies.size() == 0){
        gameManager.stateManager.setState(State.COOLDOWN);
      }
    }
  }
  
  public void resetWaves(){
    // reset all attributes to their original values
    currentDifficulty = MIN_DIFFICULTY;  
    currentMaxEnemies = MIN_MAXENEMIES;
    enemySpawnRate = MIN_SPAWNRATE;
    passScore = MIN_PASS;
    waveNumber = MIN_WAVENUMBER;
  }
  
  public void increaseWave(){
    currentKilled = 0;
    // increment the wave 
    waveNumber++;
    // wave difficulty increases by 1 every time
    currentDifficulty++;
    // the maximum number of enemies doubles and enemy spawn rate increases by 1 every 4 waves
    if(waveNumber % 4 == 0){
      currentMaxEnemies *= 2;
      enemySpawnRate++;
      // max spawn counter = 1 second (60 frames) / enemiesPerSecond (enemySpawnRate)
      gameManager.maxEnemySpawnCounter = 60/enemySpawnRate;
    }
    // pass score increases by 5 every 3 waves
    if(waveNumber % 3 == 0){
      passScore += 5;
    }
    
    gameManager.entityManager.bulletsRemaining = gameManager.entityManager.MAX_BULLETS;
    // update available enemies for the current wave/difficulty
    gameManager.entityManager.updateAvailableEnemies();
    // set spawning back to true
    gameManager.spawning = true;
    // set the state back to the game state
    gameManager.stateManager.setState(State.GAME);
  }
  
}
