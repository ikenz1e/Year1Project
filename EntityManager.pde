// responsible for handling all enemies, bullets and other moving entities 
class EntityManager{
  
  GameManager gameManager;
  
  public EntityManager(GameManager GM){
    gameManager = GM;
    loadEnemyTypes();
    updateAvailableEnemies();
  }
  
  // bullets
  int MAX_BULLETS = 1;
  int bulletsRemaining = MAX_BULLETS;
  //Bullet[] bulletArray = new Bullet[MAX_BULLETS];
  ArrayList<Bullet> bulletArray = new ArrayList<>();
  
  public void addBullet(Bullet bullet){
    if(bulletArray.size() < MAX_BULLETS){
      bulletArray.add(bullet);
      bulletsRemaining--;
    }
    
  }
  
  public void removeBullet(Bullet bullet){
    bulletArray.remove(bullet);
    bulletsRemaining++;
  }
  
  public void updateBullets(){
    for(int i = 0; i < bulletArray.size(); i++){
      bulletArray.get(i).update();
    }
  }
  
  public void displayBullets(){
    for(Bullet bullet : bulletArray){
      if(bullet != null){
        bullet.display();
      }
    }
  }
  
  public void resetBullets(){
    bulletArray.clear();
  }
  
  // enemies
  // using array list since the max number of enemies may change
  ArrayList<Enemy> enemies = new ArrayList<Enemy>();
  // using hashmap to store enemy types and the difficulty required
  // key = enemy type, value = difficulty required
  HashMap<EnemyType, Integer> enemyTypes = new HashMap<>();
  
  ArrayList<EnemyType> availableEnemyTypes = new ArrayList<EnemyType>(); 
  public void loadEnemyTypes(){
    // enemy types should be put in the hash map in order of difficulty or else enemies will not be added to the available enemies array list on the correct wave
    enemyTypes.put(EnemyType.BASIC, 0);
    enemyTypes.put(EnemyType.HARD, 2);
  }
  
  public void updateAvailableEnemies(){
    // loop through enemyTypes hashmap
    for(EnemyType type : enemyTypes.keySet()){
      // if the value stored for the current type is valid for the current difficulty
      if(enemyTypes.get(type) <= gameManager.waveManager.currentDifficulty){
        // add it to the available enemy types arraylist
        availableEnemyTypes.add(type);
      }
    }
  }
  
  public void addEnemy(Enemy enemy){
    if(enemies.size() < gameManager.waveManager.currentMaxEnemies){
      enemies.add(enemy);
    }
  }
  
  public void removeEnemy(Enemy enemy){
    enemies.remove(enemy);
  }
  
  public void updateEnemies(){
    for(int i = 0; i < enemies.size(); i++){
      enemies.get(i).update();
    }
  }
  
  public void displayEnemies(){
    for(Enemy enemy : enemies){
      enemy.display();
    }
  }
  
  public void resetEnemies(){
   
    enemies.clear();
    
  }
  
  public void spawnEnemy() {
    // pick a random position on screen
    int spawnX, spawnY;
    int randX = (int)random(0, width);
    int randY = (int)random(0, height);
    // calculate the distance from the random position to each side
    float distRight, distLeft, distUp, distDown;
    distRight = width-randX;
    distLeft = randX;
    distUp = randY;
    distDown = height-randY;

    // assume distRight is smallest
    float smallest = distRight;
    // compare with others to find the true smallest value (closest edge)
    if (distLeft < smallest) {
      smallest = distLeft;
    }
    if (distUp < smallest) {
      smallest = distUp;
    }
    if (distDown < smallest) {
      smallest = distDown;
    }

    // move spawn location based on which side is smallest
    // right side
    if (smallest == distRight) {
      spawnX = width;
      spawnY = randY;
    } else if (smallest == distLeft) { // left side
      spawnX = 0;
      spawnY = randY;
    } else if (smallest == distDown) { // bottom
      spawnX = randX;
      spawnY = height;
    } else { // top / any cases that have been missed
      spawnX = randX;
      spawnY = 0;
    }

    // calculate direction
    PVector enemyDir = new PVector(gameManager.player.x - spawnX, gameManager.player.y-spawnY);
    enemyDir.normalize();
    
    // pick a random enemy type from available enemies array list
    EnemyType type = availableEnemyTypes.get((int)random(0,availableEnemyTypes.size()));
    switch(type){
      case BASIC:
        addEnemy(new BasicEnemy(spawnX, spawnY, enemyDir, gameManager));
        break;
      case HARD:
        addEnemy(new HardEnemy(spawnX, spawnY, enemyDir, gameManager));
        break;
      default:
        addEnemy(new BasicEnemy(spawnX, spawnY, enemyDir, gameManager));
    }
    
    
  }
  
  public void killEnemy(Enemy enemy){
    gameManager.animationManager.addAnimation(new EnemyExplosionAnimation(enemy.x, enemy.y, gameManager));
    removeEnemy(enemy);
    gameManager.player.score++;
    gameManager.player.money += enemy.dropAmount;
    gameManager.waveManager.currentKilled++;
  }
  
}
