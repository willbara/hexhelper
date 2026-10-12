onClipEvent(enterFrame){
   numOnly(_parent.map_select);
   _parent.d0.inactive(_root.difficulty == 0);
   _parent.d5.inactive(_root.difficulty == 5);
   _parent.d10.inactive(_root.difficulty == 10);
}
