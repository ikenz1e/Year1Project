abstract class Animation{
  
  GameManager gameManager;
  
  int numAnimationImages;
  int animationDuration;
  PImage[] animationImages;
  float animationX, animationY;
  boolean playing = true;
  
  
  PImage currentAnimationImage;
  int currentImageIndex;
  int animationCounter = 0;
  
  Animation(float x, float y, int numImages, int duration, GameManager GM){
    gameManager = GM;
    
    animationX = x;
    animationY = y;
    numAnimationImages = numImages;
    animationImages = new PImage[numAnimationImages];
    animationDuration = duration;
    getImages();
    
    currentImageIndex = numAnimationImages-1;
    currentAnimationImage = animationImages[currentImageIndex];
  }
  
  void play(){
    if(playing){
      image(currentAnimationImage, animationX, animationY);
      animationCounter++;
      if(animationCounter % (animationDuration/numAnimationImages) == 0){
        currentImageIndex--;
        // animation has ended
        if(currentImageIndex < 0){
          playing = false;
          gameManager.animationManager.removeAnimation(this);
          return;
        }
        currentAnimationImage = animationImages[currentImageIndex];
      }
    }
  }
  abstract void getImages();
  
}

class EnemyExplosionAnimation extends Animation{
  
  EnemyExplosionAnimation(float x, float y, GameManager GM){
    super(x,y, 16, 32, GM);
  }

  void getImages(){
    for(int i = 0; i < numAnimationImages; i++){
      animationImages[i] = loadImage("res/enemies/explosion/explosion_"+i+".png");
      animationImages[i].resize(45,45);
    }
  }
}
