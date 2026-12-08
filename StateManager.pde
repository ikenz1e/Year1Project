// used for managing states
class StateManager {
  
  // the current state of the game
  State currentState;
  
  public StateManager(State initialState){
    currentState = initialState;
  }
  
  // set the state using the State enum
  public void setState(State newState){
    currentState = newState;
  }
  
}


enum State{
 
  GAME,
  GAME_OVER,
  MAIN_MENU,
  PAUSE,
  COOLDOWN
  
}
