onClipEvent(load){
   if(_parent.board.available_parties[1] == -1)
   {
      _alpha = 50;
      _parent.btn_1.useHandCursor = false;
   }
   party = 1;
}
