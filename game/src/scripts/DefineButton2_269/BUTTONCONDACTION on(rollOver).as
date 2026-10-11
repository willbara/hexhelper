on(rollOver){
   if(town_sign._visible)
   {
      this.swapDepths(_parent.hw_top_field_depth);
   }
   control.useHandCursor = selected;
   if(_parent.hw_init && selected)
   {
      _parent.turn_party = party;
   }
   over = true;
}
