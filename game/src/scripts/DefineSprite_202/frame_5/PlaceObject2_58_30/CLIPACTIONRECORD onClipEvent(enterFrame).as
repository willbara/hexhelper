onClipEvent(enterFrame){
   with(_parent)
   {
      gauge.gotoAndStop(Math.ceil((y + i * _parent.board.hw_ymax) / (_parent.board.hw_ymax * _parent.board.hw_parties_count) * 100));
      calcAIHelpers(i,y,_parent.board);
      y++;
      if(y >= _parent.board.hw_ymax)
      {
         y = 0;
         i++;
         if(i >= _parent.board.hw_parties_count)
         {
            _parent.play();
         }
      }
   }
}
