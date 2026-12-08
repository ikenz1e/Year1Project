class ShopItem{
 
  // instance of gameManager
  GameManager gameManager;
  float x,y;
  int iconWidth, iconHeight;
  int cost;
  float dCost;
  String name;
  // the upgrade that this shop item applies to
  Upgrade upgrade;
  
  PImage icon;
  
  // constructor taking centre x and y, width and height and the instance of GameManager
  public ShopItem(int iWidth, int iHeight, Upgrade iUpgrade, int iCost, float iDCost, GameManager GM){
    // assigning attributes
    iconWidth = iWidth;
    iconHeight = iHeight;
    upgrade = iUpgrade;
    cost = iCost;
    dCost = iDCost;
    name = iUpgrade.name;
    gameManager = GM;
    icon = loadImage("res/UI/shop/limeIcon.png");
    icon.resize(iconWidth, iconHeight);
  }
  
  // method to display shop item on the screen
  public void display(float x, float y){
    imageMode(CENTER);
    image(icon, x, y);
    // black text
    fill(0);
    textAlign(CENTER);
    textSize(32);
    this.x = x;
    this.y = y;
    text(cost,x,y);
    textSize(16);
    text(name,x,y+24);
  }
  
  // method to run code when the ShopItem is clicked
  public void onClick(){
    buy();
  }
  
  // method to buy the ShopItem
  public void buy(){
    if(gameManager.player.money >= cost){
      gameManager.player.money -= cost;
      applyUpgrade();
    }
  }
  
  // method used to apply the upgrade (blank by default)
  public void applyUpgrade(){
    upgrade.apply();
    cost *= dCost;
    println(cost);
  }
  
  // method to check if the mouse cursor is within the bounds of the clickable area for the current item
  public boolean checkMouseInBounds(){
    if(mouseX > x - iconWidth/2 && mouseX < x + iconWidth/2 // is within x bounds
    && mouseY > y - iconHeight/2 && mouseY < y + iconHeight/2){ // is within y bounds
      return true;
    }
    return false;
  
  }

}
