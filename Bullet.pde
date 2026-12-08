class Bullet{
 
  // direction speed and position of the bullet
  float xDir, yDir, angle;
  int speed;
  float x,y;
  
  RectCollider collider;
  
  // constructor taking the initial position, speed and direction
  public Bullet(float ix, float iy, PVector dir,float iAngle, int iSpeed){
    xDir = dir.x;
    yDir = dir.y;
    speed = iSpeed;
    angle = iAngle;
    x = ix;
    y = iy;
    
    collider = new RectCollider(x,y,50,15);
  }
  
  void update(){
    // move bullet based on speed and direction
    x += xDir * speed;
    y += yDir * speed;
    
    collider.x += xDir * speed;
    collider.y += yDir * speed;
    
    //for(Enemy enemy : gameManager.entityManager.enemyArray){
     
    //  if(enemy != null){
    //    collider.checkCollision(enemy.collider);
    //  }
      
    //}
    
    if(x<50 || y < 15 || x > width || y > height){
      gameManager.entityManager.removeBullet(this);
    }
    
  }
  
  void display(){
    // rotate the bullet
    pushMatrix();
    translate(x,y);
    rotate(angle);
    fill(245, 229, 59);
    rect(0,0,50,15);
    popMatrix();
    
  }
  
}
