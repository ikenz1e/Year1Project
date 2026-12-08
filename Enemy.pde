// parent class for all enemies
class Enemy{

  int difficulty;
  float x,y,speed,radius;
  PVector direction;
  GameManager gameManager;
  int damage;
  int health;
  int dropAmount;
  PImage[] images = new PImage[30];
  PImage[] explosionImages = new PImage[16];
  PImage currentImage;
  CircleCollider collider;
  
  public Enemy(float ix, float iy, float iSpeed, PVector dir, int iDmg, int iHealth, int iDropAmnt, GameManager GM){
    
    x = ix;
    y = iy;
    speed = iSpeed;
    direction = dir;
    gameManager = GM;
    damage = iDmg;
    health = iHealth;
    dropAmount = iDropAmnt;
    radius = 45;
    
    collider = new CircleCollider(x,y,radius);
    loadImages();
    currentImage = images[0];
  }
  
  private void loadImages(){
    // enemy body
    for(int i = 1; i < 31; i++){
      images[i-1] = loadImage("res/enemies/enemy"+i+".png");
      images[i-1].resize((int)radius,(int)radius);
    }
    // explosion animation
    
  }
  
  void update(){
    // update enemy position
    x += speed * direction.x;
    y += speed * direction.y;
    
    // update collider position
    collider.x += speed * direction.x;
    collider.y += speed * direction.y;
   
    if(collider.checkCollision(gameManager.player.collider)){
      gameManager.entityManager.removeEnemy(this);
      gameManager.player.takeDamage(damage);
    }
    
    for(int i = 0; i < gameManager.entityManager.bulletArray.size(); i++){
      if(collider.checkCollision(gameManager.entityManager.bulletArray.get(i).collider)){
          takeBulletDamage();
          gameManager.entityManager.removeBullet(gameManager.entityManager.bulletArray.get(i));
        }
    }
    
  }
  
  void takeBulletDamage(){
    
    health -= gameManager.player.bulletDamage;
    if(health <= 0){
      gameManager.entityManager.killEnemy(this);
    }
    
  }
  
  int imgNum = 0;
  int imgCounter = 0;
  
  void display(){
    imgCounter++;
    if(imgCounter == 5){
      imgNum++;
      imgCounter = 0;
      if(imgNum > 29){
        imgNum = 0;
      }
      currentImage = images[imgNum];
    }
    imageMode(CENTER);
    image(currentImage, x, y);
  }
  
}

// basic enemy is easiest, difficulty 0, has a speed of 2 and damage of 1
class BasicEnemy extends Enemy{
 
  public BasicEnemy(float ix, float iy, PVector dir, GameManager GM){
    super(ix,iy,2,dir,1,1, 1,GM);
    difficulty = 0;
  }
  
}
// used for testing harder enemy
class HardEnemy extends Enemy{
 
  public HardEnemy(float ix, float iy, PVector dir, GameManager GM){
    super(ix,iy,4,dir,2,5, 3,GM);
    difficulty = 2;
  }
  
}

enum EnemyType{
  
  BASIC,
  HARD
  
}
