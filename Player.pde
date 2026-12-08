class Player{
 
  // player size and position (x and y as centre of ellipse)
  float x,y, playerRadius;
  
  float cannonX,cannonY,cannonWidth,cannonHeight;
  
  // vector for which direction the player should be pointing
  PVector direction;
  int health;
  int maxHealth;
  int bulletDamage;
  int originalBulletDamage;
  int score;
  int money;
  
  PImage[] images = new PImage[60];
  PImage currentImage;
  int imgNum = 0;
  
  CircleCollider collider;
  
  GameManager gameManager;
  
  // constructor taking the size and position parameters
  public Player(float ix, float iy, float iRadius, GameManager GM){
     gameManager = GM;
     // assigning player size and position
     x = ix;
     y = iy;
     playerRadius = iRadius;
     maxHealth = 10;
     health = maxHealth;
     score = 0;
     money = 0;
     
     originalBulletDamage = 1;
     bulletDamage = originalBulletDamage;
     
     // calculating and assigning the direction
     direction = new PVector(mouseX - x, mouseY - y);
     direction.normalize();
     
     //cannon = new Cannon(this, direction);

    // cannon width is 40% of the player body radius
    cannonWidth = playerRadius * 0.4;
    // cannon height is half the width
    cannonHeight = cannonWidth/2;
     
    collider = new CircleCollider(x,y,playerRadius);
    
    loadImages();
    
  }
  
  private void loadImages(){
    for(int i = 0; i < 60; i++){
      images[i] = loadImage("res/player/planet"+i+".png");
      images[i].resize((int) playerRadius,(int) playerRadius);
    }
    currentImage = images[0];
  }
  
  // player update method
  public void update(){
    updateDirection();
  }
  
  public void display(){
  
    // matrix to rotate the player
    pushMatrix();
    // set origin to be the centre of the player
    translate(x,y);
    // calculate angle
    float angle = calculateAngle();
    // rotate matrix
    rotate(angle);
    // the body should be drawn at the origin of the current coordinate matrix
    displayPlayer(0, 0);
    // restore coordinate matrix
    popMatrix();
  }
  
  // to display the body
  public void displayPlayer(int displayX, int displayY){
    // draw cannon
    fill(128,128,128);
    rectMode(CENTER);
    cannonX = displayX + playerRadius - cannonWidth*0.8;
    cannonY = displayY;
    rect(cannonX,cannonY,cannonWidth,cannonHeight);
    //cannon.display();
    
    // draw player body
    imageMode(CENTER);
    image(currentImage, displayX,displayY);
    imgNum++;
    if(imgNum >= 60){
      imgNum = 0;
    }
    currentImage = images[imgNum];
    
  }
  
  private float calculateAngle(){
    // calculate the angle of rotation using arctan and the direction
    // from the centre of the player to the mouse position
    return atan2(mouseY-y, mouseX-x);
  }
  
  public void updateDirection(){
  
    // should make sure the direction vector is always facing the mouse
    if(direction.x != mouseX - x || direction.y != mouseY - y){
      direction.x = mouseX - x;
      direction.y = mouseY - y;
      // the direction should always be normalised 
      direction.normalize();
    }
  }
  
  public void shoot(){
    // using the game manager add a new bullet 
    // by adding the radius * direction.x/direction.y the bullet should spawn at the cannon
    if(gameManager.stateManager.currentState == State.GAME){
      gameManager.entityManager.addBullet(new Bullet(x + playerRadius*direction.x,y + playerRadius*direction.y,direction,calculateAngle(), 9));
  }
  }
  
  public void takeDamage(int amount){
    health -= amount;
    if(health <= 0){
      health = 0;
      gameManager.gameOver();
    }
    
  }
  
}
