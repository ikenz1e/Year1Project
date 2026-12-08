// collider super class used as base for all other collider classes and for collision detection - hitboxes
// abstract as does not contain any functionality for collision detection
abstract class Collider {
 
  // base attributes
  float x,y;
  float colliderWidth, colliderHeight;
  
  // constructor
  public Collider(float ix, float iy, float iWidth, float iHeight){
    x = ix;
    y = iy;
    colliderWidth = iWidth;
    colliderHeight = iHeight;
  }
  
  // all colliders must have checkCollision(Collider other) method, abstract since different shape colliders may have different collision detection functionality
  public abstract boolean checkCollision(Collider other);
}

class CircleCollider extends Collider{
 
  public CircleCollider(float ix, float iy, float radius){
    super(ix, iy, radius, radius);
  }
  
  // method to check collision with another collider
  public boolean checkCollision(Collider other){
   
    // assume other collider is circle for now
    // if distance between the centre of this collider and the centre of the other collider is less than the radius of this collider, there is a collision
    if(dist(x,y,other.x,other.y) <= this.colliderWidth){
      return true;
    }
    // return false if no collision
    return false;
    
  }
  
}

class RectCollider extends Collider{
 
  public RectCollider(float ix, float iy, float iWidth, float iHeight){
    super(ix,iy,iWidth, iHeight);
  }
  
  public boolean checkCollision(Collider other){
    // unused
    return false;
  }
  
}
