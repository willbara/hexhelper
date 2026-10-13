onClipEvent(load){
   caption = "sign a pact";
   operation = function(button)
   {
      board = _root.game_board;
      wnd = button._parent.attachMovie("sign_pact","wnd",button._parent.getNextHighestDepth());
      wnd._x = 400;
      wnd._y = 300;
      board.stop();
   };
   style = "white";
}
