class ShopManager{

  PImage shopBackground;
    
  // array of type ShopItem to store all items in the shop
  ShopItem[] shopItems;
  // instance of the GameManager
  GameManager gameManager;
  // constructor, takes the instance of GameManager to be passed when initialising ShopItems
  public ShopManager(GameManager GM){
    // assigning attributes
    gameManager = GM;
    shopItems = new ShopItem[5];
    // load the shop items
    loadShopItems();
    
    loadShopImages();
  }
  
  void loadShopImages(){
    shopBackground = loadImage("res/UI/shop/ShopBackground.png");
  }
  
  // method to load all ShopItem sinto the shopitems array
  private void loadShopItems(){
    // upgrades
    MoreAmmoUpgrade moreAmmo = new MoreAmmoUpgrade(gameManager);
    MoreHealthUpgrade moreHealth = new MoreHealthUpgrade(gameManager);
    MoreDamageUpgrade moreDamage = new MoreDamageUpgrade(gameManager);
    
    // items
    shopItems[0] = new ShopItem(100,100,moreAmmo, 10, 1.5, gameManager);
    shopItems[1] = new ShopItem(100,100,moreHealth, 30, 1.5, gameManager);
    shopItems[2] = new ShopItem(100,100,moreDamage, 50, 1.5, gameManager);
  }
  
  public void displayShopMenu(){
    float menuHeight = 150;
    float menuWidth = width;
    shopBackground.resize((int)menuWidth, (int)menuHeight);
    float x = 0;
    float y = height - menuHeight;
    imageMode(CORNER);
    image(shopBackground,x,y);
    
    int itemPadding = 20;
    
    displayItems(x+itemPadding,y+itemPadding, (float)itemPadding);
  }
  
  // method to display all shop items 
  public void displayItems(float startX, float y, float itemSpacing){
    float displayX = startX;
    float displayY = y;
    for(ShopItem item : shopItems){
      if(item != null){
        item.display(displayX + item.iconWidth, displayY + item.iconHeight/2);
        displayX += itemSpacing + item.iconWidth;
      }
    }
  }

}
