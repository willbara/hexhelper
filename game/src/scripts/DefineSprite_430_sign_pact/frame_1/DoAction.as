modal.useHandCursor = false;
board.wnd_mode = true;
board.hw_parties_provinces_cp = _root.game_board.hw_parties_provinces_cp;
board.hw_status_names = _root.game_board.hw_status_names;
board.hw_parties_status = _root.game_board.hw_parties_status;
board.hw_parties_names = _root.game_board.hw_parties_names;
board.hw_parties_control = _root.game_board.hw_parties_control;
board.hw_peace = _root.game_board.hw_peace;
board.available_parties = Array(0,0,0,0);
var i = 0;
while(i < 4)
{
   if(board.hw_parties_control[i] == "human")
   {
      board.available_parties[i] = -1;
   }
   if(_root.game_board.hw_parties_capitals[i].party != i)
   {
      board.available_parties[i] = -1;
   }
   i++;
}
