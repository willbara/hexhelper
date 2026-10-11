onClipEvent(load){
   if(_parent.board.available_parties[3] == -1)
   {
      _alpha = 50;
      _parent.btn_3.useHandCursor = false;
   }
   party = 3;
}
