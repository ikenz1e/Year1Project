abstract class Button{

  // centre x,y and button width and height
  float x,y,buttonWidth,buttonHeight;
  // background and text colours
  color bgColour, textColour;
  // should the button be filled in 
  boolean isFilled;
  // the text to display within the button
  String buttonText;
  
  GameManager gameManager;
  
  // constructor
  public Button(float ix, float iy, float iWidth, float iHeight, color iBg, color iTxtColour, boolean fill, String iText, GameManager GM){
    x = ix;
    y = iy;
    buttonWidth = iWidth;
    buttonHeight = iHeight;
    bgColour = iBg;
    textColour = iTxtColour;
    isFilled = fill;
    buttonText = iText;
    gameManager = GM;
  }
  
  // display method - the same for all buttons hence not abstract
  public void display(){
    if(!isFilled){
      // not filled - just outline and text
      rectMode(CENTER);
      noFill();
      stroke(bgColour);
      rect(x,y,buttonWidth,buttonHeight);
    }else{
      // filled - fill in rect, no border
      noStroke();
      fill(bgColour);
      rectMode(CENTER);
      rect(x,y,buttonWidth,buttonHeight);
    }
    // drawing text is the same in all cases
    fill(textColour);
    textAlign(CENTER);
    textSize(buttonHeight * 0.5);
    text(buttonText, x, y);
  }
  
  // method for checking if the mouse is within the button - same for all buttons
  public boolean checkMouseInBounds(){ 
    return mouseX <= x + buttonWidth/2 && mouseX >= x - buttonWidth/2 && mouseY <= y + buttonHeight/2 && mouseY >= y - buttonHeight/2;
  }
  
  // onClick method - different for all buttons, hence abstract method
  abstract void onClick();

}

class StartGameButton extends Button{

  public StartGameButton(float ix, float iy, float iWidth, float iHeight, color iBg, color iTxtColour, boolean fill, GameManager GM){
    super(ix, iy, iWidth, iHeight, iBg, iTxtColour, fill, "Start Game", GM);
  }
  
  void onClick(){
    gameManager.stateManager.setState(State.GAME);
  }
  
}
