onClipEvent(enterFrame){
   with(_parent)
   {
      if(erosion_frame == 6)
      {
         var board = _parent._parent;
         var msk = flash.display.BitmapData.loadBitmap("e_" + erosion_frame + ".png");
         msk = flipBitmap(msk,f1,f2);
         msk = rotateBitmap(msk,r);
         board.background_2.copyPixels(board.background_1,new flash.geom.Rectangle(x = _parent._x - 85,y = _parent._y - 85,w = 170,h = 170),new flash.geom.Point(_parent._x - 85,_parent._y - 85),msk,new flash.geom.Point(0,0),true);
         mask.dispose();
      }
      else if(erosion_frame == 7)
      {
         var board = _parent._parent;
         var i = 0;
         while(i < 15)
         {
            var grave = flash.display.BitmapData.loadBitmap("n_" + (rand(6) + 1) + ".png");
            pasteBitmap(_parent._x + 25 - rand(50) - 7,_parent._y + 20 - rand(40) - 15,grave,board.background_2,true);
            grave.dispose();
            i++;
         }
      }
      erosion_frame++;
   }
}
