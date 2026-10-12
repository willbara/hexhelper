onClipEvent(enterFrame){
   with(_parent)
   {
      capital = _parent.board.hw_parties_capitals[_parent.board.turn_party].town_name;
      gotoAndStop(_parent.board.turn_party + 2);
   }
}
