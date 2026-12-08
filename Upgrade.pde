// abstract class used as baseline for all upgrades
abstract class Upgrade{

  String name;
  String description;
  GameManager gameManager;
  public Upgrade(String iName, String iDesc, GameManager GM){
    name = iName;
    description = iDesc;
    gameManager = GM;
  }
  
  // method to apply the upgrade to the player
  abstract public void apply();
}

class MoreAmmoUpgrade extends Upgrade{

  public MoreAmmoUpgrade(GameManager GM){
    super("more ammo", "add 1 more to your maximum ammo",GM);
  }

  public void apply(){
    gameManager.entityManager.MAX_BULLETS++;
    println("applied more ammo");
  }
}

class MoreHealthUpgrade extends Upgrade{

  public MoreHealthUpgrade(GameManager GM){
    super("more health", "increase max health by 1", GM);
  }
  
  public void apply(){
    gameManager.player.maxHealth++;
  }

}

class MoreDamageUpgrade extends Upgrade{
  
  public MoreDamageUpgrade(GameManager GM){
    super("more damage", "increase damage dealt by bullets", GM);
  }
  
  public void apply(){
    gameManager.player.bulletDamage++;
  }

}
