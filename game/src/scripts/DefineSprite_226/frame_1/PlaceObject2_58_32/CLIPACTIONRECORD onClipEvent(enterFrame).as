onClipEvent(enterFrame){
   _root.s_happy.setVolume(_root.s_happy.getVolume() - _root.s_happy.getVolume() / 20);
   _root.s_doom.setVolume(_root.s_doom.getVolume() + (100 - _root.s_doom.getVolume()) / 20);
}
