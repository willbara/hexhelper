onClipEvent(load){
   if(_parent.board.available_parties[2] == -1)
   {
      _alpha = 50;
      _parent.btn_2.useHandCursor = false;
   }
   party = 2;
}
