on(release){
   if(_quality == "HIGH" || _quality == "BEST")
   {
      _quality = "MEDIUM";
   }
   else if(_quality == "MEDIUM")
   {
      _quality = "LOW";
   }
   else if(_quality == "LOW")
   {
      _quality = "HIGH";
   }
}
