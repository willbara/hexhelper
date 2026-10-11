onClipEvent(load){
   if(_parent.board.available_parties[0] == -1)
   {
      _alpha = 50;
      _parent.btn_0.useHandCursor = false;
   }
   party = 0;
}
