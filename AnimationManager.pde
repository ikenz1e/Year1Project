class AnimationManager{

  ArrayList<Animation> currentAnimations = new ArrayList<>();
  
  void addAnimation(Animation animation){
    currentAnimations.add(animation);
  }
  
  void removeAnimation(Animation animation){
    currentAnimations.remove(animation);
  }
  
  void playAnimations(){
    for(int i = 0; i < currentAnimations.size(); i++){
      if(currentAnimations.get(i) != null){
        currentAnimations.get(i).play();
      }
    }
  }
  
}
