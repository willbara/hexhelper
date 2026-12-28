_global.rnd_seed = Math.floor(Math.random() * 10000);
_global.rand = function(n)
{
   rnd_seed = (rnd_seed * 9301 + 49297) % 233280;
   return Math.floor(rnd_seed / 233280 * n);
};
_global.setSeed = function(sd)
{
   rnd_seed = sd;
};
_global.shuffle = function(a)
{
   var _loc2_ = 0;
   while(_loc2_ < a.length)
   {
      tmp = a[_loc2_];
      rn = rand(a.length);
      a[_loc2_] = a[rn];
      a[rn] = tmp;
      _loc2_ = _loc2_ + 1;
   }
};
_global.degToRad = function(deg)
{
   return 6.283185307179586 * (deg / 360);
};
_global.remChar = function(string, index)
{
   return string.slice(0,index) + string.slice(index + 1,string.length);
};
_global.numOnly = function(input)
{
   var _loc1_ = 0;
   var _loc3_;
   while(_loc1_ < input.text.length)
   {
      _loc3_ = input.text.charCodeAt(_loc1_);
      if(_loc3_ < 48 || _loc3_ > 57)
      {
         input.text = remChar(input.text,_loc1_);
      }
      _loc1_ = _loc1_ + 1;
   }
};
_global.pasteBitmap = function(px, py, bmp, target, merge_alpha)
{
   if(merge_alpha == undefined)
   {
      merge_alpha = true;
   }
   target.copyPixels(bmp,bmp.rectangle,new flash.geom.Point(px,py),null,null,merge_alpha);
};
_global.flipBitmap = function(bmp, h, v)
{
   var _loc4_ = new flash.geom.Matrix();
   _loc4_.scale(1,-1);
   _loc4_.translate(0,bmp.height);
   var _loc3_ = new flash.geom.Matrix();
   _loc3_.scale(-1,1);
   _loc3_.translate(bmp.width,0);
   var _loc2_ = new flash.geom.Matrix();
   _loc2_.scale(-1,-1);
   _loc2_.translate(bmp.width,bmp.height);
   var _loc6_;
   if(h && v)
   {
      _loc6_ = _loc2_;
   }
   else if(h)
   {
      _loc6_ = _loc3_;
   }
   else
   {
      if(!v)
      {
         return bmp;
      }
      _loc6_ = _loc4_;
   }
   var _loc5_ = new flash.display.BitmapData(bmp.width,bmp.height,true,0);
   _loc5_.draw(bmp,_loc6_);
   return _loc5_;
};
_global.rotateBitmap = function(bmp, deg)
{
   var _loc2_ = new flash.geom.Matrix();
   _loc2_.translate((- bmp.width) / 2,(- bmp.height) / 2);
   _loc2_.rotate(degToRad(deg));
   _loc2_.translate(bmp.width / 2,bmp.height / 2);
   var _loc3_ = new flash.display.BitmapData(bmp.width,bmp.height,true,0);
   _loc3_.draw(bmp,_loc2_);
   return _loc3_;
};
_global.setTint = function(color, clip)
{
   var _loc2_ = new flash.geom.Transform(clip);
   var _loc1_ = new flash.geom.ColorTransform();
   _loc1_.rgb = color;
   _loc2_.colorTransform = _loc1_;
};
_global.putBelow = function(a, b)
{
   if(g.getDepth() > b.getDepth())
   {
      a.swapDepths(b);
   }
};
_global.playSound = function(snd, volume, channel, loop)
{
   var _loc3_ = !loop ? 1 : 999999999;
   var _loc2_ = new Sound(_root[channel]);
   _loc2_.attachSound(snd);
   _loc2_.setVolume(volume);
   _loc2_.start(0,_loc3_);
};
_global.continueSound = function(sound, loop)
{
   var _loc2_ = !loop ? 1 : 999999999;
   if(!sound.position || sound.position == sound.duration)
   {
      sound.start(0,_loc2_);
   }
};
_global.createSound = function(snd, volume, channel)
{
   var _loc2_ = new Sound(_root[channel]);
   _loc2_.attachSound(snd);
   _loc2_.setVolume(volume);
   return _loc2_;
};
_global.getField = function(x, y, board)
{
   return board["f" + x + "x" + y];
};
_global.getFieldStr = function(x, y)
{
   return "f" + x + "x" + y;
};
_global.getFieldStrO = function(field)
{
   return "f" + field.fx + "x" + field.fy;
};
_global.findNeighbours = function(field)
{
   field.neighbours = new Array();
   if(field.fx % 2 == 0)
   {
      field.neighbours[0] = getField(field.fx + 1,field.fy,field._parent);
      field.neighbours[1] = getField(field.fx,field.fy + 1,field._parent);
      field.neighbours[2] = getField(field.fx - 1,field.fy,field._parent);
      field.neighbours[3] = getField(field.fx - 1,field.fy - 1,field._parent);
      field.neighbours[4] = getField(field.fx,field.fy - 1,field._parent);
      field.neighbours[5] = getField(field.fx + 1,field.fy - 1,field._parent);
   }
   else
   {
      field.neighbours[0] = getField(field.fx + 1,field.fy + 1,field._parent);
      field.neighbours[1] = getField(field.fx,field.fy + 1,field._parent);
      field.neighbours[2] = getField(field.fx - 1,field.fy + 1,field._parent);
      field.neighbours[3] = getField(field.fx - 1,field.fy,field._parent);
      field.neighbours[4] = getField(field.fx,field.fy - 1,field._parent);
      field.neighbours[5] = getField(field.fx + 1,field.fy,field._parent);
   }
};
_global.getFurtherNeighbours = function(field)
{
   var _loc2_ = new Array(field.neighbours[0].neighbours[0],field.neighbours[0].neighbours[1],field.neighbours[1].neighbours[1],field.neighbours[1].neighbours[2],field.neighbours[2].neighbours[2],field.neighbours[3].neighbours[3],field.neighbours[3].neighbours[4],field.neighbours[4].neighbours[4],field.neighbours[4].neighbours[5],field.neighbours[5].neighbours[5]);
   _loc2_.push(!field.neighbours[0] ? field.neighbours[5].neighbours[0] : field.neighbours[0].neighbours[5]);
   _loc2_.push(!field.neighbours[2] ? field.neighbours[3].neighbours[2] : field.neighbours[2].neighbours[3]);
   return field.neighbours.concat(_loc2_);
};
_global.getDistance = function(a, b)
{
   acx = a.fx * 5;
   bcx = b.fx * 5;
   if(a.fx % 2 == 0)
   {
      acy = a.fy * 10;
   }
   else
   {
      acy = a.fy * 10 + 5;
   }
   if(b.fx % 2 == 0)
   {
      bcy = b.fy * 10;
   }
   else
   {
      bcy = b.fy * 10 + 5;
   }
   return Math.sqrt(Math.pow(acx - bcx,2) + Math.pow(acy - bcy,2));
};
_global.canWalk = function(a, b, avoid_estate, avoid_water)
{
   if(!a || !b)
   {
      return false;
   }
   var _loc1_ = 0;
   while(_loc1_ < avoid_estate.length)
   {
      if(b.estate == avoid_estate[_loc1_])
      {
         return false;
      }
      _loc1_ = _loc1_ + 1;
   }
   if(!avoid_water)
   {
      return true;
   }
   if(a.type == "water" && b.type == "water")
   {
      return true;
   }
   if(a.type == "land" && b.type == "land")
   {
      return true;
   }
   if(a.type == "water" && b.type == "land")
   {
      return true;
   }
   if(b.type == "water" && a.estate == "port")
   {
      return true;
   }
   return false;
};
_global.move_cost = new Array(5,5,5,5,5,5);
_global.findPath = function(startf, endf, avoid_estate, avoid_water)
{
   if(!startf || !endf)
   {
      return null;
   }
   if(avoid_water == undefined)
   {
      avoid_water = true;
   }
   if(startf.type == "water")
   {
      avoid_water = false;
   }
   c_Walk = function(a, b)
   {
      return canWalk(a,b,avoid_estate,avoid_water);
   };
   var _loc2_ = new Array();
   var _loc5_ = new Array();
   var _loc10_ = new Object();
   var _loc6_ = new Object();
   _loc2_.push({field:startf});
   _loc2_[_loc2_.length - 1].tc = 0;
   var _loc3_;
   var _loc4_;
   var _loc1_;
   var _loc8_;
   var _loc7_;
   var _loc13_;
   while(_loc5_[_loc5_.length - 1].field != endf && _loc2_.length)
   {
      _loc3_ = _loc2_.shift();
      _loc4_ = 0;
      while(_loc4_ < 6)
      {
         if(c_Walk(_loc3_.field,_loc3_.field.neighbours[_loc4_]) || _loc3_.field.neighbours[_loc4_] == endf)
         {
            _loc1_ = new Object();
            _loc1_.field = _loc3_.field.neighbours[_loc4_];
            _loc8_ = getDistance(_loc1_.field,endf);
            _loc1_.parent = _loc3_;
            _loc1_.dc = move_cost[_loc4_] + _loc8_;
            _loc1_.tc = _loc3_.tc + move_cost[_loc4_];
            if(_loc6_[getFieldStrO(_loc1_.field)] == undefined)
            {
               if(_loc10_[getFieldStrO(_loc1_.field)] == undefined)
               {
                  _loc10_[getFieldStrO(_loc1_.field)] = _loc2_.length;
                  _loc2_.push(_loc1_);
               }
            }
            else if(_loc5_[_loc6_[getFieldStrO(_loc1_.field)]].tc > _loc1_.tc)
            {
               _loc5_[_loc6_[getFieldStrO(_loc1_.field)]] = _loc1_;
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_[getFieldStrO(_loc3_.field)] = _loc5_.length;
      _loc5_.push(_loc3_);
      if(_loc2_.length)
      {
         _loc7_ = 0;
         _loc4_ = 1;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_].dc < _loc2_[_loc7_].dc)
            {
               _loc7_ = _loc4_;
            }
            _loc4_ = _loc4_ + 1;
         }
         _loc13_ = _loc2_[0];
         _loc2_[0] = _loc2_[_loc7_];
         _loc2_[_loc7_] = _loc13_;
      }
   }
   if(!_loc2_.length)
   {
      return null;
   }
   var _loc11_ = new Array();
   var _loc12_ = _loc5_.length - 1;
   while(_loc11_[_loc11_.length - 1] != startf)
   {
      _loc11_.push(_loc5_[_loc12_].field);
      _loc12_ = _loc6_[getFieldStrO(_loc5_[_loc12_].parent.field)];
   }
   _loc11_.reverse();
   return _loc11_;
};
_global.selectField = function(field, select)
{
   if(field.hasOwnProperty("field"))
   {
      field = field.field;
   }
   field.selected = select;
   field.selected_i._visible = select;
};
_global.selectFields = function(fields, board)
{
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < board.hw_xmax)
   {
      _loc1_ = 0;
      while(_loc1_ < board.hw_ymax)
      {
         selectField(getField(_loc2_,_loc1_,board),false);
         _loc1_ = _loc1_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
   var _loc4_ = 0;
   while(_loc4_ < fields.length)
   {
      selectField(fields[_loc4_],true);
      _loc4_ = _loc4_ + 1;
   }
};
_global.addField = function(x, y, board)
{
   if(board["f" + x + "x" + y] != undefined)
   {
      board["f" + x + "x" + y].removeMovieClip();
   }
   nfield = board.attachMovie("field","f" + x + "x" + y,board.getNextHighestDepth());
   nfield.fx = x;
   nfield.fy = y;
   if(x == board.hw_xmax - 1 && y == board.hw_ymax - 1)
   {
      board.hw_top_field_depth = nfield.getDepth();
   }
   px = x * (board.hw_fw / 4 * 3) + board.hw_fw / 2;
   if(x % 2 == 0)
   {
      py = y * board.hw_fh + board.hw_fh / 2;
   }
   else
   {
      py = y * board.hw_fh + board.hw_fh;
   }
   nfield._x = px;
   nfield._y = py;
   nfield.land_id = -1;
   if(x == 1 && y == 1 || x == board.hw_xmax - 2 && y == 1 || x == board.hw_xmax - 2 && y == board.hw_ymax - 2 || x == 1 && y == board.hw_ymax - 2)
   {
      nfield.type = "land";
   }
   else
   {
      nfield.type = rand(10) <= 1 ? "land" : "water";
   }
   nfield.party = -1;
   nfield.capital = -1;
   nfield.n_town = false;
   nfield.n_capital = false;
   nfield.army = null;
};
_global.updateField = function(field)
{
   function pNormal(icon)
   {
      icon._width = 35;
      icon._height = 35;
      icon._x = 0;
      icon._y = 0;
   }
   function pSmall(icon)
   {
      icon._width = 20;
      icon._height = 20;
      icon._x = 0;
      icon._y = 0;
   }
   function pSide(icon)
   {
      icon._width = 20;
      icon._height = 20;
      icon._x = 18;
      icon._y = -4;
   }
   board = field._parent;
   field.port._visible = false;
   field.town._visible = false;
   switch(field.estate)
   {
      case "port":
         field.port._visible = true;
         break;
      case "town":
         field.town._visible = true;
         field.town.gotoAndStop(field.capital + 2);
   }
   if(field.army)
   {
      pSide(field.town);
      pSide(field.port);
   }
   else if(field.capital < 0)
   {
      pSmall(field.town);
      pNormal(field.port);
   }
   else
   {
      pNormal(field.town);
      pNormal(field.port);
   }
   x = field.fx;
   y = field.fy;
   if(field.party >= 0 && !board["pb" + field.party]["f" + x + "x" + y])
   {
      brd = board["pb" + field.party].attachMovie("hex","f" + x + "x" + y,board["pb" + field.party].getNextHighestDepth());
      px = x * (board.hw_fw / 4 * 3) + board.hw_fw / 2;
      if(x % 2 == 0)
      {
         py = y * board.hw_fh + board.hw_fh / 2;
      }
      else
      {
         py = y * board.hw_fh + board.hw_fh;
      }
      brd._x = px;
      brd._y = py;
   }
   var _loc1_ = 0;
   while(_loc1_ < board.hw_parties_count)
   {
      if(_loc1_ != field.party || field.party < 0)
      {
         if(board["pb" + _loc1_]["f" + x + "x" + y])
         {
            if(!board["pb" + _loc1_]["f" + x + "x" + y].removing)
            {
               board["pb" + _loc1_]["f" + x + "x" + y].gotoAndPlay("remove");
            }
         }
      }
      _loc1_ = _loc1_ + 1;
   }
};
_global.createBackground = function(board)
{
   board.background_1 = new flash.display.BitmapData(800,600,true,0);
   board.background_2 = new flash.display.BitmapData(800,600,true,0);
   board.attachBitmap(board.background_2,board.getNextHighestDepth());
   var _loc4_ = 0;
   var _loc3_;
   var _loc1_;
   var _loc2_;
   while(_loc4_ < 6)
   {
      _loc3_ = 0;
      while(_loc3_ < 4)
      {
         _loc1_ = flash.display.BitmapData.loadBitmap("ld_" + (rand(6) + 1) + ".png");
         _loc2_ = flash.display.BitmapData.loadBitmap("l_" + (rand(6) + 1) + ".png");
         f1 = rand(2);
         f2 = rand(2);
         r = rand(4) * 90;
         _loc1_ = flipBitmap(_loc1_,f1,f2);
         _loc1_ = rotateBitmap(_loc1_,r);
         _loc2_ = flipBitmap(_loc2_,f1,f2);
         _loc2_ = rotateBitmap(_loc2_,r);
         pasteBitmap(_loc4_ * 125 - 15,_loc3_ * 125 - 15,_loc1_,board.background_1);
         pasteBitmap(_loc4_ * 125 - 15,_loc3_ * 125 - 15,_loc2_,board.background_2);
         _loc1_.dispose();
         _loc2_.dispose();
         _loc3_ = _loc3_ + 1;
      }
      _loc4_ = _loc4_ + 1;
   }
};
_global.createCapitals = function(board)
{
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ < board.hw_parties_count)
   {
      cap_set = false;
      attempt = 0;
      while(!cap_set)
      {
         tc = rand(board.hw_towns.length);
         ok = true;
         if(board.hw_towns[tc].capital >= 0)
         {
            ok = false;
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               if(getDistance(board.hw_towns[tc],board.hw_parties_capitals[_loc2_]) < 100 - attempt)
               {
                  ok = false;
               }
               _loc2_ = _loc2_ + 1;
            }
         }
         if(ok)
         {
            board.hw_towns[tc].capital = _loc3_;
            board.hw_parties_capitals[_loc3_] = board.hw_towns[tc];
            annexLand(_loc3_,board.hw_towns[tc],true);
            cap_set = true;
         }
         attempt++;
      }
      _loc3_ = _loc3_ + 1;
   }
};
_global.generateMap = function(board)
{
   function randTown()
   {
      cnr = rand(towns.length);
      cname = towns[cnr];
      towns[cnr] = towns[0];
      towns[0] = cname;
      return towns.shift();
   }
   function addTown(x, y, board)
   {
      var _loc1_ = flash.display.BitmapData.loadBitmap("cd_" + (rand(6) + 1) + ".png");
      var _loc2_ = flash.display.BitmapData.loadBitmap("c_" + (rand(6) + 1) + ".png");
      f1 = rand(2);
      f2 = rand(2);
      r = rand(360);
      _loc1_ = flipBitmap(_loc1_,f1,f2);
      _loc1_ = rotateBitmap(_loc1_,r);
      _loc2_ = flipBitmap(_loc2_,f1,f2);
      _loc2_ = rotateBitmap(_loc2_,r);
      pasteBitmap(getField(x,y,board)._x - _loc1_.width / 2,getField(x,y,board)._y - _loc1_.height / 2,_loc1_,board.background_1);
      pasteBitmap(getField(x,y,board)._x - _loc2_.width / 2,getField(x,y,board)._y - _loc2_.height / 2,_loc2_,board.background_2);
      _loc1_.dispose();
      _loc2_.dispose();
   }
   createBackground(board);
   var _loc3_ = 0;
   var _loc11_;
   var _loc12_;
   while(_loc3_ < board.hw_parties_count)
   {
      if(!board["pb" + _loc3_])
      {
         _loc11_ = board.createEmptyMovieClip("pb" + _loc3_,board.getNextHighestDepth());
         _loc12_ = new flash.filters.GlowFilter(board.hw_parties_colors[_loc3_],0.75,30,30,2,1,true,true);
         _loc11_.filters = [_loc12_];
      }
      _loc3_ = _loc3_ + 1;
   }
   board.attachMovie("sea","sea",board.getNextHighestDepth());
   board.sea.sea.bmp = new flash.display.BitmapData(800,600,true,0);
   board.sea.sea.attachBitmap(board.sea.sea.bmp,board.sea.sea.getNextHighestDepth());
   board.attachMovie("frame","frame",board.getNextHighestDepth());
   var _loc6_ = 0;
   var _loc4_;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         addField(_loc6_,_loc4_,board);
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   _loc6_ = 0;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         findNeighbours(getField(_loc6_,_loc4_,board));
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   _loc6_ = 0;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         if(getField(_loc6_,_loc4_,board).type == "water")
         {
            land = 0;
            _loc3_ = 0;
            while(_loc3_ < 6)
            {
               if(getField(_loc6_,_loc4_,board).neighbours[_loc3_].type == "land")
               {
                  land++;
               }
               _loc3_ = _loc3_ + 1;
            }
            if(land >= 1)
            {
               getField(_loc6_,_loc4_,board).tl = true;
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   _loc6_ = 0;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         if(getField(_loc6_,_loc4_,board).tl)
         {
            getField(_loc6_,_loc4_,board).type = "land";
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   _loc6_ = 0;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         if(getField(_loc6_,_loc4_,board).type == "water")
         {
            water = 0;
            _loc3_ = 0;
            while(_loc3_ < 6)
            {
               if(getField(_loc6_,_loc4_,board).neighbours[_loc3_].type == "water")
               {
                  water++;
               }
               _loc3_ = _loc3_ + 1;
            }
            if(!water)
            {
               getField(_loc6_,_loc4_,board).type = "land";
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   _loc6_ = 0;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         if(getField(_loc6_,_loc4_,board).type == "land")
         {
            board.hw_land++;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   _loc6_ = 0;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         if(getField(_loc6_,_loc4_,board).type == "land" && getField(_loc6_,_loc4_,board).land_id < 0)
         {
            clid = board.hw_lands.length;
            board.hw_lands.push(new Array());
            board.hw_lands[clid].push(getField(_loc6_,_loc4_,board));
            getField(_loc6_,_loc4_,board).land_id = clid;
            add_ngb2l = function(field, lid)
            {
               newf = 0;
               var _loc1_ = 0;
               while(_loc1_ < 6)
               {
                  if(field.neighbours[_loc1_] && field.neighbours[_loc1_].type == "land" && field.neighbours[_loc1_].land_id < 0)
                  {
                     board.hw_lands[lid].push(field.neighbours[_loc1_]);
                     field.neighbours[_loc1_].land_id = lid;
                     newf++;
                  }
                  _loc1_ = _loc1_ + 1;
               }
               return newf;
            };
            cc = 0;
            cnr = cc;
            while(cc >= cnr)
            {
               cc += add_ngb2l(board.hw_lands[clid][cnr],clid);
               cnr++;
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   cp = 0;
   _loc6_ = 0;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         if(_loc6_ == 1 && _loc4_ == 1 || _loc6_ == board.hw_xmax - 2 && _loc4_ == 1 || _loc6_ == board.hw_xmax - 2 && _loc4_ == board.hw_ymax - 2 || _loc6_ == 1 && _loc4_ == board.hw_ymax - 2)
         {
            getField(_loc6_,_loc4_,board).estate = "town";
            board.hw_towns.push(getField(_loc6_,_loc4_,board));
            getField(_loc6_,_loc4_,board).capital = cp;
            board.hw_parties_capitals[cp] = getField(_loc6_,_loc4_,board);
            annexLand(cp,getField(_loc6_,_loc4_,board),true);
            cp++;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   _loc3_ = 0;
   var _loc5_;
   var _loc2_;
   while(_loc3_ < board.hw_lands.length)
   {
      tcnt = Math.floor(board.hw_lands[_loc3_].length / 10) + 1;
      _loc5_ = 0;
      while(_loc5_ < tcnt)
      {
         created = false;
         attempts = 0;
         while(!created)
         {
            attempts++;
            if(attempts > 10)
            {
               created = true;
            }
            nt = rand(board.hw_lands[_loc3_].length);
            if(!board.hw_lands[_loc3_][nt].estate)
            {
               ok = true;
               _loc2_ = 0;
               while(_loc2_ < 6)
               {
                  if(board.hw_lands[_loc3_][nt].neighbours[_loc2_].type == "water" || board.hw_lands[_loc3_][nt].neighbours[_loc2_].estate)
                  {
                     ok = false;
                  }
                  _loc2_ = _loc2_ + 1;
               }
               if(ok)
               {
                  board.hw_lands[_loc3_][nt].estate = "town";
                  board.hw_towns.push(board.hw_lands[_loc3_][nt]);
                  created = true;
               }
            }
         }
         _loc5_ = _loc5_ + 1;
      }
      _loc3_ = _loc3_ + 1;
   }
   shuffle(board.hw_towns);
   var _loc7_ = 0;
   _loc3_ = 0;
   while(_loc3_ < board.hw_towns.length - 1)
   {
      path = findPath(board.hw_towns[_loc3_],board.hw_towns[_loc3_ + 1],["town"],true);
      if(path == null || path.length > _loc7_)
      {
         path = findPath(board.hw_towns[_loc3_],board.hw_towns[_loc3_ + 1],["town"],false);
         pn++;
      }
      _loc5_ = 1;
      while(_loc5_ < path.length - 1)
      {
         if(path[_loc5_].type == "land" && path[_loc5_ + 1].type == "water")
         {
            path[_loc5_].estate = "port";
            _loc7_ = _loc7_ + 1;
         }
         if(path[_loc5_].type == "land" && path[_loc5_ - 1].type == "water")
         {
            path[_loc5_].estate = "port";
            _loc7_ = _loc7_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
      _loc3_ = _loc3_ + 1;
   }
   var _loc10_ = new Array(2,1,2,2,1,2);
   var _loc8_ = new Array(1,0,0,0,0,1);
   var _loc9_ = new Array(1,1,1,0,0,0);
   _loc6_ = 0;
   var _loc1_;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         if(getField(_loc6_,_loc4_,board).type == "water")
         {
            _loc1_ = flash.display.BitmapData.loadBitmap("m_" + (rand(6) + 1) + ".png");
            _loc1_ = flipBitmap(_loc1_,rand(2),rand(2));
            _loc1_ = rotateBitmap(_loc1_,rand(2) * 180);
            pasteBitmap(getField(_loc6_,_loc4_,board)._x - _loc1_.width / 2,getField(_loc6_,_loc4_,board)._y - _loc1_.height / 2,_loc1_,board.sea.sea.bmp);
            _loc1_.dispose();
            _loc3_ = 0;
            while(_loc3_ < 6)
            {
               if(getField(_loc6_,_loc4_,board).neighbours[_loc3_].estate == "port")
               {
                  _loc1_ = flash.display.BitmapData.loadBitmap("m_p" + _loc10_[_loc3_] + ".png");
                  _loc1_ = flipBitmap(_loc1_,_loc8_[_loc3_],_loc9_[_loc3_]);
                  pasteBitmap(getField(_loc6_,_loc4_,board)._x - _loc1_.width / 2,getField(_loc6_,_loc4_,board)._y - _loc1_.height / 2,_loc1_,board.sea.sea.bmp);
                  _loc1_.dispose();
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   var towns = new Array("Abu Dhabi","Abuja","Accra","Addis Ababa","Algiers","Amman","Amsterdam","Ankara","Antananarivo","Apia","Ashgabat","Asmara","Astana","Asunción","Athens","Baghdad","Baku","Bamako","Bangkok","Bangui","Banjul","Basseterre","Beijing","Beirut","Belgrade","Belmopan","Berlin","Bern","Bishkek","Bissau","Bogotá","Brasília","Bratislava","Brazzaville","Bridgetown","Brussels","Bucharest","Budapest","Buenos Aires","Bujumbura","Cairo","Canberra","Cape Town","Caracas","Castries","Chisinau","Conakry","Copenhagen","Cotonou","Dakar","Damascus","Dhaka","Dili","Djibouti","Dodoma","Doha","Dublin","Dushanbe","Delhi","Freetown","Funafuti","Gabarone","Georgetown","Guatemala City","Hague","Hanoi","Harare","Havana","Helsinki","Honiara","Hong Kong","Islamabad","Jakarta","Jerusalem","Kabul","Kampala","Kathmandu","Khartoum","Kyiv","Kigali","Kingston","Kingstown","Kinshasa","Kuala Lumpur","Kuwait City","La Paz","Liberville","Lilongwe","Lima","Lisbon","Ljubljana","Lobamba","Lomé","London","Luanda","Lusaka","Luxembourg","Madrid","Majuro","Malé","Managua","Manama","Manila","Maputo","Maseru","Mbabane","Melekeok","Mexico City","Minsk","Mogadishu","Monaco","Monrovia","Montevideo","Moroni","Moscow","Muscat","Nairobi","Nassau","Naypyidaw","N\'Djamena","New Delhi","Niamey","Nicosia","Nouakchott","Nuku\'alofa","Nuuk","Oslo","Ottawa","Ouagadougou","Palikir","Panama City","Paramaribo","Paris","Phnom Penh","Podgorica","Prague","Praia","Pretoria","Pyongyang","Quito","Rabat","Ramallah","Reykjavík","Riga","Riyadh","Rome","Roseau","San José","San Marino","San Salvador","Sanaá","Santiago","Santo Domingo","Sao Tomé","Sarajevo","Seoul","Singapore","Skopje","Sofia","South Tarawa","St. George\'s","St. John\'s","Stockholm","Sucre","Suva","Taipei","Tallinn","Tashkent","Tbilisi","Tegucigalpa","Teheran","Thimphu","Tirana","Tokyo","Tripoli","Tunis","Ulaanbaatar","Vaduz","Valletta","Victoria","Vienna","Vientiane","Vilnius","Warsaw","Washington","Wellington","Windhoek","Yamoussoukro","Yaoundé","Yerevan","Zagreb","Zielona Góra","Poznań","Wrocław","Gdańsk","Szczecin","Łódź","Białystok","Toruń","St. Petersburg","Turku","Örebro","Chengdu","Wuppertal","Frankfurt","Düsseldorf","Essen","Duisburg","Magdeburg","Bonn","Brno","Tours","Bordeaux","Nice","Lyon","Stara Zagora","Milan","Bologna","Sydney","Venice","New York","Barcelona","Zaragoza","Valencia","Seville","Graz","Munich","Birmingham","Naples","Cologne","Turin","Marseille","Leeds","Kraków","Palermo","Genoa","Stuttgart","Dortmund","Rotterdam","Glasgow","Málaga","Bremen","Sheffield","Antwerp","Plovdiv","Thessaloniki","Kaunas","Lublin","Varna","Ostrava","Iaşi","Katowice","Cluj-Napoca","Timişoara","Constanţa","Pskov","Vitebsk","Arkhangelsk","Novosibirsk","Samara","Omsk","Chelyabinsk","Ufa","Volgograd","Perm","Kharkiv","Odessa","Donetsk","Dnipropetrovsk","Los Angeles","Chicago","Houston","Phoenix","Philadelphia","Dallas","Detroit","Indianapolis","San Francisco","Atlanta","Austin","Vermont","Toronto","Montreal","Vancouver","Gdynia","Edmonton");
   _loc6_ = 0;
   while(_loc6_ < board.hw_xmax)
   {
      _loc4_ = 0;
      while(_loc4_ < board.hw_ymax)
      {
         updateField(getField(_loc6_,_loc4_,board));
         switch(getField(_loc6_,_loc4_,board).estate)
         {
            case "town":
               addTown(_loc6_,_loc4_,board);
               getField(_loc6_,_loc4_,board).town_name = randTown();
               break;
            case "port":
               addTown(_loc6_,_loc4_,board);
               getField(_loc6_,_loc4_,board).town_name = randTown();
               break;
            default:
               getField(_loc6_,_loc4_,board).town_sign._visible = false;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   board.sea.cacheAsBitmap = true;
};
_global.getFieldParty = function(field)
{
   if(field.army)
   {
      return field.army.party;
   }
   return field.party;
};
_global.getPossibleMoves = function(field, no_self, check_power)
{
   function joinCnd(field1, field2)
   {
      if(!field1)
      {
         return false;
      }
      if(field1 == field2)
      {
         return false;
      }
      if(!field1.army)
      {
         return true;
      }
      if(check_power && field1.army && field2.army && field1.army.party != field2.army.party)
      {
         ap = field1.army.count + field1.army.morale;
         bp = field2.army.count + field2.army.morale;
         if(bp < 0.75 * ap)
         {
            return false;
         }
      }
      return field1.army.party != field2.army.party || field1.type != "water" && field1.army.count < 99;
   }
   var _loc4_;
   if(!no_self)
   {
      _loc4_ = new Array(field);
   }
   else
   {
      _loc4_ = new Array();
   }
   var _loc2_;
   var _loc3_;
   if(field.estate == "port")
   {
      _loc2_ = 0;
      while(_loc2_ < 6)
      {
         if(joinCnd(field.neighbours[_loc2_],field))
         {
            _loc4_.push(field.neighbours[_loc2_]);
            if(field.neighbours[_loc2_].type == "water" && !field.neighbours[_loc2_].army)
            {
               _loc3_ = 0;
               while(_loc3_ < 6)
               {
                  if(field.neighbours[_loc2_].neighbours[_loc3_].type == "water" && joinCnd(field.neighbours[_loc2_].neighbours[_loc3_],field))
                  {
                     _loc4_.push(field.neighbours[_loc2_].neighbours[_loc3_]);
                  }
                  _loc3_ = _loc3_ + 1;
               }
            }
            else if(field.neighbours[_loc2_].type == "land" && !field.neighbours[_loc2_].estate && !field.neighbours[_loc2_].army)
            {
               _loc3_ = 0;
               while(_loc3_ < 6)
               {
                  if(field.neighbours[_loc2_].neighbours[_loc3_].type == "land" && joinCnd(field.neighbours[_loc2_].neighbours[_loc3_],field))
                  {
                     _loc4_.push(field.neighbours[_loc2_].neighbours[_loc3_]);
                  }
                  _loc3_ = _loc3_ + 1;
               }
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   else if(field.type == "water")
   {
      _loc2_ = 0;
      while(_loc2_ < 6)
      {
         if(joinCnd(field.neighbours[_loc2_],field))
         {
            _loc4_.push(field.neighbours[_loc2_]);
            if(field.neighbours[_loc2_].type == "water" && !field.neighbours[_loc2_].army)
            {
               _loc3_ = 0;
               while(_loc3_ < 6)
               {
                  if(joinCnd(field.neighbours[_loc2_].neighbours[_loc3_],field))
                  {
                     _loc4_.push(field.neighbours[_loc2_].neighbours[_loc3_]);
                  }
                  _loc3_ = _loc3_ + 1;
               }
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   else if(field.type == "land")
   {
      _loc2_ = 0;
      while(_loc2_ < 6)
      {
         if(field.neighbours[_loc2_].type == "land" && joinCnd(field.neighbours[_loc2_],field))
         {
            _loc4_.push(field.neighbours[_loc2_]);
            if(!field.neighbours[_loc2_].estate && !field.neighbours[_loc2_].army)
            {
               _loc3_ = 0;
               while(_loc3_ < 6)
               {
                  if(field.neighbours[_loc2_].neighbours[_loc3_].type == "land" && joinCnd(field.neighbours[_loc2_].neighbours[_loc3_],field))
                  {
                     _loc4_.push(field.neighbours[_loc2_].neighbours[_loc3_]);
                  }
                  _loc3_ = _loc3_ + 1;
               }
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   return _loc4_;
};
_global.listArmies = function(board)
{
   var _loc4_ = 0;
   while(_loc4_ < board.hw_parties_count)
   {
      board.hw_parties_armies[_loc4_] = new Array();
      board.hw_parties_total_count[_loc4_] = 0;
      board.hw_parties_total_power[_loc4_] = 0;
      _loc4_ = _loc4_ + 1;
   }
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ < board.hw_xmax)
   {
      _loc2_ = 0;
      while(_loc2_ < board.hw_ymax)
      {
         if(getField(_loc3_,_loc2_,board).army && getField(_loc3_,_loc2_,board).army.remove_time < 0)
         {
            board.hw_parties_armies[getField(_loc3_,_loc2_,board).army.party].push(getField(_loc3_,_loc2_,board).army);
            board.hw_parties_total_count[getField(_loc3_,_loc2_,board).army.party] = board.hw_parties_total_count[getField(_loc3_,_loc2_,board).army.party] + getField(_loc3_,_loc2_,board).army.count;
            board.hw_parties_total_power[getField(_loc3_,_loc2_,board).army.party] = board.hw_parties_total_power[getField(_loc3_,_loc2_,board).army.party] + (getField(_loc3_,_loc2_,board).army.count + getField(_loc3_,_loc2_,board).army.morale);
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = _loc3_ + 1;
   }
};
_global.updateArmy = function(count, morale, party, board, army, field)
{
   if(!army)
   {
      army = field.army;
   }
   if(!field)
   {
      field = army.field;
   }
   if(!board)
   {
      board = field._parent;
   }
   if(!army)
   {
      if(count <= 0)
      {
         return undefined;
      }
      board.hw_lAID = board.hw_lAID + 1;
      alevel = board.getNextHighestDepth();
      aname = "army" + board.hw_lAID;
      board.attachMovie("army",aname,alevel);
      board.hw_aTL = alevel;
      board[aname]._x = field._x;
      board[aname]._y = field._y;
      board[aname].field = field;
      board[aname].party = party;
      board[aname].remove_time = -1;
      field.army = board[aname];
      army = field.army;
   }
   else if(count <= 0)
   {
      deleteArmy(army);
      return undefined;
   }
   army.count = count >= 100 ? 99 : count;
   if(morale < 0)
   {
      morale = 0;
   }
   army.morale = morale >= army.count ? army.count : morale;
   army.party = party;
};
_global.joinUnits = function(count, morale, party, board, army, field)
{
   if(!army)
   {
      army = field.army;
   }
   if(!field)
   {
      field = army.field;
   }
   if(!army)
   {
      updateArmy(count,morale,party,board,army,field);
   }
   else
   {
      updateArmy(army.count + count,Math.floor((army.count * army.morale + count * morale) / (army.count + count)),party,board,army,field);
   }
};
_global.addMorale = function(morale, army)
{
   morale += army.morale;
   if(morale < 0)
   {
      morale = 0;
   }
   army.morale = morale >= army.count ? army.count : morale;
};
_global.addMoraleForAll = function(morale, party, board)
{
   if(morale == 0)
   {
      return undefined;
   }
   var _loc1_ = 0;
   while(_loc1_ < board.hw_parties_armies[party].length)
   {
      addMorale(morale,board.hw_parties_armies[party][_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
};
_global.addMoraleForAA = function(morale, army)
{
   addMorale(morale[1],army);
   if(morale[0] != 0)
   {
      addMoraleForAll(morale[0],army.party,army._parent);
   }
};
_global.unitsSpawn = function(party, board)
{
   ucount = board.hw_parties_lands[party].length + board.hw_parties_ports[party].length * 5;
   ucount = Math.floor(ucount / board.hw_parties_towns[party].length);
   var _loc3_ = 0;
   var _loc4_;
   while(_loc3_ < board.hw_parties_count)
   {
      if(board.hw_parties_capitals[_loc3_].party == party)
      {
         _loc4_ = board.hw_parties_morale[party];
         if(board.hw_parties_capitals[_loc3_].army)
         {
            _loc4_ = board.hw_parties_capitals[_loc3_].army.morale;
         }
         joinUnits(5,_loc4_,party,board,null,board.hw_parties_capitals[_loc3_]);
      }
      _loc3_ = _loc3_ + 1;
   }
   _loc3_ = 0;
   while(_loc3_ < board.hw_parties_towns[party].length)
   {
      _loc4_ = board.hw_parties_morale[party];
      if(board.hw_parties_towns[party][_loc3_].army)
      {
         _loc4_ = board.hw_parties_towns[party][_loc3_].army.morale;
      }
      joinUnits(5 + ucount,_loc4_,party,board,null,board.hw_parties_towns[party][_loc3_]);
      _loc3_ = _loc3_ + 1;
   }
};
_global.annexLand = function(party, field, startup)
{
   function moraleEarned(party, field)
   {
      if(field.capital >= 0)
      {
         if(board.human == party && board.hw_parties_provinces_cp[party] && board.hw_parties_provinces_cp[party].length >= 2)
         {
            updateBoard(board);
            board.win = true;
            board._parent.gotoAndPlay("game_over");
            board.stop();
         }
         if(field.capital == field.party)
         {
            if(board.human == party)
            {
               board.subject = field;
               board.news = "province_conquered";
            }
            return new Array(50,30);
         }
         if(board.human == party)
         {
            board.subject = field;
            board.news = "town_captured";
         }
         return new Array(30,20);
      }
      if(field.estate == "town")
      {
         if(board.human == party && (!board.subject || board.subject.capital < 0))
         {
            board.subject = field;
            if(field.party >= 0)
            {
               board.news = "town_captured";
            }
            else
            {
               board.news = "town_annexed";
            }
         }
         return new Array(10,10);
      }
      if(field.estate == "port")
      {
         if(board.human == party && (!board.subject || board.subject.estate != "town"))
         {
            board.subject = field;
            if(field.party >= 0)
            {
               board.news = "town_captured";
            }
            else
            {
               board.news = "town_annexed";
            }
         }
         return new Array(5,5);
      }
      if(field.type == "land")
      {
         return new Array(1,0);
      }
      return new Array(0,0);
   }
   function moraleLost(party, field)
   {
      if(field.capital == party)
      {
         if(board.human == party)
         {
            updateBoard(board);
            board.win = false;
            board._parent.gotoAndPlay("game_over");
            board.stop();
         }
      }
      else
      {
         if(field.capital >= 0)
         {
            if(board.human == party)
            {
               board.subject = field;
               board.news = "town_lost";
            }
            return -30;
         }
         if(field.estate == "town")
         {
            if(board.human == party && (!board.subject || board.subject.capital < 0))
            {
               board.subject = field;
               board.news = "town_lost";
            }
            return -10;
         }
         if(field.estate == "port")
         {
            if(board.human == party && (!board.subject || board.subject.estate != "town"))
            {
               board.subject = field;
               board.news = "town_lost";
            }
            return -5;
         }
      }
      return 0;
   }
   if(!field.army && !startup)
   {
      return undefined;
   }
   board = field._parent;
   var _loc2_;
   if(field.type == "land")
   {
      if(field.party >= 0 && field.party != party)
      {
         addMoraleForAll(moraleLost(field.party,field),field.party,board);
         if(field.capital >= 0 && field.capital == field.party && board.hw_parties_provinces_cp[field.party].length)
         {
            _loc2_ = 0;
            while(_loc2_ < board.hw_parties_provinces_cp[field.party].length)
            {
               if(board.hw_parties_provinces_cp[field.party][_loc2_].army)
               {
                  setExplosion(board.hw_parties_provinces_cp[field.party][_loc2_].army,board.hw_parties_provinces_cp[field.party][_loc2_].army,null);
                  board.hw_parties_provinces_cp[field.party][_loc2_].army = null;
               }
               updateArmy(99,99,board.hw_parties_provinces_cp[field.party][_loc2_].capital,board,null,board.hw_parties_provinces_cp[field.party][_loc2_]);
               annexLand(board.hw_parties_provinces_cp[field.party][_loc2_].capital,board.hw_parties_provinces_cp[field.party][_loc2_],true);
               _loc2_ = _loc2_ + 1;
            }
         }
      }
      if(!startup && field.party != party)
      {
         addMoraleForAA(moraleEarned(party,field),field.army);
      }
      field.party = party;
      _loc2_ = 0;
      while(_loc2_ < 6)
      {
         if(field.neighbours[_loc2_].type == "land" && !field.neighbours[_loc2_].estate && !field.neighbours[_loc2_].army && !(board.hw_peace >= 0 && (field.neighbours[_loc2_].party == board.hw_peace && party == board.human) || party == board.hw_peace && field.neighbours[_loc2_].party == board.human))
         {
            if(!startup && field.neighbours[_loc2_].party != party)
            {
               addMoraleForAA(moraleEarned(party,field.neighbours[_loc2_]),field.army);
            }
            field.neighbours[_loc2_].party = party;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
};
_global.setExplosion = function(attacking, exploding, army_waiting)
{
   if(!exploding)
   {
      exploding = attacking;
   }
   attacking.exploding = exploding;
   exploding.remove_time = 36;
   if(army_waiting)
   {
      attacking.waiting = army_waiting;
      army_waiting.is_waiting = true;
   }
};
_global.expl_sound_cnt = 0;
_global.fireExplosion = function(attacking)
{
   attacking.swapDepths(attacking._parent.hw_aTL);
   attacking.exploded = true;
   attacking.attachMovie("explosion","expl",attacking.getNextHighestDepth());
   if(_global.expl_sound_cnt < 2)
   {
      playSound("s_explosion_n",15,"explosions");
      _global.expl_sound_cnt = _global.expl_sound_cnt + 1;
   }
};
_global.setArmyRemoval = function(army, army_waiting)
{
   army.remove = true;
   army.remove_time = 24;
   if(army_waiting)
   {
      army.waiting = army_waiting;
      army_waiting.is_waiting = true;
   }
};
_global.attack = function(army1, field)
{
   army2 = field.army;
   if(!army2)
   {
      return true;
   }
   army1_pw = army1.count + army1.morale;
   army2_pw = army2.count + army2.morale;
   if(army1_pw > army2_pw)
   {
      addMoraleForAll(- Math.floor(army2.count / 10),army2.party,army2._parent);
      army1.count -= Math.floor(army2_pw / army1_pw * army1.count);
      army1.count = army1.count <= 0 ? 1 : army1.count;
      army1.morale = army1.morale > army1.count ? army1.count : army1.morale;
      setExplosion(army1,army2,army1);
      return true;
   }
   addMoraleForAll(- Math.floor(army1.count / 10),army1.party,army1._parent);
   army2.count -= Math.floor(army1_pw / army2_pw * army1.count);
   army2.count = army2.count <= 0 ? 1 : army2.count;
   army2.morale = army2.morale > army2.count ? army2.count : army2.morale;
   setExplosion(army1,army1,army2);
   return false;
};
_global.moveArmy = function(army, field)
{
   afield = army.field;
   board = field._parent;
   if(board.hw_peace >= 0 && (field.party == board.hw_peace && army.party == board.human) || army.party == board.hw_peace && field.party == board.human)
   {
      addMoraleForAll(30,field.party,board);
      board.hw_pact_just_broken = board.hw_peace;
      board.hw_peace = -1;
   }
   army.field.army = null;
   army.field = field;
   army.moved = true;
   if(field.army && field.party != army.party)
   {
      playSound(!rand(3) ? "s_war" : "s_gun",100,"war");
      putBelow(army,field.army);
      if(!attack(army,field))
      {
         updateBoard(board);
         return false;
      }
   }
   else if(field.army && field.party == army.party)
   {
      putBelow(army,field.army);
      if(field.army.count + army.count <= 99)
      {
         joinUnits(army.count,army.morale,army.party,field._parent,field.army);
      }
      else
      {
         chng = field.army.count + army.count - 99;
         joinUnits(99 - field.army.count,army.morale,army.party,field._parent,field.army);
         joinUnits(chng,army.morale,army.party,field._parent,null,afield);
      }
      setArmyRemoval(army,field.army);
      field.army.moved = true;
      annexLand(army.party,field);
      updateBoard(board);
      return false;
   }
   field.army = army;
   annexLand(army.party,field);
   updateBoard(board);
   return true;
};
_global.deleteArmy = function(army)
{
   if(army.field.army == army)
   {
      army.field.army = null;
   }
   removeMovieClip(army);
};
_global.getMovableArmies = function(party, board)
{
   var _loc4_ = new Array();
   var _loc1_ = 0;
   while(_loc1_ < board.hw_parties_armies[party].length)
   {
      if(!board.hw_parties_armies[party][_loc1_].moved)
      {
         _loc4_.push(board.hw_parties_armies[party][_loc1_]);
      }
      _loc1_ = _loc1_ + 1;
   }
   return _loc4_;
};
_global.checkPartyState = function(party, board)
{
   if(board.hw_init)
   {
      board.hw_parties_status[party] = -1;
      return undefined;
   }
   var _loc4_ = new Array();
   board.hw_parties_provinces_cp[party] = null;
   var _loc1_ = 0;
   while(_loc1_ < board.hw_parties_count)
   {
      if(board.hw_parties_capitals[_loc1_].party == party && _loc1_ != party && !board.hw_parties_armies[_loc1_].length)
      {
         _loc4_.push(board.hw_parties_capitals[_loc1_]);
      }
      _loc1_ = _loc1_ + 1;
   }
   if(board.hw_parties_capitals[party].party != party)
   {
      board.hw_parties_status[party] = 0;
   }
   else if(_loc4_.length)
   {
      board.hw_parties_status[party] = 1 + _loc4_.length;
      board.hw_parties_provinces_cp[party] = _loc4_;
   }
   else
   {
      board.hw_parties_status[party] = 1;
   }
};
_global.updateBoard = function(board)
{
   listArmies(board);
   var _loc5_ = 0;
   while(_loc5_ < board.hw_parties_count)
   {
      checkPartyState(_loc5_,board);
      _loc5_ = _loc5_ + 1;
   }
   board.hw_parties_towns = new Array(new Array(),new Array(),new Array(),new Array());
   board.hw_parties_ports = new Array(new Array(),new Array(),new Array(),new Array());
   board.hw_parties_lands = new Array(new Array(),new Array(),new Array(),new Array());
   var _loc8_ = 0;
   var _loc6_;
   var _loc2_;
   var _loc4_;
   while(_loc8_ < board.hw_xmax)
   {
      _loc6_ = 0;
      while(_loc6_ < board.hw_ymax)
      {
         _loc2_ = getField(_loc8_,_loc6_,board);
         _loc4_ = _loc2_.party;
         updateField(_loc2_);
         if(board.hw_parties_status[getFieldParty(_loc2_)] == 0)
         {
            _loc2_.party = board.hw_parties_capitals[_loc2_.party].party;
            if(_loc2_.army)
            {
               setExplosion(_loc2_.army,_loc2_.army,null);
            }
         }
         if(_loc4_ >= 0)
         {
            if(_loc2_.estate == "town")
            {
               board.hw_parties_towns[_loc4_].push(_loc2_);
            }
            else if(_loc2_.estate == "port")
            {
               board.hw_parties_ports[_loc4_].push(_loc2_);
            }
            else
            {
               board.hw_parties_lands[_loc4_].push(_loc2_);
            }
         }
         _loc6_ = _loc6_ + 1;
      }
      _loc8_ = _loc8_ + 1;
   }
   _loc5_ = 0;
   var _loc7_;
   var _loc3_;
   while(_loc5_ < board.hw_parties_count)
   {
      _loc7_ = 0;
      if(board.hw_parties_armies[_loc5_].length)
      {
         _loc3_ = 0;
         while(_loc3_ < board.hw_parties_armies[_loc5_].length)
         {
            if(board.hw_parties_armies[_loc5_][_loc3_].morale < Math.floor(board.hw_parties_total_count[_loc5_] / 50))
            {
               board.hw_parties_armies[_loc5_][_loc3_].morale = Math.floor(board.hw_parties_total_count[_loc5_] / 50);
               if(board.hw_parties_armies[_loc5_][_loc3_].morale > board.hw_parties_armies[_loc5_][_loc3_].count)
               {
                  board.hw_parties_armies[_loc5_][_loc3_].morale = board.hw_parties_armies[_loc5_][_loc3_].count;
               }
            }
            _loc7_ += board.hw_parties_armies[_loc5_][_loc3_].morale;
            _loc3_ = _loc3_ + 1;
         }
         _loc7_ /= board.hw_parties_armies[_loc5_].length;
      }
      else
      {
         _loc7_ = 10;
      }
      board.hw_parties_morale[_loc5_] = Math.floor(_loc7_);
      _loc5_ = _loc5_ + 1;
   }
   var _loc10_ = board.hw_parties_morale[board.human] + board.hw_parties_total_count[board.human];
   var _loc9_ = 1;
   _loc5_ = 0;
   while(_loc5_ < board.hw_parties_count)
   {
      if(_loc5_ != board.human && board.hw_parties_status[_loc5_])
      {
         if(_loc10_ < 0.3 * (board.hw_parties_morale[_loc5_] + board.hw_parties_total_count[_loc5_]))
         {
            _loc9_ = 3;
         }
         else if(_loc9_ < 3 && _loc10_ < 0.6 * (board.hw_parties_morale[_loc5_] + board.hw_parties_total_count[_loc5_]))
         {
            _loc9_ = 2;
         }
         else if(board.hw_parties_provinces_cp[board.human] && board.hw_parties_provinces_cp[board.human].length >= 2 && _loc10_ > 2 * (board.hw_parties_morale[_loc5_] + board.hw_parties_total_count[_loc5_]))
         {
            _loc9_ = 0;
         }
      }
      _loc5_ = _loc5_ + 1;
   }
   board.human_condition = _loc9_;
};
_global.cleanupTurn = function(board)
{
   var _loc2_ = 0;
   while(_loc2_ < board.hw_parties_armies[board.turn_party].length)
   {
      if(board.hw_parties_armies[board.turn_party][_loc2_].moved)
      {
         board.hw_parties_armies[board.turn_party][_loc2_].moved = false;
      }
      else
      {
         board.hw_parties_armies[board.turn_party][_loc2_].morale -= 1;
      }
      _loc2_ = _loc2_ + 1;
   }
};
_global.hereIsTheNews = function(board)
{
   if(board.news == "")
   {
      if(board.lh_area > board.hw_parties_lands[board.human].length)
      {
         board.news = "retreat";
      }
      else if(board.lh_area < board.hw_parties_lands[board.human].length)
      {
         board.news = "advance";
      }
      else if(board.human_condition == 0)
      {
         board.news = "victory_close";
      }
      else if(board.human_condition == 3)
      {
         board.news = "not_end";
      }
      else
      {
         board.news = "marika";
      }
   }
   if(board.hw_pact_just_broken >= 0)
   {
      board.news = "pact_broken";
      board.subject = board.hw_pact_just_broken;
      board.hw_pact_just_broken = -1;
   }
   switch(board.news)
   {
      case "pact_broken":
         board.frame.contents.title = "" + board.hw_parties_names[board.subject] + " broken!";
         break;
      case "province_conquered":
         board.frame.contents.title = "" + board.hw_parties_names[board.subject.capital] + " on knees!";
         board.frame.contents.alt_title = "Long live " + board.hw_parties_names[board.human] + "!";
         break;
      case "town_annexed":
         board.frame.contents.title = "" + board.subject.town_name + " annexed!";
         break;
      case "town_captured":
         board.frame.contents.title = "" + board.subject.town_name + " captured!";
         break;
      case "town_lost":
         board.frame.contents.title = "" + board.subject.town_name + " lost.";
         break;
      case "advance":
         board.frame.contents.title = "" + board.hw_parties_names[board.human] + " forces advance!";
         break;
      case "retreat":
   }
   board.frame.contents.gotoAndStop(board.news);
};
_global.signPact = function(party_a, board)
{
   if(board.human_condition > 1)
   {
      return false;
   }
   board.hw_peace = party_a;
   return true;
};
_global.calcNeighboursInfo = function(party, field)
{
   var _loc6_ = 0;
   var _loc7_ = 0;
   var _loc5_ = 0;
   var _loc4_ = false;
   var _loc2_ = getFurtherNeighbours(field);
   field.push.field;
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      if(_loc2_[_loc1_].army && _loc2_[_loc1_].army.party == party)
      {
         _loc6_ += _loc2_[_loc1_].army.count + _loc2_[_loc1_].army.morale;
         _loc7_ = _loc7_ + 1;
      }
      if(_loc2_[_loc1_].type == field.type && (_loc2_[_loc1_].party == party || _loc2_[_loc1_].party < 0))
      {
         _loc5_ = _loc5_ + 1;
      }
      if(_loc2_[_loc1_].wait_for_support)
      {
         _loc4_ = true;
      }
      _loc1_ = _loc1_ + 1;
   }
   return {power:_loc6_,count:_loc7_,non_enemy_land:_loc5_,wait_for_support:_loc4_};
};
_global.calcEnemyNeighboursPower = function(party, field)
{
   var _loc2_ = getFurtherNeighbours(field);
   var _loc3_ = 0;
   field.push.field;
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      if(_loc2_[_loc1_].army && _loc2_[_loc1_].army.party != party)
      {
         _loc3_ += _loc2_[_loc1_].army.count + _loc2_[_loc1_].army.morale;
      }
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
};
_global.calcAIHelpers = function(i, y, board)
{
   var _loc5_ = 0;
   var _loc2_;
   var _loc3_;
   var _loc1_;
   while(_loc5_ < board.hw_xmax)
   {
      _loc2_ = getField(_loc5_,y,board);
      _loc2_.profitability[i] = - findPath(_loc2_,board.hw_parties_capitals[i],null,true).length;
      _loc3_ = getFurtherNeighbours(_loc2_);
      _loc3_.push(_loc2_);
      _loc1_ = 0;
      while(_loc1_ < _loc3_.length)
      {
         if(_loc3_[_loc1_].capital == i)
         {
            _loc2_.n_capital[i] = true;
         }
         if(_loc3_[_loc1_].estate == "town")
         {
            _loc2_.n_town = true;
         }
         _loc1_ = _loc1_ + 1;
      }
      _loc5_ = _loc5_ + 1;
   }
};
_global.raging = function(party, field, board)
{
   return field.party == board.human && board.hw_parties_total_power[party] > 1.2 * board.hw_parties_total_power[board.human];
};
_global.calcArmiesProfitability = function(party, board)
{
   function finalProfitability(field, army)
   {
      var _loc5_ = -10000000;
      var _loc7_ = false;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < board.hw_parties_count)
      {
         if(_loc2_ != party)
         {
            _loc3_ = 0;
            if(board.hw_parties_capitals[_loc2_].party == board.hw_parties_capitals[_loc2_].capital)
            {
               _loc3_ = field.profitability[_loc2_];
               if(board.hw_parties_control[_loc2_] == "human")
               {
                  _loc3_ += _root.difficulty * 2;
               }
            }
            if(board.hw_peace == party && _loc2_ == board.human && !board.duel)
            {
               _loc3_ -= 500;
            }
            if(_loc5_ < _loc3_)
            {
               _loc5_ = _loc3_;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      if(board.hw_peace == party && board.human == field.party && !board.duel)
      {
         _loc5_ -= 500;
      }
      if(field.type == "land" && field.party != party)
      {
         if(field.capital >= 0 && field.capital == field.party && army.count + army.morale > field.army.count + field.army.morale)
         {
            _loc5_ += 1000000;
            _loc7_ = true;
         }
         else if(field.capital >= 0)
         {
            _loc5_ += 20;
         }
         else if(field.estate == "town")
         {
            _loc5_ += 5;
         }
         else if(field.estate == "port")
         {
            _loc5_ += 3;
         }
         else if(field.n_town)
         {
            _loc5_ += 3;
         }
      }
      if(field.army && field.army.party != party)
      {
         if(field.n_capital[party])
         {
            _loc5_ += 1000;
         }
         if(field.army.party != board.human && board.hw_parties_total_power[field.party] > 1.5 * board.hw_parties_total_power[party] && field.army.count + field.army.morale > army.count + army.morale && (field.party < 2 && party < 2 || field.party > 1 && party > 1))
         {
            _loc5_ += 200;
         }
         if(_root.difficulty > 5 && field.army.party != board.human)
         {
            _loc5_ -= 250;
         }
      }
      if(field.army && field.army.party == party)
      {
         if(field.army.count > army.count && field.army.count < 70)
         {
            _loc5_ += 2;
         }
      }
      if(army.field.capital == party && !field.army && board.turns < 5)
      {
         _loc5_ += 50;
      }
      var _loc8_ = calcNeighboursInfo(party,field);
      var _loc9_ = calcEnemyNeighboursPower(party,field);
      if((_loc8_.power < _loc9_ && _loc8_.power < 300 || army.count + army.morale < field.army.count + field.army.morale && army.count < 90) && !field.n_capital[party] && !_loc7_)
      {
         if(board.hw_parties_wait_for_support_field[party] == field)
         {
            if(board.hw_parties_wait_for_support_count[party] < 5)
            {
               field.wait_for_support = true;
            }
            else
            {
               _loc5_ -= 5;
            }
         }
         else
         {
            field.wait_for_support = true;
         }
      }
      return _loc5_;
   }
   function orderMoves(a, b)
   {
      var _loc2_ = a.tmp_prof;
      var _loc1_ = b.tmp_prof;
      if(_loc2_ > _loc1_)
      {
         return -1;
      }
      if(_loc2_ < _loc1_)
      {
         return 1;
      }
      return 0;
   }
   function findBestMoveVal(army)
   {
      var _loc2_ = getPossibleMoves(army.field,true,false);
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         _loc2_[_loc1_].wait_for_support = false;
         _loc2_[_loc1_].tmp_prof = finalProfitability(_loc2_[_loc1_],army);
         _loc1_ = _loc1_ + 1;
      }
      _loc2_.sort(orderMoves);
      return _loc2_[0];
   }
   var _loc3_ = getMovableArmies(party,board);
   var _loc2_ = 0;
   while(_loc2_ < _loc3_.length)
   {
      _loc3_[_loc2_].move = findBestMoveVal(_loc3_[_loc2_]);
      _loc3_[_loc2_].profitability = _loc3_[_loc2_].move.tmp_prof;
      if(_loc3_[_loc2_].field.capital == _loc3_[_loc2_].party && board.turns > 5)
      {
         _loc3_[_loc2_].profitability -= 1000;
      }
      _loc2_ = _loc2_ + 1;
   }
   return _loc3_;
};
_global.supportArmy = function(party, army, field)
{
   function orderMoves(a, b)
   {
      var _loc2_ = a.tmp_prof;
      var _loc1_ = b.tmp_prof;
      if(_loc2_ > _loc1_)
      {
         return -1;
      }
      if(_loc2_ < _loc1_)
      {
         return 1;
      }
      return 0;
   }
   function findBestMoveVal(army)
   {
      var _loc2_ = getPossibleMoves(army.field,true,false);
      var _loc3_ = new Array();
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         if(_loc2_[_loc1_] != field && (!_loc2_[_loc1_].army || _loc2_[_loc1_].army.party < 0 || _loc2_[_loc1_].army.party == party))
         {
            _loc2_[_loc1_].tmp_prof = - getDistance(_loc2_[_loc1_],field);
            _loc3_.push(_loc2_[_loc1_]);
         }
         _loc1_ = _loc1_ + 1;
      }
      _loc3_.sort(orderMoves);
      return _loc3_[0];
   }
   board = field._parent;
   var _loc2_ = getMovableArmies(party,board);
   var _loc5_ = new Array();
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      if(_loc2_[_loc1_] != army && _loc2_[_loc1_].field.capital != party)
      {
         _loc2_[_loc1_].move = findBestMoveVal(_loc2_[_loc1_]);
         _loc2_[_loc1_].profitability = _loc2_[_loc1_].move.tmp_prof;
         if(_loc2_[_loc1_].move != field && (!_loc2_[_loc1_].move.army || _loc2_[_loc1_].move.army.party < 0 || _loc2_[_loc1_].move.army.party == party))
         {
            _loc5_.push(_loc2_[_loc1_]);
         }
      }
      _loc1_ = _loc1_ + 1;
   }
   return _loc5_;
};
_global.makeMove = function(party, board, init)
{
   function orderArmies(a, b)
   {
      var _loc2_ = a.profitability;
      var _loc1_ = b.profitability;
      if(_loc2_ > _loc1_)
      {
         return -1;
      }
      if(_loc2_ < _loc1_)
      {
         return 1;
      }
      var _loc4_ = a.count + a.morale;
      var _loc3_ = b.count + b.morale;
      if(_loc4_ > _loc3_)
      {
         return -1;
      }
      if(_loc4_ < _loc3_)
      {
         return 1;
      }
      return 0;
   }
   board.move_points = board.move_points - 1;
   var _loc1_ = calcArmiesProfitability(party,board);
   _loc1_.sort(orderArmies);
   var _loc4_;
   if(!_loc1_[0].move.wait_for_support)
   {
      board.hw_parties_wait_for_support_field[party] = null;
      board.hw_parties_wait_for_support_count[party] = 0;
      moveArmy(_loc1_[0],_loc1_[0].move);
   }
   else
   {
      if(_loc1_[0].move == board.hw_parties_wait_for_support_field[party])
      {
         board.hw_parties_wait_for_support_count[party]++;
      }
      else
      {
         board.hw_parties_wait_for_support_field[party] = _loc1_[0].move;
         board.hw_parties_wait_for_support_count[party] = 0;
      }
      _loc4_ = supportArmy(party,_loc1_[0],_loc1_[0].move);
      if(_loc4_.length > 0)
      {
         _loc4_.sort(orderArmies);
         moveArmy(_loc4_[0],_loc4_[0].move);
      }
      else
      {
         moveArmy(_loc1_[0],_loc1_[0].move);
      }
   }
};
var _mochiads_game_id = "e69338cbfae04679";
var globalsound = new Sound();
hw_data = SharedObject.getLocal("hw_data");
if(hw_data.data.show_tutorial == undefined)
{
   hw_data.data.show_tutorial = true;
}
var map_number = -1;
var s_happy = createSound("s_happy",100,"happy");
var s_doom = createSound("s_doom",0,"doom");
var difficulty = 5;
// ======================= MOD: NEXT BEST MOVE ADVISOR ("Hex Helper") =======================
// Keys (during your turn):  H = show/hide   N = play the next step of the plan
//                           A = auto-play the plan   E = end turn   M = normal/aggressive mode
//                           R = mark predicted losses on the map
//                           S = match summary (it opens by itself when the match ends; arrows = pages)
// Aggressive mode picks the enemy nation that is cheapest to wipe out and plays to take its capital.
// It works out whether one army can win there or several attacks in a row can wear the garrison down.
//
// How it thinks:
//  * Copies the board into a lightweight model and re-implements the game's own rules on it
//    (movement incl. ports/sea, combat, annexing, morale gains/losses, nation elimination,
//    province liberation, end-of-turn morale decay and unit spawning).
//  * Beam-searches whole turns (up to 5 moves) on that model, so it plans move sequences
//    rather than one move at a time.
//  * Scores the position at the end of the turn, after your units spawn: troops, morale,
//    income (towns/ports/land), what the enemies can take from you on their turn, what you
//    can strike next turn, and how close your armies are to targets (real path distance over
//    land and sea via ports).
//  * Then replays the enemies' next turn with a port of the game's own AI (it reproduces the real
//    AI's whole turn exactly in tests) for the best 16 plans, and picks the plan that leaves you
//    strongest after they reply. The panel shows those predicted replies.
//  * Also decides when to give your one speech (+50 morale to every army) and which nation to sign
//    your one pact with; both show up as plan steps.
//  * Tested against the real AI in all four seats (test/README.md and docs/FINDINGS.md).
//  * The copy of the enemy AI reproduces the real one exactly, including how Flash's Array.sort breaks
//    ties (measured from the real player, see test/sorttest).
_global.HWA_W = {rerank:16,threat2:0.3,opp2:0.6,mix:0,beam:5,cand:16,maxcand:20,enemy:0.7,enemyMor:1.2,myMor:0.6,inc:6,enInc:1.5,elim:300,threat:0.35,opp:0.3,stratG:0.4,stratC:0.2,gang:0,siege:200,stratT:0.6,tgtEnemy:1.15,qT:3,aggThreat:0.35,confT:15,autoSpeed:1,speechHold:0.3,speechUse:1,pactHold:40,pactUse:1,ply2:0,ply2Moves:5,aggThreat2:0.3,aggOpp2:0.6,aggElim:300,aggSpeechHold:0.3,tgtDef:1.5,tgtPow:0.3,tgtDist:6,tgtStick:0.75,aggOther:1,sigPart:0.45,t2:0,t2Bias:4,capGang:0};
_global.HWA_TIME = 6000;
// automatic speed adjustment: search sizes from small to large; starts at the tuned default (3)
_global.HWA_LEVELS = [{beam:2,cand:4,maxcand:6,rerank:4},{beam:3,cand:6,maxcand:10,rerank:8},{beam:4,cand:10,maxcand:14,rerank:12},{beam:5,cand:16,maxcand:20,rerank:16},{beam:8,cand:16,maxcand:22,rerank:24}];
_global.HWA_SLOW = 3000;
_global.HWA_FAST = 800;
_global.hwaSetLevel = function(lv)
{
   if(lv < 0)
   {
      lv = 0;
   }
   if(lv >= HWA_LEVELS.length)
   {
      lv = HWA_LEVELS.length - 1;
   }
   hwa.level = lv;
   var L = HWA_LEVELS[lv];
   HWA_W.beam = L.beam;
   HWA_W.cand = L.cand;
   HWA_W.maxcand = L.maxcand;
   HWA_W.rerank = L.rerank;
};
_global.hwaFieldName = function(f)
{
   if(f.estate == "town" || f.estate == "port")
   {
      return f.town_name;
   }
   return (f.type == "water" ? "sea " : "field ") + f.fx + "," + f.fy;
};
_global.hwaPartyColor = function(B, p)
{
   var c = B.hw_parties_colors[p].toString(16);
   while(c.length < 6)
   {
      c = "0" + c;
   }
   return "#" + c;
};
_global.hwaBuildStatic = function(B)
{
   if(hwa.S && hwa.S.board == B && hwa.S.human == B.human && hwa.S.fld[0] == getField(0,0,B))
   {
      return undefined;
   }
   var S = new Object();
   S.board = B;
   S.X = B.hw_xmax;
   S.Y = B.hw_ymax;
   S.P = B.hw_parties_count;
   S.human = B.human;
   S.names = B.hw_parties_names;
   var n = S.X * S.Y;
   S.n = n;
   S.typ = new Array(n);
   S.est = new Array(n);
   S.cap = new Array(n);
   S.nb = new Array(n);
   S.fld = new Array(n);
   var x = 0;
   var y;
   var f;
   var i;
   while(x < S.X)
   {
      y = 0;
      while(y < S.Y)
      {
         f = getField(x,y,B);
         i = x * S.Y + y;
         f.hwa_i = i;
         S.fld[i] = f;
         S.typ[i] = f.type != "land" ? 0 : 1;
         S.est[i] = f.estate != "town" ? (f.estate != "port" ? 0 : 2) : 1;
         S.cap[i] = f.capital;
         y++;
      }
      x++;
   }
   i = 0;
   var a;
   var k;
   while(i < n)
   {
      a = new Array(6);
      k = 0;
      while(k < 6)
      {
         a[k] = !S.fld[i].neighbours[k] ? -1 : S.fld[i].neighbours[k].hwa_i;
         k++;
      }
      S.nb[i] = a;
      i++;
   }
   S.capF = new Array(S.P);
   var p = 0;
   while(p < S.P)
   {
      S.capF[p] = B.hw_parties_capitals[p].hwa_i;
      p++;
   }
   // data the game's own AI uses: distance-to-capital tables, "near a town" flags, 2-ring neighbourhoods
   S.fx = new Array(n);
   S.fy = new Array(n);
   S.prof = new Array(n);
   S.ntown = new Array(n);
   S.ncap = new Array(n);
   S.ring = new Array(n);
   var ringF;
   i = 0;
   while(i < n)
   {
      f = S.fld[i];
      S.fx[i] = f.fx;
      S.fy[i] = f.fy;
      S.prof[i] = !f.profitability ? new Array() : f.profitability.slice();
      S.ntown[i] = !f.n_town ? 0 : 1;
      // Read the game's flags directly. Nearby enemies take priority and the
      // AI will not wait for support on a hex near its own capital.
      S.ncap[i] = f.n_capital;
      a = new Array();
      ringF = getFurtherNeighbours(f);
      k = 0;
      while(k < ringF.length)
      {
         if(ringF[k])
         {
            a.push(ringF[k].hwa_i);
         }
         k++;
      }
      S.ring[i] = a;
      i++;
   }
   // Terrain is fixed for the match. Keep each path in Flash's traversal order,
   // including different ways of reaching the same hex. Only occupancy changes.
   S.paths = new Array(n);
   S.nearCap = new Array(S.P);
   p = 0;
   while(p < S.P)
   {
      S.nearCap[p] = new Array();
      p++;
   }
   i = 0;
   while(i < n)
   {
      a = new Array();
      var sea = S.typ[i] == 0;
      var port = S.est[i] == 2;
      k = 0;
      while(k < 6)
      {
         var via = S.nb[i][k];
         if(via >= 0 && (sea || port || S.typ[via] == 1))
         {
            a.push(via,-1);
            if(S.typ[via] == 0 || !sea && S.est[via] == 0)
            {
               var j = 0;
               while(j < 6)
               {
                  var dest = S.nb[via][j];
                  if(dest >= 0 && dest != i && (sea || S.typ[dest] == S.typ[via]))
                  {
                     a.push(dest,via);
                  }
                  j++;
               }
            }
         }
         k++;
      }
      S.paths[i] = a;
      k = 0;
      while(k < a.length)
      {
         p = S.cap[a[k]];
         if(p >= 0)
         {
            var near = S.nearCap[p];
            if(!near.length || near[near.length - 1] != i)
            {
               near.push(i);
            }
         }
         k += 2;
      }
      i++;
   }
   hwa.S = S;
   hwa.mark = new Array(n);
   hwa.stamp = 0;
};
_global.hwaRootState = function(B)
{
   var S = hwa.S;
   var n = S.n;
   var st = new Object();
   st.ow = new Array(n);
   st.ap = new Array(n);
   st.ac = new Array(n);
   st.am = new Array(n);
   st.mv = new Array(n);
   st.peace = B.hw_peace;
   st.win = false;
   st.el = 0;
   st.moves = new Array();
   st.left = B.move_points;
   st.speech = !B.hw_parties_speech_given[S.human] && HWA_W.speechUse ? 1 : 0;
   st.pact = !B.hw_pact_signed && HWA_W.pactUse ? 1 : 0;
   st.canSign = B.human_condition <= 1;
   var i = 0;
   var f;
   var a;
   var movable = 0;
   while(i < n)
   {
      f = S.fld[i];
      st.ow[i] = f.party;
      a = f.army;
      if(a && a.remove_time < 0)
      {
         st.ap[i] = a.party;
         st.ac[i] = a.count;
         st.am[i] = a.morale;
         st.mv[i] = !a.moved ? 0 : 1;
         if(a.party == S.human && !a.moved)
         {
            movable++;
         }
      }
      else
      {
         st.ap[i] = -1;
         st.ac[i] = 0;
         st.am[i] = 0;
         st.mv[i] = 0;
      }
      i++;
   }
   if(st.left > movable)
   {
      st.left = movable;
   }
   var q = 0;
   while(q < S.P)
   {
      if(st.ow[S.capF[q]] != q)
      {
         st.el |= 1 << q;
      }
      q++;
   }
   return st;
};
_global.hwaClone = function(st)
{
   var c = new Object();
   c.ow = st.ow.slice();
   c.ap = st.ap.slice();
   c.ac = st.ac.slice();
   c.am = st.am.slice();
   c.mv = st.mv.slice();
   c.peace = st.peace;
   c.win = st.win;
   c.el = st.el;
   c.moves = st.moves.slice();
   c.left = st.left;
   c.speech = st.speech;
   c.pact = st.pact;
   c.canSign = st.canSign;
   return c;
};
_global.hwaMoraleAll = function(st, p, x)
{
   if(x == 0 || p < 0)
   {
      return undefined;
   }
   var ap = st.ap;
   var ac = st.ac;
   var am = st.am;
   var n = hwa.S.n;
   var i = 0;
   var v;
   while(i < n)
   {
      if(ap[i] == p)
      {
         v = am[i] + x;
         if(v < 0)
         {
            v = 0;
         }
         if(v > ac[i])
         {
            v = ac[i];
         }
         am[i] = v;
      }
      i++;
   }
};
_global.hwaAddMorale = function(st, i, x)
{
   var v = st.am[i] + x;
   if(v < 0)
   {
      v = 0;
   }
   if(v > st.ac[i])
   {
      v = st.ac[i];
   }
   st.am[i] = v;
};
_global.hwaArmyCount = function(st, p)
{
   var c = 0;
   var i = 0;
   var n = hwa.S.n;
   while(i < n)
   {
      if(st.ap[i] == p)
      {
         c++;
      }
      i++;
   }
   return c;
};
_global.hwaProvinces = function(st, p)
{
   // conquered capitals whose nation has no armies left (the game's win counter)
   var S = hwa.S;
   var c = 0;
   var q = 0;
   while(q < S.P)
   {
      if(q != p && st.ow[S.capF[q]] == p && hwaArmyCount(st,q) == 0)
      {
         c++;
      }
      q++;
   }
   return c;
};
_global.hwaReach = function(st, s, duplicates)
{
   var S = hwa.S;
   var paths = S.paths[s];
   var ap = st.ap;
   var p = ap[s];
   var out = new Array();
   var mark = hwa.mark;
   var stamp = ++hwa.stamp;
   var k = 0;
   while(k < paths.length)
   {
      var t = paths[k];
      var via = paths[k + 1];
      if((duplicates || mark[t] != stamp) && (via < 0 || ap[via] < 0) && (ap[t] != p || S.typ[t] == 1 && st.ac[t] < 99))
      {
         mark[t] = stamp;
         out.push(t);
      }
      k += 2;
   }
   return out;
};
_global.hwaUpdate = function(st)
{
   // eliminations + the morale floor, as in updateBoard
   var S = hwa.S;
   var n = S.n;
   var P = S.P;
   var ap = st.ap;
   var ac = st.ac;
   var am = st.am;
   var ow = st.ow;
   var q = 0;
   var w;
   var i;
   while(q < P)
   {
      w = ow[S.capF[q]];
      if(w != q)
      {
         if(!(st.el & 1 << q))
         {
            st.el |= 1 << q;
            i = 0;
            while(i < n)
            {
               if(ap[i] == q)
               {
                  ap[i] = -1;
                  ac[i] = 0;
                  am[i] = 0;
                  st.mv[i] = 0;
               }
               if(ow[i] == q)
               {
                  ow[i] = w;
               }
               i++;
            }
         }
      }
      else if(st.el & 1 << q)
      {
         st.el ^= 1 << q;
      }
      q++;
   }
   var tot = new Array(0,0,0,0,0,0,0,0);
   i = 0;
   while(i < n)
   {
      if(ap[i] >= 0)
      {
         tot[ap[i]] += ac[i];
      }
      i++;
   }
   i = 0;
   var fl;
   while(i < n)
   {
      if(ap[i] >= 0)
      {
         fl = Math.floor(tot[ap[i]] / 50);
         if(am[i] < fl)
         {
            am[i] = fl <= ac[i] ? fl : ac[i];
         }
      }
      i++;
   }
};
_global.hwaAnnex = function(st, p, t, startup, d)
{
   // annexLand + moraleEarned/moraleLost
   var S = hwa.S;
   if(S.typ[t] != 1)
   {
      return undefined;
   }
   var o = st.ow[t];
   var human = S.human;
   var cap = S.cap[t];
   var est = S.est[t];
   var q;
   var cf;
   if(o >= 0 && o != p)
   {
      if(cap >= 0 && cap != o)
      {
         hwaMoraleAll(st,o,-30);
      }
      else if(cap < 0 && est == 1)
      {
         hwaMoraleAll(st,o,-10);
      }
      else if(est == 2)
      {
         hwaMoraleAll(st,o,-5);
      }
      if(cap == o)
      {
         q = 0;
         while(q < S.P)
         {
            cf = S.capF[q];
            if(q != o && st.ow[cf] == o && hwaArmyCount(st,q) == 0)
            {
               st.ap[cf] = q;
               st.ac[cf] = 99;
               st.am[cf] = 99;
               st.mv[cf] = 0;
               hwaAnnex(st,q,cf,true,null);
               if(d)
               {
                  d.notes.push("<font color=\'#FF9966\'>frees " + S.names[q] + " (99 troops)</font>");
               }
            }
            q++;
         }
      }
   }
   var all = 0;
   if(!startup && o != p)
   {
      var arm = 0;
      if(cap >= 0)
      {
         if(p == human && hwaProvinces(st,p) >= 2)
         {
            st.win = true;
            if(d)
            {
               d.notes.push("<font color=\'#66FF66\'><b>WINS THE GAME</b></font>");
            }
         }
         if(cap == o)
         {
            all = 50;
            arm = 30;
            if(d)
            {
               d.notes.push("<font color=\'#FFD700\'><b>DESTROYS " + S.names[o].toUpperCase() + "</b></font>");
            }
         }
         else
         {
            all = 30;
            arm = 20;
         }
      }
      else if(est == 1)
      {
         all = 10;
         arm = 10;
      }
      else if(est == 2)
      {
         all = 5;
         arm = 5;
      }
      else
      {
         all = 1;
      }
      hwaAddMorale(st,t,arm);
      if(d && est > 0)
      {
         d.notes.push("+" + (est != 1 ? "port " : "town ") + S.fld[t].town_name);
         if(d.kind == "move")
         {
            d.kind = "capture";
         }
      }
   }
   st.ow[t] = p;
   var peace = st.peace;
   var nbt = S.nb[t];
   var lands = 0;
   var k = 0;
   var nn;
   while(k < 6)
   {
      nn = nbt[k];
      if(nn >= 0 && S.typ[nn] == 1 && S.est[nn] == 0 && st.ap[nn] < 0 && !(peace >= 0 && st.ow[nn] == peace && p == human || p == peace && st.ow[nn] == human))
      {
         if(st.ow[nn] != p)
         {
            lands++;
         }
         st.ow[nn] = p;
      }
      k++;
   }
   if(!startup)
   {
      hwaMoraleAll(st,p,all + lands);
      if(d && lands)
      {
         d.notes.push("+" + lands + " land");
      }
   }
};
_global.hwaSpeechGain = function(st)
{
   var me = hwa.S.human;
   var g = 0;
   var i = 0;
   while(i < hwa.S.n)
   {
      if(st.ap[i] == me)
      {
         g += Math.min(50,st.ac[i] - st.am[i]);
      }
      i++;
   }
   return g;
};
_global.hwaApplySpecial = function(st, code, d)
{
   // -1 = give the speech (+50 morale to all your armies), -(10+q) = sign a pact with nation q.
   // Neither uses up a move.
   var S = hwa.S;
   st.moves.push(code);
   if(code == -1)
   {
      if(d)
      {
         d.kind = "speech";
         d.notes.push("+" + hwaSpeechGain(st) + " morale");
      }
      hwaMoraleAll(st,S.human,50);
      st.speech = 0;
   }
   else
   {
      st.peace = - code - 10;
      st.pact = 0;
      if(d)
      {
         d.kind = "pact";
         d.notes.push("they stop attacking you");
      }
   }
   return d;
};
_global.hwaApply = function(st, s, t, d)
{
   // moveArmy + attack + joinUnits
   var S = hwa.S;
   var human = S.human;
   var p = st.ap[s];
   var c = st.ac[s];
   var m = st.am[s];
   var c0 = c;
   if(st.peace >= 0 && (st.ow[t] == st.peace && p == human || p == st.peace && st.ow[t] == human))
   {
      hwaMoraleAll(st,st.ow[t],30);
      if(d)
      {
         d.notes.push("<font color=\'#FF6666\'>breaks pact with " + S.names[st.peace] + "</font>");
      }
      st.peace = -1;
   }
   st.ap[s] = -1;
   st.ac[s] = 0;
   st.am[s] = 0;
   st.mv[s] = 0;
   st.left--;
   st.moves.push(s * 1000 + t);
   var q = st.ap[t];
   var dc;
   var apw;
   var dpw;
   if(q >= 0 && q != p)
   {
      dc = st.ac[t];
      apw = c + m;
      dpw = dc + st.am[t];
      if(apw > dpw)
      {
         hwaMoraleAll(st,q,- Math.floor(dc / 10));
         c -= Math.floor(dpw / apw * c);
         if(c <= 0)
         {
            c = 1;
         }
         if(m > c)
         {
            m = c;
         }
         if(d)
         {
            d.kind = "attack";
            d.notes.push("beats " + S.names[q] + " " + dc + ", keeps " + c + "/" + c0);
         }
         st.ap[t] = p;
         st.ac[t] = c;
         st.am[t] = m;
         st.mv[t] = 1;
      }
      else
      {
         hwaMoraleAll(st,p,- Math.floor(c / 10));
         dc -= Math.floor(apw / dpw * c);
         if(dc <= 0)
         {
            dc = 1;
         }
         st.ac[t] = dc;
         if(st.am[t] > dc)
         {
            st.am[t] = dc;
         }
         if(d)
         {
            d.kind = "sacrifice";
            d.notes.push("<font color=\'#FF9966\'>army lost (" + apw + " vs " + dpw + "), enemy cut to " + dc + "</font>");
         }
         hwaUpdate(st);
         return d;
      }
   }
   else if(q == p)
   {
      var tc = st.ac[t];
      var tm = st.am[t];
      var add;
      if(tc + c <= 99)
      {
         st.ac[t] = tc + c;
         st.am[t] = Math.floor((tc * tm + c * m) / (tc + c));
      }
      else
      {
         add = 99 - tc;
         st.ac[t] = 99;
         st.am[t] = Math.floor((tc * tm + add * m) / 99);
         st.ap[s] = p;
         st.ac[s] = c - add;
         st.am[s] = m >= c - add ? c - add : m;
         st.mv[s] = 0;
      }
      if(st.am[t] > st.ac[t])
      {
         st.am[t] = st.ac[t];
      }
      if(p == human && !st.mv[t] && st.ap[s] < 0 && st.left > 0)
      {
         // A merge can consume two fresh armies. Flash clamps the remaining
         // move budget before allowing any further steps, including specials.
         var movable = 0;
         var i = 0;
         while(i < S.n)
         {
            if(i != t && st.ap[i] == p && !st.mv[i])
            {
               movable++;
            }
            i++;
         }
         st.left = Math.min(st.left,movable);
      }
      st.mv[t] = 1;
      if(d)
      {
         d.kind = "merge";
         d.notes.push("joins army (now " + st.ac[t] + ")");
      }
   }
   else
   {
      st.ap[t] = p;
      st.ac[t] = c;
      st.am[t] = m;
      st.mv[t] = 1;
   }
   // an overflow army left behind by a merge is created after the game's army list, so it gets no morale from this move
   var keep = st.ap[s] != p ? -1 : st.am[s];
   hwaAnnex(st,p,t,false,d);
   if(keep >= 0)
   {
      st.am[s] = keep;
   }
   hwaUpdate(st);
   return d;
};
_global.hwaJoin = function(st, i, p, cnt, pm)
{
   var c;
   if(st.ap[i] < 0)
   {
      c = cnt <= 99 ? cnt : 99;
      st.ap[i] = p;
      st.ac[i] = c;
      st.am[i] = pm <= c ? pm : c;
      st.mv[i] = 0;
   }
   else if(st.ap[i] == p)
   {
      c = st.ac[i] + cnt;
      st.ac[i] = c <= 99 ? c : 99;
      if(st.am[i] > st.ac[i])
      {
         st.am[i] = st.ac[i];
      }
   }
};
_global.hwaEndTurn = function(st, me)
{
   // cleanupTurn (idle armies lose 1 morale) + unitsSpawn
   var S = hwa.S;
   var n = S.n;
   var i = 0;
   while(i < n)
   {
      if(st.ap[i] == me)
      {
         if(st.mv[i])
         {
            st.mv[i] = 0;
         }
         else
         {
            st.am[i] -= 1;
         }
      }
      i++;
   }
   hwaUpdate(st);
   var T = 0;
   var Pn = 0;
   var L = 0;
   var msum = 0;
   var acount = 0;
   i = 0;
   while(i < n)
   {
      if(st.ow[i] == me)
      {
         if(S.est[i] == 1)
         {
            T++;
         }
         else if(S.est[i] == 2)
         {
            Pn++;
         }
         else
         {
            L++;
         }
      }
      if(st.ap[i] == me)
      {
         msum += st.am[i];
         acount++;
      }
      i++;
   }
   if(T == 0)
   {
      return undefined;
   }
   var pm = !acount ? 10 : Math.floor(msum / acount);
   var uc = Math.floor((L + Pn * 5) / T);
   var q = 0;
   while(q < S.P)
   {
      if(st.ow[S.capF[q]] == me)
      {
         hwaJoin(st,S.capF[q],me,5,pm);
      }
      q++;
   }
   i = 0;
   while(i < n)
   {
      if(st.ow[i] == me && S.est[i] == 1)
      {
         hwaJoin(st,i,me,5 + uc,pm);
      }
      i++;
   }
   hwaUpdate(st);
};
_global.hwaTargetVal = function(st, j, me)
{
   var S = hwa.S;
   if(S.cap[j] >= 0)
   {
      return S.cap[j] != st.ow[j] ? 60 : 400;
   }
   if(S.est[j] == 1)
   {
      return 30;
   }
   if(S.est[j] == 2)
   {
      return 22;
   }
   return st.ow[j] == me ? 0 : 1;
};
_global.hwaFieldLoss = function(j, me, myA)
{
   var S = hwa.S;
   if(S.cap[j] == me)
   {
      return 30000;
   }
   if(S.cap[j] >= 0)
   {
      return 40 + 18 * myA;
   }
   if(S.est[j] == 1)
   {
      return 36 + 6 * myA;
   }
   if(S.est[j] == 2)
   {
      return 30 + 3 * myA;
   }
   return 0;
};
_global.hwaByLoss = function(a, b)
{
   return b.loss - a.loss;
};
_global.hwaThreatLoss = function(st, me, myA, detail, thrW)
{
   // each enemy nation gets up to 5 moves; greedily give it its most damaging attacks on you
   var S = hwa.S;
   var n = S.n;
   var ap = st.ap;
   var ac = st.ac;
   var am = st.am;
   var ow = st.ow;
   var cands = new Array();
   var gang = new Object();
   var gangT = new Array();
   var i = 0;
   var q;
   var epw;
   var r;
   var k;
   var j;
   var loss;
   var dpw;
   while(i < n)
   {
      q = ap[i];
      if(q >= 0 && q != me && q != st.peace)
      {
         epw = ac[i] + am[i];
         r = hwaReach(st,i);
         k = 0;
         while(k < r.length)
         {
            j = r[k];
            loss = 0;
            if(ap[j] == me)
            {
               dpw = ac[j] + am[j];
               if(epw > dpw)
               {
                  loss = ac[j] + 0.6 * am[j] + hwaFieldLoss(j,me,myA) - 0.35 * Math.floor(dpw / epw * ac[i]);
               }
               else if(HWA_W.gang > 0 || HWA_W.capGang > 0 && S.cap[j] == me)
               {
                  if(!gang[j])
                  {
                     gang[j] = new Array();
                     gangT.push(j);
                  }
                  gang[j].push(i);
               }
            }
            else if(ap[j] < 0 && ow[j] == me && S.est[j] > 0)
            {
               loss = hwaFieldLoss(j,me,myA);
            }
            if(loss > 0)
            {
               cands.push({e:i,t:j,q:q,loss:loss});
            }
            k++;
         }
      }
      i++;
   }
   cands.sort(hwaByLoss);
   var usedE = new Object();
   var usedT = new Object();
   var used = new Array(0,0,0,0,0,0,0,0);
   var total = 0;
   var c;
   i = 0;
   while(i < cands.length)
   {
      c = cands[i];
      if(!usedE[c.e] && !usedT[c.t] && used[c.q] < 5)
      {
         usedE[c.e] = true;
         usedT[c.t] = true;
         used[c.q]++;
         total += c.loss < 20000 ? c.loss * thrW : c.loss;
         if(detail)
         {
            detail.danger.push(c.t);
            if(c.loss >= 20000)
            {
               detail.capital = true;
            }
         }
      }
      i++;
   }
   // armies too strong for any single attacker but beatable by several in a row (what the AI's "wait for support" does)
   var g = 0;
   var list;
   var dc;
   var dm;
   var a;
   var apw;
   while(g < gangT.length)
   {
      j = gangT[g];
      if(!usedT[j])
      {
         list = gang[j];
         dc = ac[j];
         dm = am[j];
         k = 0;
         while(k < list.length)
         {
            a = list[k];
            if(!usedE[a])
            {
               apw = ac[a] + am[a];
               usedE[a] = true;
               if(apw > dc + dm)
               {
                  loss = ac[j] + 0.6 * am[j] + hwaFieldLoss(j,me,myA);
                  total += loss < 20000 ? loss * HWA_W.gang : loss * (HWA_W.capGang <= 0 ? 0.8 : HWA_W.capGang);
                  usedT[j] = true;
                  if(detail)
                  {
                     detail.danger.push(j);
                     if(loss >= 20000)
                     {
                        detail.capital = true;
                     }
                  }
                  break;
               }
               dc -= Math.floor(apw / (dc + dm) * ac[a]);
               if(dc <= 0)
               {
                  dc = 1;
               }
               if(dm > dc)
               {
                  dm = dc;
               }
            }
            k++;
         }
      }
      g++;
   }
   return total;
};
_global.hwaOpportunity = function(st, me)
{
   // what your armies could take on your next turn from where they stand
   var S = hwa.S;
   var n = S.n;
   var ap = st.ap;
   var ac = st.ac;
   var am = st.am;
   var ow = st.ow;
   var used = new Object();
   var total = 0;
   var i = 0;
   var pw;
   var r;
   var best;
   var bj;
   var k;
   var j;
   var v;
   while(i < n)
   {
      if(ap[i] == me)
      {
         pw = ac[i] + am[i];
         r = hwaReach(st,i);
         best = 0;
         bj = -1;
         k = 0;
         while(k < r.length)
         {
            j = r[k];
            v = 0;
            if(ap[j] >= 0 && ap[j] != me)
            {
               if(ap[j] != st.peace && pw > ac[j] + am[j])
               {
                  v = 0.6 * ac[j] + hwaTargetVal(st,j,me);
               }
            }
            else if(ap[j] < 0 && S.typ[j] == 1 && ow[j] != me && (ow[j] < 0 || ow[j] != st.peace))
            {
               v = hwaTargetVal(st,j,me);
            }
            if(v > best && !used[j])
            {
               best = v;
               bj = j;
            }
            k++;
         }
         if(bj >= 0)
         {
            used[bj] = true;
            total += best;
         }
      }
      i++;
   }
   return total;
};
_global.hwaEval = function(st0, detail)
{
   // value of ending the turn in this state
   var st = hwaClone(st0);
   hwaEndTurn(st,hwa.S.human);
   return hwaEvalCore(st,detail,!hwa.aggr ? HWA_W.threat : HWA_W.aggThreat,HWA_W.opp);
};
_global.hwaEvalCore = function(st, detail, thrW, oppW)
{
   var S = hwa.S;
   var me = S.human;
   var n = S.n;
   var ap = st.ap;
   var ac = st.ac;
   var am = st.am;
   var ow = st.ow;
   var dG = hwa.dGoal;
   var dC = hwa.dCap;
   var myC = 0;
   var myM = 0;
   var myA = 0;
   var enC = 0;
   var enM = 0;
   var inc = 0;
   var enInc = 0;
   var strat = 0;
   var tC = 0;
   var oC = 0;
   var W0 = HWA_W;
   var towns = 0;
   var capitals = 0;
   // aggressive mode: a target nation that is still alive
   var tgt = !hwa.aggr || hwa.target < 0 || ow[S.capF[hwa.target]] != hwa.target ? -1 : hwa.target;
   var i = 0;
   var a;
   var w;
   var o;
   while(i < n)
   {
      a = ap[i];
      if(a == me)
      {
         myC += ac[i];
         myM += am[i];
         myA++;
         w = ac[i] / 30;
         if(w > 1)
         {
            w = 1;
         }
         strat -= (dG[i] * HWA_W.stratG + dC[i] * HWA_W.stratC) * w;
         if(tgt >= 0)
         {
            var dt = hwa.dTgt[i];
            if(hwa.dTgt2 && hwa.dTgt2[i] + HWA_W.t2Bias < dt)
            {
               dt = hwa.dTgt2[i] + HWA_W.t2Bias;
            }
            strat -= dt * HWA_W.stratT * w;
         }
      }
      else if(a >= 0)
      {
         enC += ac[i];
         enM += am[i];
         if(a == tgt)
         {
            tC += ac[i] + 0.6 * am[i];
            oC += ac[i] + W0.enemyMor * am[i];
         }
      }
      o = ow[i];
      if(o >= 0 && S.typ[i] == 1)
      {
         if(o == me)
         {
            inc += S.est[i] <= 0 ? 1 : 5;
            if(S.est[i] == 1)
            {
               towns++;
            }
         }
         else
         {
            enInc += S.est[i] <= 0 ? 1 : 5;
         }
      }
      i++;
   }
   var q = 0;
   var elim = 0;
   while(q < S.P)
   {
      o = ow[S.capF[q]];
      if(o == me)
      {
         inc += 5;
         capitals++;
      }
      else
      {
         enInc += 5;
      }
      if(q != me && o != q)
      {
         elim++;
      }
      q++;
   }
   var W = HWA_W;
   var hold = (!st.speech ? 0 : (!hwa.aggr ? W.speechHold : W.aggSpeechHold) * hwa.speechPot) + (!st.pact || st.peace >= 0 ? 0 : W.pactHold);
   var score = hold + myC + W.myMor * myM - W.enemy * (enC + W.enemyMor * enM) + W.inc * inc - W.enInc * enInc + (!hwa.aggr ? W.elim : W.aggElim) * elim + strat;
   if(tgt >= 0 && W.aggOther != 1)
   {
      // troops of nations other than the target count for less (or more) than usual
      score += W.enemy * (1 - W.aggOther) * (enC + W.enemyMor * enM - oC);
   }
   if(tgt >= 0)
   {
      score -= (W.tgtEnemy - W.enemy) * tC;
      var sg = hwaSiege(st,me,tgt,null);
      score += W.siege * sg;
      if(detail)
      {
         detail.siege = sg;
      }
   }
   if(st.win)
   {
      score += 1000000;
   }
   if(ow[S.capF[me]] != me)
   {
      score -= 1000000;
   }
   var threat = thrW <= 0 ? 0 : hwaThreatLoss(st,me,myA,detail,thrW);
   score += oppW * hwaOpportunity(st,me) - threat;
   if(detail)
   {
      // Show actual spawn income before army caps, including town rounding.
      detail.inc = !towns ? 0 : inc - (inc - 5 * capitals) % towns;
      detail.power = myC + myM;
      detail.threat = threat;
   }
   return score;
};
_global.hwaBFS = function(src)
{
   // path distance (in hexes) from every field to the nearest field in src, respecting land/sea/port rules
   var S = hwa.S;
   var n = S.n;
   var d = new Array(n);
   var i = 0;
   while(i < n)
   {
      d[i] = 40;
      i++;
   }
   var queue = new Array();
   i = 0;
   while(i < src.length)
   {
      d[src[i]] = 0;
      queue.push(src[i]);
      i++;
   }
   var h = 0;
   var v;
   var nv;
   var k;
   var u;
   while(h < queue.length)
   {
      v = queue[h];
      h++;
      nv = S.nb[v];
      k = 0;
      while(k < 6)
      {
         u = nv[k];
         if(u >= 0 && d[u] > d[v] + 1 && (S.typ[u] == 0 || S.typ[v] == 1 || S.est[u] == 2))
         {
            d[u] = d[v] + 1;
            queue.push(u);
         }
         k++;
      }
   }
   return d;
};
_global.hwaByPw = function(a, b)
{
   return b.pw - a.pw;
};
_global.hwaSiege = function(st, me, q, info)
{
   // can your armies take q's capital on your next move?  1 = yes (possibly by chipping it down
   // with several attacks in a row and finishing with the strongest), less = partial progress
   var S = hwa.S;
   var cf = S.capF[q];
   var dc = 0;
   var dm = 0;
   if(st.ap[cf] >= 0 && st.ap[cf] != me)
   {
      dc = st.ac[cf];
      dm = st.am[cf];
   }
   var att = new Array();
   var near = S.nearCap[q];
   var at = 0;
   var i;
   var r;
   var k;
   while(at < near.length)
   {
      i = near[at++];
      if(st.ap[i] == me && (!info || !st.mv[i]))
      {
         r = hwaReach(st,i);
         k = 0;
         while(k < r.length)
         {
            if(r[k] == cf)
            {
               att.push({i:i,c:st.ac[i],m:st.am[i],pw:st.ac[i] + st.am[i]});
               break;
            }
            k++;
         }
      }
   }
   if(info)
   {
      info.def = dc + dm;
      info.att = att.length;
      info.reach = 0;
   }
   if(!att.length)
   {
      return 0;
   }
   att.sort(hwaByPw);
   var total = 0;
   i = 0;
   while(i < att.length && i < 5)
   {
      total += att[i].pw;
      i++;
   }
   if(info)
   {
      info.reach = total;
   }
   if(dc + dm == 0)
   {
      return 1;
   }
   var fin = att[0];
   var fm = fin.m;
   var lost = 0;
   var dpw;
   k = 1;
   while(fin.c + fm <= dc + dm && k < att.length && k < 5)
   {
      // a failed attack wears the defender down, but costs you the army and morale everywhere
      dpw = dc + dm;
      dc -= Math.floor(att[k].pw / dpw * att[k].c);
      if(dc <= 0)
      {
         dc = 1;
      }
      if(dm > dc)
      {
         dm = dc;
      }
      fm -= Math.floor(att[k].c / 10);
      if(fm < 0)
      {
         fm = 0;
      }
      lost += att[k].c;
      k++;
   }
   if(fin.c + fm > dc + dm)
   {
      if(info)
      {
         info.chips = k - 1;
      }
      return 1 - Math.min(0.5,lost / 400);
   }
   return HWA_W.sigPart * Math.min(1,total / (2 * (info ? info.def : st.ac[cf] + st.am[cf]) + 1));
};
_global.hwaPickTarget = function(st, me)
{
   // the enemy nation that is cheapest to wipe out: weak capital garrison, low total power, close to your armies
   var S = hwa.S;
   var tp = hwaPowers(st);
   var best = -1;
   var bc = 0;
   var prevCost = -1;
   var q = 0;
   var cf;
   var def;
   var d;
   var near;
   var i;
   var cost;
   while(q < S.P)
   {
      if(q != me && q != st.peace && st.ow[S.capF[q]] == q && hwaArmyCount(st,q) > 0)
      {
         cf = S.capF[q];
         def = st.ap[cf] != q ? 0 : st.ac[cf] + st.am[cf];
         d = hwaBFS([cf]);
         near = 40;
         i = 0;
         while(i < S.n)
         {
            if(st.ap[i] == me && st.ac[i] >= 15 && d[i] < near)
            {
               near = d[i];
            }
            i++;
         }
         cost = def * HWA_W.tgtDef + tp[q] * HWA_W.tgtPow + near * HWA_W.tgtDist;
         if(q == hwa.target)
         {
            prevCost = cost;
         }
         if(best < 0 || cost < bc)
         {
            best = q;
            bc = cost;
         }
      }
      q++;
   }
   // stick with the current target unless another one is clearly easier
   if(prevCost >= 0 && prevCost <= bc / HWA_W.tgtStick)
   {
      best = hwa.target;
   }
   hwa.target = best;
   hwa.dTgt = best < 0 ? null : hwaBFS([S.capF[best]]);
   // the next-easiest nation: distant armies can start moving toward it before the current target falls
   hwa.dTgt2 = null;
   if(HWA_W.t2 && best >= 0)
   {
      var b2 = -1;
      var c2 = 0;
      q = 0;
      while(q < S.P)
      {
         if(q != me && q != best && q != st.peace && st.ow[S.capF[q]] == q && hwaArmyCount(st,q) > 0)
         {
            cf = S.capF[q];
            def = st.ap[cf] != q ? 0 : st.ac[cf] + st.am[cf];
            cost = def * HWA_W.tgtDef + tp[q] * HWA_W.tgtPow;
            if(b2 < 0 || cost < c2)
            {
               b2 = q;
               c2 = cost;
            }
         }
         q++;
      }
      if(b2 >= 0)
      {
         hwa.target2 = b2;
         hwa.dTgt2 = hwaBFS([S.capF[b2]]);
      }
   }
};
_global.hwaPrepare = function(st, me)
{
   // per-turn map analysis: distances to targets + the current enemy threat map
   var S = hwa.S;
   var n = S.n;
   var goal = new Array();
   var capg = new Array();
   var i = 0;
   while(i < n)
   {
      if(S.typ[i] == 1 && S.est[i] > 0 && st.ow[i] != me && !(st.peace >= 0 && st.ow[i] == st.peace))
      {
         goal.push(i);
      }
      i++;
   }
   var q = 0;
   while(q < S.P)
   {
      if(q != me && q != st.peace && st.ow[S.capF[q]] == q)
      {
         capg.push(S.capF[q]);
      }
      q++;
   }
   hwa.dGoal = hwaBFS(goal);
   hwa.dCap = hwaBFS(capg);
   // what the speech could ever add with today's army (used to value keeping it for later)
   hwa.speechPot = 0;
   i = 0;
   while(i < n)
   {
      if(st.ap[i] == me)
      {
         hwa.speechPot += st.ac[i] < 50 ? st.ac[i] : 50;
      }
      i++;
   }
   if(hwa.aggr)
   {
      hwaPickTarget(st,me);
   }
   else
   {
      hwa.target = -1;
   }
   hwa.rootThreat = new Array(n);
   hwa.rootDanger = new Array(n);
   i = 0;
   while(i < n)
   {
      hwa.rootThreat[i] = 0;
      hwa.rootDanger[i] = 0;
      i++;
   }
   var myA = hwaArmyCount(st,me);
   var r;
   var k;
   var pw;
   i = 0;
   while(i < n)
   {
      if(st.ap[i] >= 0 && st.ap[i] != me && st.ap[i] != st.peace)
      {
         pw = st.ac[i] + st.am[i];
         r = hwaReach(st,i);
         k = 0;
         while(k < r.length)
         {
            if(hwa.rootThreat[r[k]] < pw)
            {
               hwa.rootThreat[r[k]] = pw;
            }
            k++;
         }
      }
      i++;
   }
   i = 0;
   while(i < n)
   {
      if(st.ow[i] == me && hwa.rootThreat[i] > (st.ap[i] != me ? 0 : st.ac[i] + st.am[i]))
      {
         hwa.rootDanger[i] = hwaFieldLoss(i,me,myA);
      }
      i++;
   }
};
_global.hwaQuick = function(st, s, t)
{
   // cheap estimate used only to choose which moves get the full simulation
   var S = hwa.S;
   var me = S.human;
   var c = st.ac[s];
   var m = st.am[s];
   var v = 0;
   var q = st.ap[t];
   var dpw;
   var lost;
   if(q >= 0 && q != me)
   {
      dpw = st.ac[t] + st.am[t];
      if(c + m <= dpw)
      {
         if(hwa.aggr && hwa.target >= 0 && t == S.capF[hwa.target])
         {
            return - c * 0.3 + 20;
         }
         return - c + 0.35 * Math.floor((c + m) / dpw * c) - 5 + (S.cap[t] < 0 ? 0 : 15);
      }
      lost = Math.floor(dpw / (c + m) * c);
      v += 0.35 * (st.ac[t] + 0.6 * st.am[t]) - lost;
      c -= lost;
   }
   else if(q == me)
   {
      c += st.ac[t];
      m = st.am[t];
   }
   if(S.typ[t] == 1 && st.ow[t] != me)
   {
      v += hwaTargetVal(st,t,me) * 1.5;
   }
   if(S.typ[t] == 1)
   {
      var k = 0;
      var nn;
      while(k < 6)
      {
         nn = S.nb[t][k];
         if(nn >= 0 && S.typ[nn] == 1 && S.est[nn] == 0 && st.ap[nn] < 0 && st.ow[nn] != me)
         {
            v += 7;
         }
         k++;
      }
   }
   v += (hwa.dGoal[s] - hwa.dGoal[t]) * 0.6;
   if(hwa.aggr && hwa.target >= 0)
   {
      v += (hwa.dTgt[s] - hwa.dTgt[t]) * HWA_W.qT * Math.min(1,c / 30);
      if(q == hwa.target)
      {
         v += 10;
      }
   }
   if(hwa.rootThreat[t] > c + m)
   {
      v -= c * 0.8;
   }
   v += hwa.rootDanger[t] * 0.5;
   if(hwa.rootThreat[s] > st.ac[s] + st.am[s])
   {
      v += st.ac[s] * 0.4;
   }
   else if(hwa.rootThreat[s] > 0 && S.est[s] > 0)
   {
      v -= hwaFieldLoss(s,me,4) * 0.5;
   }
   return v;
};
_global.hwaByQ = function(a, b)
{
   return b.q - a.q;
};
_global.hwaByScore = function(a, b)
{
   return b.score - a.score;
};
_global.hwaKey = function(st)
{
   // The same army positions can leave different land or movable armies.
   var h = 0;
   var i = 0;
   var n = hwa.S.n;
   while(i < n)
   {
      if(st.ap[i] >= 0)
      {
         h = (h * 65537 + i * 80000 + st.ap[i] * 20000 + st.ac[i] * 200 + st.am[i] * 2 + st.mv[i]) % 1000000007;
      }
      i++;
   }
   return st.ow.join("") + "|" + h + "|" + st.left + "|" + st.speech + st.pact + "|" + st.peace;
};
_global.hwaDist = function(a, b)
{
   // getDistance
   var S = hwa.S;
   var ax = S.fx[a] * 5;
   var bx = S.fx[b] * 5;
   var ay = S.fx[a] % 2 != 0 ? S.fy[a] * 10 + 5 : S.fy[a] * 10;
   var by = S.fx[b] % 2 != 0 ? S.fy[b] * 10 + 5 : S.fy[b] * 10;
   return Math.sqrt((ax - bx) * (ax - bx) + (ay - by) * (ay - by));
};
_global.hwaPowers = function(st)
{
   var S = hwa.S;
   var tp = new Array(0,0,0,0,0,0,0,0);
   var i = 0;
   while(i < S.n)
   {
      if(st.ap[i] >= 0)
      {
         tp[st.ap[i]] += st.ac[i] + st.am[i];
      }
      i++;
   }
   return tp;
};
_global.hwaAIProf = function(st, party, f, a, X)
{
   // the game's finalProfitability(), on the model
   var S = hwa.S;
   var v = -10000000;
   var pr = S.prof[f];
   var q = 0;
   var t;
   while(q < S.P)
   {
      if(q != party)
      {
         t = 0;
         if(st.ow[S.capF[q]] == q)
         {
            t = pr[q];
            if(q == X.human)
            {
               t += X.diff * 2;
            }
         }
         if(X.peace == party && q == X.human && !X.duel)
         {
            t -= 500;
         }
         if(v < t)
         {
            v = t;
         }
      }
      q++;
   }
   if(X.peace == party && X.human == st.ow[f] && !X.duel)
   {
      v -= 500;
   }
   var capt = false;
   var nearCapital = S.ncap[f][party];
   var fa = st.ap[f];
   var apw = st.ac[a] + st.am[a];
   var fpw = fa < 0 ? NaN : st.ac[f] + st.am[f];
   if(S.typ[f] == 1 && st.ow[f] != party)
   {
      if(S.cap[f] >= 0 && S.cap[f] == st.ow[f] && apw > fpw)
      {
         v += 1000000;
         capt = true;
      }
      else if(S.cap[f] >= 0)
      {
         v += 20;
      }
      else if(S.est[f] == 1)
      {
         v += 5;
      }
      else if(S.est[f] == 2)
      {
         v += 3;
      }
      else if(S.ntown[f])
      {
         v += 3;
      }
   }
   if(fa >= 0 && fa != party)
   {
      if(nearCapital)
      {
         v += 1000;
      }
      var fp = st.ow[f];
      if(fa != X.human && fp >= 0 && X.tp[fp] > 1.5 * X.tp[party] && fpw > apw && (fp < 2 && party < 2 || fp > 1 && party > 1))
      {
         v += 200;
      }
      if(X.diff > 5 && fa != X.human)
      {
         v -= 250;
      }
   }
   if(fa == party && st.ac[f] > st.ac[a] && st.ac[f] < 70)
   {
      v += 2;
   }
   if(S.cap[a] == party && fa < 0 && X.turns < 5)
   {
      v += 50;
   }
   var ring = S.ring[f];
   var own = 0;
   var en = 0;
   var k = 0;
   var r;
   while(k < ring.length)
   {
      r = ring[k];
      if(st.ap[r] >= 0)
      {
         if(st.ap[r] == party)
         {
            own += st.ac[r] + st.am[r];
         }
         else
         {
            en += st.ac[r] + st.am[r];
         }
      }
      k++;
   }
   if((own < en && own < 300 || apw < fpw && st.ac[a] < 90) && !nearCapital && !capt)
   {
      if(X.wfsField == f)
      {
         if(X.wfsCount < 5)
         {
            X.wfs[f] = true;
         }
         else
         {
            v -= 5;
         }
      }
      else
      {
         X.wfs[f] = true;
      }
   }
   return v;
};
// The game's AI picks moves by sorting lists with Flash's built-in Array.sort, which is an unstable
// quicksort (pivot = first element). To pick the same move on ties, these lists are built exactly like
// the game builds them (same order, including the duplicate entries getPossibleMoves produces) and
// sorted with the same comparison rules; inside Flash, Array.sort is the same sort.
_global.hwaAIOrderMoves = function(a, b)
{
   if(a.p > b.p)
   {
      return -1;
   }
   if(a.p < b.p)
   {
      return 1;
   }
   return 0;
};
_global.hwaAIOrder = function(a, b)
{
   // orderArmies: profitability, then power
   if(a.p > b.p)
   {
      return -1;
   }
   if(a.p < b.p)
   {
      return 1;
   }
   if(a.pw > b.pw)
   {
      return -1;
   }
   if(a.pw < b.pw)
   {
      return 1;
   }
   return 0;
};
_global.hwaAIApply = function(st, q, s, t, X)
{
   var me = hwa.S.human;
   if(t < 0)
   {
      // the game "moves" an army that has nowhere to go: it loses its hex and drops out of the game
      st.ap[s] = -1;
      st.ac[s] = 0;
      st.am[s] = 0;
      st.mv[s] = 0;
      hwaUpdate(st);
      return undefined;
   }
   if(!X.log || st.ow[t] != me && st.ap[t] != me)
   {
      hwaApply(st,s,t,null);
      return undefined;
   }
   var e = {q:q,s:s,t:t,apw:st.ac[s] + st.am[s],dpw:st.ap[t] != me ? 0 : st.ac[t] + st.am[t],army:st.ap[t] == me};
   hwaApply(st,s,t,null);
   e.took = st.ap[t] == q || st.ow[t] == q;
   X.log.push(e);
};
_global.hwaAIMove = function(st, party, X)
{
   // the game's makeMove()/calcArmiesProfitability()/supportArmy(), list for list
   var S = hwa.S;
   var n = S.n;
   var list = new Array();
   var i = 0;
   var r;
   var k;
   var mvl;
   var m;
   // The sort needs the duplicates, but their scores are identical for a
   // given army. Reset the cache for each move as the board has changed.
   var scoredBy = new Array(n);
   var scores = new Array(n);
   X.tp = hwaPowers(st);
   while(i < n)
   {
      if(st.ap[i] == party && !st.mv[i])
      {
         r = hwaReach(st,i,true);
         mvl = new Array();
         k = 0;
         while(k < r.length)
         {
            var target = r[k];
            if(scoredBy[target] != i)
            {
               scoredBy[target] = i;
               X.wfs[target] = false;
               scores[target] = {f:target,p:hwaAIProf(st,party,target,i,X)};
            }
            mvl.push(scores[target]);
            k++;
         }
         mvl.sort(hwaAIOrderMoves);
         m = !mvl.length ? null : mvl[0];
         list.push({a:i,m:!m ? -1 : m.f,p:!m ? NaN : (S.cap[i] == party && X.turns > 5 ? m.p - 1000 : m.p),pw:st.ac[i] + st.am[i]});
      }
      i++;
   }
   if(!list.length)
   {
      return false;
   }
   list.sort(hwaAIOrder);
   var top = list[0];
   if(top.m < 0 || !X.wfs[top.m])
   {
      X.wfsField = -1;
      X.wfsCount = 0;
      hwaAIApply(st,party,top.a,top.m,X);
      return true;
   }
   if(top.m == X.wfsField)
   {
      X.wfsCount++;
   }
   else
   {
      X.wfsField = top.m;
      X.wfsCount = 0;
   }
   var f = top.m;
   var sup = new Array();
   var g;
   i = 0;
   while(i < n)
   {
      if(st.ap[i] == party && !st.mv[i] && i != top.a && S.cap[i] != party)
      {
         r = hwaReach(st,i,true);
         mvl = new Array();
         k = 0;
         while(k < r.length)
         {
            g = r[k];
            if(g != f && (st.ap[g] < 0 || st.ap[g] == party))
            {
               mvl.push({f:g,p:- hwaDist(g,f)});
            }
            k++;
         }
         mvl.sort(hwaAIOrderMoves);
         if(!mvl.length)
         {
            sup.push({a:i,m:-1,p:NaN,pw:st.ac[i] + st.am[i]});
         }
         else if(mvl[0].f != f)
         {
            sup.push({a:i,m:mvl[0].f,p:mvl[0].p,pw:st.ac[i] + st.am[i]});
         }
      }
      i++;
   }
   if(sup.length > 0)
   {
      sup.sort(hwaAIOrder);
      hwaAIApply(st,party,sup[0].a,sup[0].m,X);
   }
   else
   {
      hwaAIApply(st,party,top.a,top.m,X);
   }
   return true;
};
_global.hwaAIContext = function(B)
{
   var S = hwa.S;
   var X = {human:S.human,diff:_root.difficulty,turns:B.turns,wfs:new Array(S.n),wfsF:new Array(),wfsC:new Array()};
   var q = 0;
   while(q < S.P)
   {
      X.wfsF[q] = !B.hw_parties_wait_for_support_field[q] ? -1 : B.hw_parties_wait_for_support_field[q].hwa_i;
      X.wfsC[q] = !B.hw_parties_wait_for_support_count[q] ? 0 : B.hw_parties_wait_for_support_count[q];
      q++;
   }
   return X;
};
_global.hwaEnemyRound = function(st, X0)
{
   // play every enemy nation's next turn with the game's own AI
   var S = hwa.S;
   var me = S.human;
   var X = {human:X0.human,diff:X0.diff,turns:X0.turns,wfs:new Array(S.n),wfsF:X0.wfsF.slice(),wfsC:X0.wfsC.slice(),log:X0.log};
   var q = me + 1;
   var c = 0;
   var z;
   var di;
   var mp;
   var movable;
   var i;
   while(c < S.P - 1)
   {
      if(q >= S.P)
      {
         q = 0;
      }
      if(hwaArmyCount(st,q) > 0)
      {
         di = 0;
         z = 0;
         while(z < S.P)
         {
            if(st.ow[S.capF[z]] == z)
            {
               di++;
            }
            z++;
         }
         X.duel = di < 3;
         X.wfsField = X.wfsF[q];
         X.wfsCount = X.wfsC[q];
         mp = Math.min(5,hwaArmyCount(st,q));
         while(mp > 0)
         {
            X.peace = st.peace;
            movable = 0;
            i = 0;
            while(i < S.n)
            {
               if(st.ap[i] == q && !st.mv[i])
               {
                  movable++;
               }
               i++;
            }
            if(mp > movable)
            {
               mp = movable;
            }
            if(mp <= 0)
            {
               break;
            }
            hwaAIMove(st,q,X);
            mp--;
            if(st.ow[S.capF[me]] != me)
            {
               return undefined;
            }
         }
         X.wfsF[q] = X.wfsField;
         X.wfsC[q] = X.wfsCount;
         hwaEndTurn(st,q);
      }
      q++;
      c++;
   }
};
_global.hwaPoolAdd = function(J, st)
{
   // keep the best few complete plans for the enemy-reply check
   var R = HWA_W.rerank;
   if(J.pool.length < R)
   {
      J.pool.push(st);
      return undefined;
   }
   var w = 0;
   var i = 1;
   while(i < J.pool.length)
   {
      if(J.pool[i].score < J.pool[w].score)
      {
         w = i;
      }
      i++;
   }
   if(st.score > J.pool[w].score)
   {
      J.pool[w] = st;
   }
};
_global.hwaGreedyTurn = function(st, me)
{
   // a quick version of your next turn: repeatedly play the move the cheap estimate likes best
   var S = hwa.S;
   var left = Math.min(HWA_W.ply2Moves,hwaArmyCount(st,me));
   var best;
   var bs;
   var bt;
   var v;
   var i;
   var r;
   var k;
   while(left > 0)
   {
      best = -1;
      bs = 0;
      bt = -1;
      i = 0;
      while(i < S.n)
      {
         if(st.ap[i] == me && !st.mv[i])
         {
            r = hwaReach(st,i);
            k = 0;
            while(k < r.length)
            {
               v = hwaQuick(st,i,r[k]);
               if(v > bs)
               {
                  bs = v;
                  best = i;
                  bt = r[k];
               }
               k++;
            }
         }
         i++;
      }
      if(best < 0)
      {
         break;
      }
      hwaApply(st,best,bt,null);
      left--;
   }
};
_global.hwaRerank = function(J, st)
{
   var s2 = hwaClone(st);
   hwaEndTurn(s2,hwa.S.human);
   J.X.log = new Array();
   hwaEnemyRound(s2,J.X);
   if(HWA_W.ply2 && s2.ow[hwa.S.capF[hwa.S.human]] == hwa.S.human)
   {
      var log = J.X.log;
      J.X.log = null;
      hwaGreedyTurn(s2,hwa.S.human);
      J.X.log = log;
   }
   st.pred = J.X.log;
   J.X.log = null;
   st.det2 = {danger:new Array(),capital:false};
   st.score2 = hwaEvalCore(s2,st.det2,!hwa.aggr ? HWA_W.threat2 : HWA_W.aggThreat2,!hwa.aggr ? HWA_W.opp2 : HWA_W.aggOpp2) + HWA_W.mix * st.score;
   st.capLost = s2.ow[hwa.S.capF[hwa.S.human]] != hwa.S.human;
};
_global.hwaPickReranked = function(J)
{
   var b = -1;
   var i = 0;
   while(i < J.ri)
   {
      if(b < 0 || J.pool[i].score2 > J.pool[b].score2)
      {
         b = i;
      }
      i++;
   }
   if(b >= 0)
   {
      J.best = J.pool[b];
   }
};
_global.hwaStartSearch = function(B)
{
   hwaBuildStatic(B);
   var me = hwa.S.human;
   var root = hwaRootState(B);
   hwaPrepare(root,me);
   root.score = hwaEval(root,null);
   hwa.job = {beams:new Array(root),next:new Array(),bi:0,depth:0,best:root,root:root,done:false,seen:new Object(),t0:getTimer(),pool:new Array(root),stage:0,ri:0,X:hwaAIContext(B),cut:false};
   hwa.thinking = true;
   hwa.plan = new Array();
};
_global.hwaCanSign = function(st, me)
{
   // updateBoard tests troops plus *average* morale, not total power.
   // Only needed with 3+ capitals, so the two-province exception cannot apply.
   var S = hwa.S;
   var troops = new Array(0,0,0,0);
   var morale = new Array(0,0,0,0);
   var armies = new Array(0,0,0,0);
   var i = 0;
   var q;
   while(i < S.n)
   {
      q = st.ap[i];
      if(q >= 0)
      {
         troops[q] += st.ac[i];
         morale[q] += st.am[i];
         armies[q]++;
      }
      i++;
   }
   q = 0;
   while(q < S.P)
   {
      troops[q] += !armies[q] ? 10 : Math.floor(morale[q] / armies[q]);
      q++;
   }
   q = 0;
   while(q < S.P)
   {
      if(q != me && st.ow[S.capF[q]] == q && troops[me] < 0.6 * troops[q])
      {
         return false;
      }
      q++;
   }
   return true;
};
_global.hwaStep = function()
{
   // one unit of work: expand one state of the current beam
   var J = hwa.job;
   var S = hwa.S;
   var me = S.human;
   if(J.stage == 1)
   {
      // stage 2: replay the enemies' turn for each top plan
      if(J.ri < J.pool.length)
      {
         hwaRerank(J,J.pool[J.ri]);
         J.ri++;
         return undefined;
      }
      hwaPickReranked(J);
      J.done = true;
      return undefined;
   }
   if(J.bi >= J.beams.length)
   {
      J.next.sort(hwaByScore);
      J.beams = J.next.slice(0,HWA_W.beam);
      J.next = new Array();
      J.bi = 0;
      J.depth++;
      if(!J.beams.length)
      {
         J.stage = HWA_W.rerank <= 0 ? 2 : 1;
         J.done = J.stage == 2;
      }
      return undefined;
   }
   var st = J.beams[J.bi];
   J.bi++;
   if(st.left <= 0 || st.win)
   {
      return undefined;
   }
   var cands = new Array();
   var i = 0;
   var n = S.n;
   var r;
   var k;
   while(i < n)
   {
      if(st.ap[i] == me && !st.mv[i])
      {
         r = hwaReach(st,i);
         k = 0;
         while(k < r.length)
         {
            cands.push({s:i,t:r[k],q:hwaQuick(st,i,r[k])});
            k++;
         }
      }
      i++;
   }
   cands.sort(hwaByQ);
   // the top candidates overall, plus each army's own best idea
   var pick = new Array();
   var armyDone = new Object();
   var c = 0;
   while(c < cands.length && pick.length < HWA_W.maxcand)
   {
      if(c < HWA_W.cand || !armyDone[cands[c].s])
      {
         pick.push(cands[c]);
         armyDone[cands[c].s] = true;
      }
      c++;
   }
   if(hwa.aggr && hwa.target >= 0)
   {
      var tcf = S.capF[hwa.target];
      var extra = 0;
      c = 0;
      while(c < cands.length && extra < 6)
      {
         if(cands[c].t == tcf || st.ap[cands[c].t] == hwa.target)
         {
            var dup = false;
            var z = 0;
            while(z < pick.length)
            {
               if(pick[z] == cands[c])
               {
                  dup = true;
               }
               z++;
            }
            if(!dup)
            {
               pick.push(cands[c]);
               extra++;
            }
         }
         c++;
      }
   }
   if(st.speech)
   {
      pick.push({s:-1,t:-1,code:-1});
   }
   if(st.pact && st.peace < 0)
   {
      var alive = 0;
      var q2 = 0;
      while(q2 < S.P)
      {
         if(st.ow[S.capF[q2]] == q2)
         {
            alive++;
         }
         q2++;
      }
      // Only a board update (a move, not a speech) changes pact eligibility.
      if(alive >= 3 && st.moves.length && st.moves[st.moves.length - 1] >= 0)
      {
         st.canSign = hwaCanSign(st,me);
      }
      q2 = 0;
      while(alive >= 3 && st.canSign && q2 < S.P)
      {
         if(q2 != me && st.ow[S.capF[q2]] == q2 && hwaArmyCount(st,q2) > 0)
         {
            pick.push({s:-1,t:-1,code:-10 - q2});
         }
         q2++;
      }
   }
   var ch;
   var key;
   c = 0;
   while(c < pick.length)
   {
      ch = hwaClone(st);
      if(pick[c].code < 0)
      {
         hwaApplySpecial(ch,pick[c].code,null);
      }
      else
      {
         hwaApply(ch,pick[c].s,pick[c].t,null);
      }
      key = hwaKey(ch);
      if(!J.seen[key])
      {
         J.seen[key] = true;
         ch.score = hwaEval(ch,null);
         J.next.push(ch);
         if(ch.score > J.best.score)
         {
            J.best = ch;
         }
         hwaPoolAdd(J,ch);
      }
      c++;
   }
};
_global.hwaFinish = function()
{
   var J = hwa.job;
   var best = J.best;
   var st = hwaClone(J.root);
   hwa.plan = new Array();
   var i = 0;
   var mv;
   var d;
   while(i < best.moves.length)
   {
      mv = best.moves[i];
      if(mv < 0)
      {
         d = {kind:"special",notes:new Array(),s:-1,t:-1,code:mv};
         hwaApplySpecial(st,mv,d);
      }
      else
      {
         d = {kind:"move",notes:new Array(),s:Math.floor(mv / 1000),t:mv % 1000,code:mv};
         d.count = st.ac[d.s];
         hwaApply(st,d.s,d.t,d);
      }
      hwa.plan.push(d);
      i++;
   }
   hwa.endEarly = !best.win && best.left > 0 && (!J.cut || !hwa.plan.length);
   hwa.det1 = {danger:new Array(),capital:false};
   hwaRefreshPosition(J.root);
   hwa.planScore = hwaEval(best,hwa.det1);
   hwa.winning = best.win;
   hwa.predict = !best.pred || best.win ? null : best.pred;
   hwa.capLost = !!best.capLost;
   hwa.danger = new Array();
   if(hwa.predict)
   {
      i = 0;
      while(i < hwa.predict.length)
      {
         if(hwa.predict[i].took)
         {
            hwa.danger.push(hwa.predict[i].t);
         }
         i++;
      }
   }
   hwa.depth = J.depth;
   hwa.thinkTime = getTimer() - J.t0;
   // confidence: how much the strongest alternative plans agree with each step (weighted by how close they score)
   var useS2 = J.ri > 0;
   var bs = !useS2 ? best.score : best.score2;
   var cn = !useS2 ? J.pool.length : J.ri;
   var wsum = 0;
   var wts = new Array();
   var k = 0;
   var sc;
   while(k < cn)
   {
      sc = !useS2 ? J.pool[k].score : J.pool[k].score2;
      wts[k] = Math.exp(Math.max(-30,(sc - bs) / HWA_W.confT));
      wsum += wts[k];
      k++;
   }
   i = 0;
   var agree;
   var z;
   while(i < hwa.plan.length)
   {
      mv = hwa.plan[i].code;
      agree = 0;
      k = 0;
      while(k < cn)
      {
         z = 0;
         while(z < J.pool[k].moves.length)
         {
            if(J.pool[k].moves[z] == mv)
            {
               agree += wts[k];
               break;
            }
            z++;
         }
         k++;
      }
      hwa.plan[i].conf = wsum <= 0 ? 100 : Math.round(100 * agree / wsum);
      i++;
   }
   // automatic speed: shrink the search if it was slow, grow it if there was time to spare
   if(HWA_W.autoSpeed)
   {
      if(J.cut || hwa.thinkTime > HWA_SLOW)
      {
         hwaSetLevel(hwa.level - 1);
      }
      else if(hwa.thinkTime < HWA_FAST)
      {
         hwaSetLevel(hwa.level + 1);
      }
   }
   hwaStatsPlan(J,best);
   hwa.thinking = false;
   hwa.job = null;
};
_global.hwaRefreshPosition = function(st)
{
   hwa.det0 = {danger:new Array(),capital:false};
   hwa.rootScore = hwaEval(st,hwa.det0);
   hwa.tgtInfo = null;
   if(hwa.aggr && hwa.target >= 0 && st.ow[hwa.S.capF[hwa.target]] == hwa.target && st.peace != hwa.target)
   {
      hwa.tgtInfo = {def:0,att:0,reach:0,chips:0};
      hwa.tgtInfo.now = hwaSiege(st,hwa.S.human,hwa.target,hwa.tgtInfo);
      hwa.tgtInfo.dist = 40;
      var ti = 0;
      while(ti < hwa.S.n)
      {
         if(st.ap[ti] == hwa.S.human && hwa.dTgt[ti] < hwa.tgtInfo.dist)
         {
            hwa.tgtInfo.dist = hwa.dTgt[ti];
         }
         ti++;
      }
   }
};
_global.hwaSnapshotPrediction = function(B)
{
   // your turn just ended (units spawned): replay the enemies' round from the moves you made
   if(!hwa.S || hwa.S.board != B)
   {
      hwaBuildStatic(B);
   }
   var st = hwaRootState(B);
   hwa.predStart = hwaClone(st);
   hwaEnemyRound(st,hwaAIContext(B));
   hwa.predNext = st;
   hwa.predBoard = B;
};
_global.hwaCheckPrediction = function(B)
{
   // compare the predicted board with the real one, counting only armies the enemy round changed
   // (moved, fought, merged or spawned): the share of those that were predicted exactly
   var P = hwa.predNext;
   var O = hwa.predStart;
   hwa.predNext = null;
   if(!P || hwa.predBoard != B || !hwa.S || hwa.S.board != B)
   {
      return undefined;
   }
   var A = hwaRootState(B);
   var tot = 0;
   var ok = 0;
   var i = 0;
   while(i < hwa.S.n)
   {
      if((A.ap[i] >= 0 || P.ap[i] >= 0) && (A.ap[i] != O.ap[i] || A.ac[i] != O.ac[i] || P.ap[i] != O.ap[i] || P.ac[i] != O.ac[i]))
      {
         tot++;
         if(A.ap[i] == P.ap[i] && A.ac[i] == P.ac[i])
         {
            ok++;
         }
      }
      i++;
   }
   if(tot && hwa.ms && hwa.ms.board == B)
   {
      hwa.ms.predOk += ok;
      hwa.ms.predTot += tot;
   }
   if(tot)
   {
      hwa.predAcc = hwa.predN != 0 ? 0.6 * hwa.predAcc + 0.4 * (ok / tot) : ok / tot;
      hwa.predN++;
   }
};
_global.hwaBoard = function()
{
   var B = _root.game_board;
   if(!B || B.hw_init || B.human == undefined || !B.hw_parties_armies)
   {
      return null;
   }
   return B;
};
_global.hwaMyTurn = function(B)
{
   return B && B.turn_party == B.human && B.hw_parties_control[B.human] == "human" && B.move_points > 0 && B.win == undefined && B.hw_parties_status[B.human] != 0 && !(hwa.ms && hwa.ms.over && hwa.ms.board == B);
};
_global.hwaDoPlanStep = function(B)
{
   if(!hwaMyTurn(B) || hwa.sumVis || B._parent.wnd || hwa.thinking || !hwa.plan.length || !hwa.S || hwa.S.board != B || !getMovableArmies(B.human,B).length)
   {
      return false;
   }
   var d = hwa.plan[0];
   if(d.code < 0)
   {
      if(d.code == -1 && !B.hw_parties_speech_given[B.human])
      {
         addMoraleForAll(50,B.human,B);
         B.hw_parties_speech_given[B.human] = true;
         B._parent.give_speech.inactive(true);
         playSound("s_blop",100,"other");
      }
      else if(d.code <= -10 && !B.hw_pact_signed)
      {
         if(signPact(- d.code - 10,B))
         {
            B.hw_pact_signed = true;
            B._parent.sign_pact.inactive(true);
            playSound("s_blop",100,"other");
         }
         else
         {
            hwa.sig = "";
            return false;
         }
      }
      else
      {
         hwa.sig = "";
         return false;
      }
      hwa.plan.shift();
      hwa.keepPlan = true;
      if(hwa.ms)
      {
         hwa.ms.keySteps++;
      }
      return true;
   }
   var sf = hwa.S.fld[d.s];
   var tf = hwa.S.fld[d.t];
   var a = sf.army;
   var ok = false;
   if(a && a.party == B.human && !a.moved && a.remove_time < 0)
   {
      var legal = getPossibleMoves(sf,true,false);
      var i = 0;
      while(i < legal.length)
      {
         if(legal[i] == tf)
         {
            ok = true;
         }
         i++;
      }
   }
   if(!ok)
   {
      hwa.sig = "";
      return false;
   }
   playSound("s_blop",100,"other");
   moveArmy(a,tf);
   B.selected_army = null;
   selectFields(getMovableArmies(B.turn_party,B),B);
   B.move_points--;
   hwa.plan.shift();
   hwa.keepPlan = true;
   if(hwa.ms)
   {
      hwa.ms.keySteps++;
   }
   return true;
};
_global.hwaPt = function(B, f)
{
   var p = {x:f._x,y:f._y};
   B.localToGlobal(p);
   _root.globalToLocal(p);
   return p;
};
_global.hwaCircle = function(mc, x, y, r)
{
   mc.moveTo(x + r,y);
   var i = 1;
   var ang;
   while(i <= 20)
   {
      ang = i / 20 * 3.141592653589793 * 2;
      mc.lineTo(x + Math.cos(ang) * r,y + Math.sin(ang) * r);
      i++;
   }
};
_global.hwaDraw = function(B)
{
   // arrows for the next 3 steps (gold = next, white = later) and a crosshair on the aggressive-mode target
   var o = _root.createEmptyMovieClip("hwa_overlay",1048000);
   if(!hwa.show || !B || !hwaMyTurn(B) || hwa.thinking || !hwa.S || hwa.S.board != B)
   {
      return undefined;
   }
   var i = 0;
   var p;
   if(hwa.aggr && hwa.tgtInfo)
   {
      p = hwaPt(B,hwa.S.fld[hwa.S.capF[hwa.target]]);
      o.lineStyle(3,16750899,100);
      hwaCircle(o,p.x,p.y,24);
      o.lineStyle(2,16750899,70);
      hwaCircle(o,p.x,p.y,30);
      o.moveTo(p.x - 34,p.y);
      o.lineTo(p.x - 24,p.y);
      o.moveTo(p.x + 24,p.y);
      o.lineTo(p.x + 34,p.y);
      o.moveTo(p.x,p.y - 34);
      o.lineTo(p.x,p.y - 24);
      o.moveTo(p.x,p.y + 24);
      o.lineTo(p.x,p.y + 34);
   }
   // Show direct losses from the simulated reply only, never the heuristic
   // threat estimate used when time runs out before the first replay.
   if(hwa.replies && hwa.predict)
   {
      while(i < hwa.danger.length)
      {
         p = hwaPt(B,hwa.S.fld[hwa.danger[i]]);
         o.lineStyle(5,0,75);
         hwaCircle(o,p.x,p.y,18);
         o.lineStyle(3,16740464,100);
         hwaCircle(o,p.x,p.y,18);
         i++;
      }
   }
   i = Math.min(3,hwa.plan.length) - 1;
   var d;
   var a;
   var b;
   var dx;
   var dy;
   var len;
   var ux;
   var uy;
   var sx;
   var sy;
   var ex;
   var ey;
   var col;
   var w;
   var tf;
   while(i >= 0)
   {
      d = hwa.plan[i];
      if(d.code < 0)
      {
         i--;
         continue;
      }
      a = hwaPt(B,hwa.S.fld[d.s]);
      b = hwaPt(B,hwa.S.fld[d.t]);
      dx = b.x - a.x;
      dy = b.y - a.y;
      len = Math.sqrt(dx * dx + dy * dy);
      if(len < 1)
      {
         len = 1;
      }
      ux = dx / len;
      uy = dy / len;
      sx = a.x + ux * 8;
      sy = a.y + uy * 8;
      ex = b.x - ux * 6;
      ey = b.y - uy * 6;
      col = i != 0 ? 16777215 : 16766720;
      w = i != 0 ? 3 : 5;
      o.lineStyle(w + 3,0,45);
      o.moveTo(sx,sy);
      o.lineTo(ex,ey);
      o.moveTo(ex,ey);
      o.lineTo(ex - ux * 13 - uy * 8,ey - uy * 13 + ux * 8);
      o.moveTo(ex,ey);
      o.lineTo(ex - ux * 13 + uy * 8,ey - uy * 13 - ux * 8);
      o.lineStyle(w,col,100);
      o.moveTo(sx,sy);
      o.lineTo(ex,ey);
      o.moveTo(ex,ey);
      o.lineTo(ex - ux * 13 - uy * 8,ey - uy * 13 + ux * 8);
      o.moveTo(ex,ey);
      o.lineTo(ex - ux * 13 + uy * 8,ey - uy * 13 - ux * 8);
      o.createTextField("n" + i,10 + i,(sx + ex) / 2 - 12,(sy + ey) / 2 - 11,24,22);
      tf = o["n" + i];
      tf.selectable = false;
      tf.html = true;
      tf.background = true;
      tf.backgroundColor = 0;
      tf.htmlText = "<p align=\'center\'><font face=\'_sans\' size=\'13\' color=\'" + (i != 0 ? "#FFFFFF" : "#FFD700") + "\'><b>" + (i + 1) + "</b></font></p>";
      i--;
   }
};
_global.hwaStrip = function(str)
{
   // drop html tags so notes can be shown as plain short text
   var out = "";
   var inTag = false;
   var i = 0;
   var ch;
   while(i < str.length)
   {
      ch = str.charAt(i);
      if(ch == "<")
      {
         inTag = true;
      }
      else if(ch == ">")
      {
         inTag = false;
      }
      else if(!inTag)
      {
         out += ch;
      }
      i++;
   }
   return out;
};
_global.hwaConfColor = function(c)
{
   if(c >= 80)
   {
      return "#8FBF8F";
   }
   if(c >= 55)
   {
      return "#C8B070";
   }
   return "#C88070";
};
_global.hwaRender = function(B)
{
   var tf = _root.hwa_panel.txt;
   var s = "<font face=\'_sans\' size=\'12\' color=\'#DDDDDD\'>";
   s += "<font size=\'13\' color=\'#F2D27A\'><b>Hex Helper</b></font>";
   if(!B)
   {
      s += "\n<font color=\'#AAAAAA\'>Start a game to get advice.</font>";
   }
   else if(!hwaMyTurn(B))
   {
      s += "\n<font color=\'#AAAAAA\'>Waiting for your turn...</font>";
   }
   else if(hwa.thinking)
   {
      s += "\n<font color=\'#AAAAAA\'>Thinking... " + (hwa.job.stage != 0 ? "replaying enemy replies " + hwa.job.ri + "/" + hwa.job.pool.length : "planning " + (hwa.job.depth + 1) + " move" + (hwa.job.depth != 0 ? "s" : "") + " ahead") + "</font>";
   }
   else
   {
      s += "  <font color=\'#AAAAAA\'>turn " + B.turns + " · " + B.move_points + " move" + (B.move_points != 1 ? "s" : "") + " left" + (!hwa.auto ? "" : " · auto") + "</font>\n";
      if(hwa.aggr)
      {
         if(hwa.tgtInfo)
         {
            var T = hwa.tgtInfo;
            s += "<font color=\'#E8A060\'>Target: " + hwa.S.names[hwa.target] + " - ";
            if(T.now >= 1)
            {
               s += "can take " + hwa.S.fld[hwa.S.capF[hwa.target]].town_name + " now";
            }
            else if(T.att)
            {
               s += T.att + " in range (" + T.reach + " vs " + T.def + ")";
            }
            else
            {
               s += T.dist + " hexes away";
            }
            s += "</font>\n";
         }
         else
         {
            s += "<font color=\'#E8A060\'>No active target</font>\n";
         }
      }
      if(hwa.det0.capital)
      {
         s += "<font color=\'#FF7070\'>Capital exposed if you pass</font>\n";
      }
      var i = 0;
      var d;
      var notes;
      var j;
      var shownSteps = Math.min(3,hwa.plan.length);
      while(i < shownSteps)
      {
         d = hwa.plan[i];
         notes = "";
         j = 0;
         while(j < d.notes.length && j < 2)
         {
            notes += (j != 0 ? ", " : "") + hwaStrip(d.notes[j]);
            j++;
         }
         if(d.code < 0)
         {
            s += "<font color=\'" + (i != 0 ? "#DDDDDD" : "#F2D27A") + "\'>" + (i + 1) + "  " + (d.code != -1 ? "Sign a pact with " + hwa.S.names[- d.code - 10] : "Give a speech") + "</font>";
         }
         else
         {
            s += "<font color=\'" + (i != 0 ? "#DDDDDD" : "#F2D27A") + "\'>" + (i + 1) + "  " + hwaFieldName(hwa.S.fld[d.s]) + " " + d.count + " &gt; " + hwaFieldName(hwa.S.fld[d.t]) + "</font>";
         }
         s += " <font size=\'11\' color=\'" + hwaConfColor(d.conf) + "\'>" + d.conf + "%</font>";
         s += "<font size=\'11\' color=\'#B5B5B5\'>  " + (!notes.length ? d.kind : notes) + "</font>\n";
         i++;
      }
      if(hwa.plan.length > shownSteps)
      {
         s += "<font size=\'11\' color=\'#AAAAAA\'>+" + (hwa.plan.length - shownSteps) + " more after these</font>\n";
      }
      else if(hwa.endEarly)
      {
         s += "<font color=\'#9FC4E8\'>" + (!hwa.plan.length ? "E" : "then e") + "nd turn</font>\n";
      }
      if(hwa.winning)
      {
         s += "<font color='#8FDF8F'><b>This plan wins the game.</b></font>\n";
      }
      else if(hwa.predict)
      {
         var e = null;
         var hits = 0;
         i = 0;
         while(i < hwa.predict.length)
         {
            if(hwa.predict[i].took)
            {
               hits++;
               if(!e)
               {
                  e = hwa.predict[i];
               }
            }
            i++;
         }
         s += "<font size=\'11\' color=\'#B5B5B5\'>Replies" + (!hwa.predN ? "" : " <font color=\'" + hwaConfColor(Math.round(hwa.predAcc * 100)) + "\'>" + Math.round(hwa.predAcc * 100) + "%</font>") + ": ";
         if(hwa.capLost)
         {
            s += "<font color=\'#FF7070\'>your capital falls</font>";
         }
         else if(!e)
         {
            s += "nothing lost";
         }
         else
         {
            s += hwa.S.names[e.q] + (!e.army ? " takes " : " beats you at ") + hwaFieldName(hwa.S.fld[e.t]) + (hits <= 1 ? "" : " (+" + (hits - 1) + " more)");
         }
         s += "</font>\n";
      }
      s += "<font size=\'11\' color=\'#AAAAAA\'>income " + hwa.det0.inc + " &gt; " + hwa.det1.inc + " · power " + hwa.det0.power + " &gt; " + hwa.det1.power + " · " + Math.round(hwa.thinkTime / 100) / 10 + "s</font>";
   }
   s += "</font>";
   tf.htmlText = s;
   var btn = _root.hwa_panel.mode;
   btn.txt.htmlText = "<font face=\'_sans\' size=\'11\' color=\'#BBBBBB\'>mode: " + (!hwa.aggr ? "normal" : "aggressive") + "</font>";
   btn.bg.clear();
   btn.bg.lineStyle(1,5592405,100);
   btn.bg.beginFill(2236962,100);
   btn.bg.moveTo(0,0);
   btn.bg.lineTo(btn.txt._width + 8,0);
   btn.bg.lineTo(btn.txt._width + 8,btn.txt._height + 4);
   btn.bg.lineTo(0,btn.txt._height + 4);
   btn.bg.lineTo(0,0);
   btn.bg.endFill();
   btn._x = 6;
   btn._y = tf._height + 6;
   var keys = _root.hwa_panel.keys;
   keys.htmlText = "<font face=\'_sans\' size=\'10\' color=\'#AAAAAA\'>N next · A auto · E end · M mode · <font color='" + (!hwa.replies ? "#AAAAAA" : "#FF7070") + "'>R losses</font> · S stats · H hide</font>";
   keys._x = btn._x + btn._width + 8;
   keys._y = btn._y + 2;
   var w = Math.max(tf._width,keys._x + keys._width) + 10;
   var h = btn._y + btn._height + 5;
   var bg = _root.hwa_panel.bg;
   bg.clear();
   bg.lineStyle(1,6710886,80);
   bg.beginFill(0,93);
   bg.moveTo(0,0);
   bg.lineTo(w,0);
   bg.lineTo(w,h);
   bg.lineTo(0,h);
   bg.lineTo(0,0);
   bg.endFill();
   // Keep the controls on-screen when the next plan grows wider or taller.
   var panel = _root.hwa_panel;
   panel._x = Math.max(0,Math.min(panel._x,800 - w));
   panel._y = Math.max(0,Math.min(panel._y,600 - h));
};
_global.hwaToggleMode = function()
{
   hwa.aggr = !hwa.aggr;
   hwa.selKey = null;
   hwa.plan = new Array();
   hwa.tgtInfo = null;
   hwa.predict = null;
   hwa.winning = false;
   hwa.endEarly = false;
   hwa.target = -1;
   hwa.sig = "";
   hwa.keepPlan = false;
   hwa.auto = false;
   var B = hwaBoard();
   hwaRender(B);
   hwaDraw(B);
};
_global.hwaHover = function(B)
{
   // with an army selected, preview what each destination is worth
   var tip = _root.hwa_tip;
   tip._visible = false;
   if(!hwa.show || hwa.sumVis || !B || B._parent.wnd || !hwaMyTurn(B) || !B.selected_army || hwa.thinking || !hwa.S || hwa.S.board != B)
   {
      return undefined;
   }
   var sel = B.selected_army;
   var i;
   var d;
   if(hwa.selKey != sel + "|" + hwa.sig)
   {
      hwa.selKey = sel + "|" + hwa.sig;
      hwa.selMoves = new Array();
      var root = hwaRootState(B);
      var base = hwaEval(root,null);
      var s = sel.field.hwa_i;
      var r = hwaReach(root,s);
      var ch;
      i = 0;
      while(i < r.length)
      {
         ch = hwaClone(root);
         d = {kind:"move",notes:new Array(),f:hwa.S.fld[r[i]]};
         hwaApply(ch,s,r[i],d);
         d.score = Math.round(hwaEval(ch,null) - base);
         hwa.selMoves.push(d);
         i++;
      }
      hwa.selMoves.sort(hwaByScore);
   }
   i = 0;
   while(i < hwa.selMoves.length)
   {
      d = hwa.selMoves[i];
      if(d.f.over)
      {
         tip.txt.htmlText = "<font face=\'_sans\' size=\'12\' color=\'#FFFFFF\'><b>" + d.kind.toUpperCase() + "</b>  <font color=\'" + (d.score < 0 ? "#FF6666" : "#66FF66") + "\'>" + (d.score < 0 ? "" : "+") + d.score + "</font> <font color=\'#B5B5B5\'>(#" + (i + 1) + " of " + hwa.selMoves.length + " for this army)</font>" + (!d.notes.length ? "" : "\n" + d.notes.join("\n")) + "</font>";
         tip.bg.clear();
         tip.bg.beginFill(0,85);
         tip.bg.lineStyle(1,16777215,60);
         tip.bg.moveTo(0,0);
         tip.bg.lineTo(tip.txt._width + 8,0);
         tip.bg.lineTo(tip.txt._width + 8,tip.txt._height + 4);
         tip.bg.lineTo(0,tip.txt._height + 4);
         tip.bg.lineTo(0,0);
         tip.bg.endFill();
         tip._x = Math.min(_root._xmouse + 18,790 - tip._width);
         tip._y = Math.min(_root._ymouse + 18,590 - tip._height);
         tip._visible = true;
         return undefined;
      }
      i++;
   }
};
_global.hwaMakeBox = function(name, depth)
{
   var mc = _root.createEmptyMovieClip(name,depth);
   mc.createEmptyMovieClip("bg",1);
   mc.createTextField("txt",2,6,4,10,10);
   mc.txt.autoSize = "left";
   mc.txt.html = true;
   mc.txt.multiline = true;
   mc.txt.wordWrap = false;
   mc.txt.selectable = false;
   return mc;
};
_global.hwaTick = function()
{
   // the game sets board.win only when a match ends; clear any leftover value while a new map is set up
   if(_root.game_board.hw_init)
   {
      hwa.newMatch = true;
      _root.game_board.win = undefined;
   }
   var B = hwaBoard();
   hwaStatsTick(B);
   var my = hwaMyTurn(B);
   if(B && B.turn_party == B.human && B.win == undefined)
   {
      if(hwa.predNext)
      {
         hwaCheckPrediction(B);
      }
      hwa.awaitSnap = true;
   }
   else if(B && hwa.awaitSnap && B.win == undefined && B.hw_parties_status[B.human] != 0)
   {
      hwa.awaitSnap = false;
      hwaSnapshotPrediction(B);
      hwaStatsTurnEnd(B);
   }
   var sig = "none";
   if(my)
   {
      sig = B.turn_party + "|" + B.move_points + "|" + B.turns + "|" + B.hw_lAID + "|" + B.hw_parties_total_power.join(",") + "|" + B.hw_peace + "|" + B.hw_parties_speech_given[B.human] + B.hw_pact_signed;
   }
   else if(B)
   {
      sig = "wait";
   }
   if(sig != hwa.sig)
   {
      hwa.sig = sig;
      if(my)
      {
         if(hwa.keepPlan && hwa.S && hwa.S.board == B)
         {
            // we just played a step of our own plan; the rest of it is still valid
            hwa.keepPlan = false;
            if(!hwa.plan.length && !hwa.endEarly)
            {
               hwaStartSearch(B);
            }
            else
            {
               hwaRefreshPosition(hwaRootState(B));
            }
         }
         else
         {
            hwa.keepPlan = false;
            hwaStartSearch(B);
         }
      }
      else
      {
         hwa.job = null;
         hwa.thinking = false;
         hwa.plan = new Array();
         hwa.danger = new Array();
         hwa.keepPlan = false;
      }
      hwaRender(B);
      hwaDraw(B);
   }
   if(hwa.job)
   {
      var t0 = getTimer();
      while(!hwa.job.done && getTimer() - t0 < 28)
      {
         hwaStep();
         if(hwa.job.stage == 0 && getTimer() - hwa.job.t0 > HWA_TIME * 0.6)
         {
            hwa.job.cut = true;
            hwa.job.stage = 1;
         }
         else if(hwa.job.stage == 1 && getTimer() - hwa.job.t0 > HWA_TIME)
         {
            hwa.job.cut = true;
            hwaPickReranked(hwa.job);
            hwa.job.done = true;
         }
      }
      if(hwa.job.done)
      {
         hwaFinish();
         hwaDraw(B);
      }
      hwaRender(B);
   }
   var visible = hwa.show && !hwa.sumVis && B != null && !B._parent.wnd && !hwa.ms.over;
   _root.hwa_panel._visible = visible;
   _root.hwa_overlay._visible = visible;
   hwaHover(B);
   if(hwa.auto)
   {
      if(my && !hwa.sumVis && !B._parent.wnd)
      {
         if(!hwa.thinking && --hwa.autoWait <= 0)
         {
            hwa.autoWait = 15;
            if(hwa.plan.length)
            {
               if(!hwaDoPlanStep(B))
               {
                  hwa.auto = false;
               }
            }
            else if(hwa.endEarly)
            {
               B.move_points = 0;
               hwa.auto = false;
            }
         }
      }
      else
      {
         hwa.auto = false;
         hwaRender(B);
      }
   }
};
// ======================= match summary =======================
// Every real move goes through the game's moveArmy: yours, the enemy AI's and plan steps played with
// N/A (the search never calls it, it works on its own model). hwaStatsMove wraps it and logs what each
// move did. Snapshots at the start and end of each of your turns record every nation's power, and each
// of your turns is graded against Hex Helper's plan with the planner's own yardstick: the score after
// replaying the enemies' reply. When the match ends the panel expands into a three-page summary.
// Playstyle thresholds (shares of your moves etc.), calibrated with test/arena.js SUMMARY=1
// against Hex Helper's own play on Hard (~84% wins), so a label means "unusual even for a strong player"
_global.HWA_STYLE = {aggr:0.3,calm:0.1,expand:0.5,merge:0.25,sea:0.08,blitz:7,defN:10,defHeld:0.7,kd:1.6,focus:0.7,focusN:8,gapOk:2,gapHuge:100000};
_global.hwaStatsInstall = function()
{
   if(!_global.hwaRawMove)
   {
      _global.hwaRawMove = moveArmy;
      _global.moveArmy = hwaStatsMove;
   }
};
_global.hwaStatsReset = function(B)
{
   // Keep the player's mode and speed level, but no plan or prediction
   // from the previous match may affect this one.
   hwa.auto = false;
   hwa.sig = "";
   hwa.keepPlan = false;
   hwa.target = -1;
   hwa.selKey = null;
   hwa.predN = 0;
   hwa.predAcc = 0;
   hwa.predNext = null;
   hwa.predStart = null;
   hwa.predBoard = null;
   hwa.awaitSnap = false;
   hwa.newMatch = false;
   hwa.sumPage = 0;
   hwa.sumA = null;
   hwa.S = null;
   var P = B.hw_parties_count;
   var M = {board:B,human:B.human,P:P,names:B.hw_parties_names,cols:B.hw_parties_colors,capF:B.hw_parties_capitals[B.human],seed:B._parent.seed,diff:_root.difficulty,t0:getTimer(),tEnd:0,myTime:0,snaps:new Array(),ends:new Array(),ev:new Array(),tr:new Array(),cur:null,lastT:-1,speechT:0,pactT:0,pactWith:-1,brokeT:0,brokeBy:-1,thinkSum:0,thinkN:0,keySteps:0,predOk:0,predTot:0,over:false,result:"",endT:0,endBy:-1,saved:false,A:null,career:null,elimT:new Array(P),elimBy:new Array(P)};
   var q = 0;
   while(q < P)
   {
      M.elimT[q] = 0;
      M.elimBy[q] = -1;
      q++;
   }
   hwa.ms = M;
   return M;
};
_global.hwaStatsSnap = function(B)
{
   // every nation's power (troops + morale), troops, armies, towns, ports, land and income right now
   var M = hwa.ms;
   var s = {t:B.turns,ei:M.ev.length,pw:new Array(),tr:new Array(),ar:new Array(),tw:new Array(),po:new Array(),la:new Array(),inc:new Array()};
   var q = 0;
   var k;
   var c;
   var T;
   while(q < M.P)
   {
      s.pw[q] = B.hw_parties_total_power[q];
      s.tr[q] = B.hw_parties_total_count[q];
      s.ar[q] = B.hw_parties_armies[q].length;
      T = B.hw_parties_towns[q].length;
      s.tw[q] = T;
      s.po[q] = B.hw_parties_ports[q].length;
      s.la[q] = B.hw_parties_lands[q].length;
      c = 0;
      k = 0;
      while(k < M.P)
      {
         if(B.hw_parties_capitals[k].party == q)
         {
            c++;
         }
         k++;
      }
      s.inc[q] = T <= 0 ? 0 : 5 * c + T * (5 + Math.floor((s.la[q] + 5 * s.po[q]) / T));
      q++;
   }
   return s;
};
_global.hwaStatsAdvice = function(B, sf, f)
{
   // 1 = the move is a step of Hex Helper's current plan, 0 = it isn't, -1 = no plan to compare with
   if(hwa.thinking || !hwa.S || hwa.S.board != B)
   {
      return -1;
   }
   var i = 0;
   while(i < hwa.plan.length)
   {
      if(hwa.plan[i].code >= 0 && hwa.plan[i].s == sf.hwa_i && hwa.plan[i].t == f.hwa_i)
      {
         return 1;
      }
      i++;
   }
   return !hwa.plan.length && !hwa.endEarly ? -1 : 0;
};
_global.hwaStatsMove = function(a, f)
{
   // the game's moveArmy, unchanged, plus a record of what the move did
   var M = hwa.ms;
   var B = !f ? null : f._parent;
   if(!M || M.over || !a || !B || M.board != B)
   {
      return hwaRawMove(a,f);
   }
   var me = M.human;
   var P = M.P;
   var p = a.party;
   var cnt = a.count;
   var d = f.army;
   var e = {t:B.turns,p:p,k:!d ? 0 : (f.party != p ? 1 : 2),d:!d ? -1 : d.party,w:1,aL:0,dL:0,own:f.party,cx:0,nm:"",sea:f.type != "water" ? 0 : 1,cap:f != M.capF ? 0 : 1,adv:p != me ? -1 : hwaStatsAdvice(B,a.field,f),el:-1,elTr:0,hT:0,hP:0,mL:0};
   var dCnt = !d ? 0 : d.count;
   var est = f.estate != "town" ? (f.estate != "port" ? 0 : 2) : (f.capital >= 0 ? 3 : 1);
   var peace = B.hw_peace;
   var tw = new Array(P);
   var po = new Array(P);
   var la = new Array(P);
   var cp = new Array(P);
   var tc = new Array(P);
   var q = 0;
   while(q < P)
   {
      tw[q] = B.hw_parties_towns[q].length;
      po[q] = B.hw_parties_ports[q].length;
      la[q] = B.hw_parties_lands[q].length;
      cp[q] = B.hw_parties_capitals[q].party;
      tc[q] = B.hw_parties_total_count[q];
      q++;
   }
   var r = hwaRawMove(a,f);
   if(e.k == 1)
   {
      if(f.army == a)
      {
         e.aL = cnt - a.count;
         e.dL = dCnt;
      }
      else
      {
         e.w = 0;
         e.aL = cnt;
         e.dL = dCnt - (!f.army ? 0 : f.army.count);
      }
   }
   if(est && e.own != p && f.party == p)
   {
      e.cx = est;
      e.nm = f.town_name;
   }
   e.hT = B.hw_parties_towns[me].length - tw[me];
   e.hP = B.hw_parties_ports[me].length - po[me];
   e.mL = B.hw_parties_lands[p].length - la[p];
   q = 0;
   while(q < P)
   {
      if(cp[q] == q && B.hw_parties_capitals[q].party != q)
      {
         e.el = q;
         e.elTr = tc[q] - (e.d == q ? e.dL : 0);
         M.elimT[q] = B.turns;
         M.elimBy[q] = p;
      }
      q++;
   }
   if(peace >= 0 && B.hw_peace < 0)
   {
      M.brokeT = B.turns;
      M.brokeBy = p;
   }
   if(p == me && M.cur)
   {
      M.cur.made++;
      // the game takes the move point right after moveArmy returns
      M.cur.mp = Math.min(B.move_points - 1,getMovableArmies(me,B).length);
   }
   M.ev.push(e);
   return r;
};
_global.hwaStatsTick = function(B)
{
   // called every frame: new match, your turn starting, speech / pact, the match ending
   if(!B)
   {
      return undefined;
   }
   var M = hwa.ms;
   if(hwa.newMatch || !M || M.board != B || M.capF != B.hw_parties_capitals[B.human])
   {
      if(hwa.sumVis)
      {
         hwaSumShow(false,false);
      }
      M = hwaStatsReset(B);
   }
   if(M.over)
   {
      return undefined;
   }
   hwaStatsWatch(B);
   // win and loss set board.win; surrendering just plays the game screen on from its "in play" frame (20)
   if(B.win != undefined || B._parent._currentframe > 20)
   {
      hwaStatsGameOver(B,B.win == undefined ? "quit" : (!B.win ? "loss" : "win"));
      hwaSumShow(true,true);
      return undefined;
   }
   if(B.turn_party == B.human && B.turns > 0 && B.turns != M.lastT)
   {
      hwaStatsTurnStart(B);
   }
};
_global.hwaStatsWatch = function(B)
{
   var M = hwa.ms;
   if(!M.speechT && B.hw_parties_speech_given[M.human])
   {
      M.speechT = B.turns;
   }
   if(!M.pactT && B.hw_pact_signed)
   {
      M.pactT = B.turns;
      M.pactWith = B.hw_peace;
   }
};
_global.hwaStatsTurnStart = function(B)
{
   var M = hwa.ms;
   M.lastT = B.turns;
   var s = hwaStatsSnap(B);
   M.snaps.push(s);
   if(M.ends.length && !M.ends[M.ends.length - 1].nx)
   {
      M.ends[M.ends.length - 1].nx = s;
   }
   M.cur = {t:B.turns,made:0,mp:Math.min(B.move_points,getMovableArmies(M.human,B).length),t0:getTimer(),dt:0,ei0:s.ei,ei1:-1,done:false,root:null,aggr:hwa.aggr};
   M.tr.push(M.cur);
};
_global.hwaStatsPlan = function(J, best)
{
   // the first finished plan of each of your turns, before you move: what it expects after the enemies reply
   var M = hwa.ms;
   if(!M || M.over || !hwa.S || hwa.S.board != M.board)
   {
      return undefined;
   }
   M.thinkSum += hwa.thinkTime;
   M.thinkN++;
   var c = M.cur;
   if(!c || c.root || c.made || best.score2 == undefined)
   {
      return undefined;
   }
   c.root = hwaClone(J.root);
   c.p2 = best.score2 - HWA_W.mix * best.score;
   c.pPw = best.det2.power;
   c.pCap = !!best.capLost;
   c.pWin = !!best.win;
   c.aggr = hwa.aggr;
   c.tgt = hwa.target;
   c.hhSpare = hwa.endEarly;
   c.want = "";
   var i = 0;
   var d;
   while(i < hwa.plan.length && i < 2)
   {
      d = hwa.plan[i];
      c.want += (i != 0 ? ", " : "") + (d.code >= 0 ? hwaFieldName(hwa.S.fld[d.s]) + " " + d.count + " &gt; " + hwaFieldName(hwa.S.fld[d.t]) : (d.code != -1 ? "pact with " + hwa.S.names[- d.code - 10] : "speech"));
      i++;
   }
};
_global.hwaStatsTurnEnd = function(B)
{
   // your turn just ended (units spawned) and hwaSnapshotPrediction has replayed the enemies' reply to
   // the moves you made: score that the way the plan was scored, with the same turn-start analysis
   var M = hwa.ms;
   var c = !M ? null : M.cur;
   if(!c || M.over || M.board != B)
   {
      return undefined;
   }
   M.cur = null;
   c.done = true;
   c.dt = getTimer() - c.t0;
   M.myTime += c.dt;
   c.ei1 = M.ev.length;
   var s = hwaStatsSnap(B);
   M.ends.push(s);
   c.aggrEnd = hwa.aggr;
   if(c.root && hwa.predNext && hwa.predBoard == B && hwa.S && hwa.S.board == B)
   {
      var sv = {aggr:hwa.aggr,target:hwa.target,target2:hwa.target2,dTgt:hwa.dTgt,dTgt2:hwa.dTgt2};
      hwa.aggr = c.aggr;
      hwa.target = c.tgt;
      hwaPrepare(c.root,hwa.S.human);
      var det = {danger:new Array(),capital:false};
      c.a2 = hwaEvalCore(hwaClone(hwa.predNext),det,!hwa.aggr ? HWA_W.threat2 : HWA_W.aggThreat2,!hwa.aggr ? HWA_W.opp2 : HWA_W.aggOpp2);
      c.gap = c.p2 - c.a2;
      c.aPw = det.power;
      c.aCap = hwa.predNext.ow[hwa.S.capF[hwa.S.human]] != hwa.S.human;
      hwa.aggr = sv.aggr;
      hwa.target = sv.target;
      hwa.target2 = sv.target2;
      hwa.dTgt = sv.dTgt;
      hwa.dTgt2 = sv.dTgt2;
   }
   c.root = null;
};
_global.hwaStatsGameOver = function(B, result)
{
   var M = hwa.ms;
   if(!M || M.over)
   {
      return undefined;
   }
   var c = M.cur;
   if(c)
   {
      c.dt = getTimer() - c.t0;
      M.myTime += c.dt;
      c.ei1 = M.ev.length;
      c.root = null;
      M.cur = null;
   }
   var s = hwaStatsSnap(B);
   s.fin = true;
   M.snaps.push(s);
   if(M.ends.length && !M.ends[M.ends.length - 1].nx)
   {
      M.ends[M.ends.length - 1].nx = s;
   }
   M.over = true;
   M.result = result;
   M.endT = B.turns;
   M.tEnd = getTimer();
   M.endBy = M.elimBy[M.human];
   M.A = hwaStatsAnalyze(M,null);
   hwaCareerSave(M);
};
_global.hwaHex = function(c)
{
   var s = c.toString(16);
   while(s.length < 6)
   {
      s = "0" + s;
   }
   return "#" + s;
};
_global.hwaNation = function(M, q)
{
   return q < 0 ? "nobody" : "<font color=\'" + hwaHex(M.cols[q]) + "\'>" + M.names[q] + "</font>";
};
_global.hwaClock = function(ms)
{
   var s = Math.round(ms / 1000);
   if(s < 60)
   {
      return s + "s";
   }
   var m = Math.floor(s / 60);
   s -= m * 60;
   if(m < 60)
   {
      return m + "m " + (s >= 10 ? "" : "0") + s + "s";
   }
   var h = Math.floor(m / 60);
   m -= h * 60;
   return h + "h " + (m >= 10 ? "" : "0") + m + "m";
};
_global.hwaAnd = function(a)
{
   // "x", "x and y", "x, y and z"
   var s = "";
   var i = 0;
   while(i < a.length)
   {
      s += (i == 0 ? "" : (i != a.length - 1 ? ", " : " and ")) + a[i];
      i++;
   }
   return s;
};
_global.hwaTimes = function(n)
{
   return n != 1 ? (n != 2 ? n + " times" : "twice") : "once";
};
_global.hwaRatio = function(a, b)
{
   return Math.round(10 * a / Math.max(1,b)) / 10;
};
_global.hwaStatsAnalyze = function(M, B)
{
   // everything the summary shows, worked out from the move log, the snapshots and the turn records
   var me = M.human;
   var P = M.P;
   var A = {moves:0,att:0,attW:0,def:0,held:0,myLoss:0,kills:0,wiped:0,townT:0,townL:0,portT:0,portL:0,capT:0,elims:0,landT:0,sea:0,merge:0,expand:0,fol:0,dev:0,np:0,firstKill:0,capHits:new Array(),R:new Array(),peakPw:0,peakPwT:0,peakInc:0,peakIncT:0,turns:0,nowT:!M.over ? M.lastT : M.endT,live:false,rival:-1};
   var q = 0;
   while(q < P)
   {
      A.R[q] = {att:0,held:0,took:0,myAtt:0,myWon:0,myTook:0,killed:0,lostTo:0};
      q++;
   }
   A.series = M.snaps;
   if(!M.over && B && B == M.board)
   {
      var ls = hwaStatsSnap(B);
      ls.live = true;
      A.series = M.snaps.concat([ls]);
      A.live = true;
      A.nowT = B.turns;
   }
   var i = 0;
   var e;
   var r;
   while(i < M.ev.length)
   {
      e = M.ev[i];
      if(e.p == me)
      {
         A.moves++;
         if(e.adv == 1)
         {
            A.fol++;
         }
         else if(e.adv == 0)
         {
            A.dev++;
         }
         else
         {
            A.np++;
         }
         A.sea += e.sea;
         if(e.k == 1)
         {
            r = A.R[e.d];
            A.att++;
            r.myAtt++;
            A.myLoss += e.aL;
            r.lostTo += e.aL;
            A.kills += e.dL;
            r.killed += e.dL;
            if(e.w)
            {
               A.attW++;
               r.myWon++;
            }
         }
         else if(e.k == 2)
         {
            A.merge++;
         }
         else if(!e.sea && e.own != me)
         {
            A.expand++;
         }
         if(e.cx)
         {
            if(e.cx == 2)
            {
               A.portT++;
            }
            else if(e.cx == 3)
            {
               A.capT++;
            }
            else
            {
               A.townT++;
            }
            if(e.own >= 0)
            {
               A.R[e.own].myTook++;
            }
         }
         if(e.el >= 0)
         {
            A.wiped += e.elTr;
         }
         else if(e.mL > 0)
         {
            A.landT += e.mL;
         }
      }
      else
      {
         if(e.k == 1 && e.d == me)
         {
            r = A.R[e.p];
            A.def++;
            r.att++;
            A.myLoss += e.dL;
            r.lostTo += e.dL;
            A.kills += e.aL;
            r.killed += e.aL;
            if(!e.w)
            {
               A.held++;
               r.held++;
               if(e.cap)
               {
                  A.capHits.push(e.t);
               }
            }
         }
         if(e.own == me && e.cx)
         {
            A.R[e.p].took++;
            if(e.cx == 2)
            {
               A.portL++;
            }
            else
            {
               A.townL++;
            }
         }
      }
      i++;
   }
   q = 0;
   while(q < P)
   {
      if(q != me && M.elimBy[q] == me)
      {
         A.elims++;
         if(!A.firstKill || M.elimT[q] < A.firstKill)
         {
            A.firstKill = M.elimT[q];
         }
      }
      if(q != me && A.R[q].att + A.R[q].myAtt > 0 && (A.rival < 0 || A.R[q].att + A.R[q].myAtt > A.R[A.rival].att + A.R[A.rival].myAtt))
      {
         A.rival = q;
      }
      q++;
   }
   var S = A.series;
   var s;
   i = 0;
   while(i < S.length)
   {
      s = S[i];
      if(s.pw[me] > A.peakPw)
      {
         A.peakPw = s.pw[me];
         A.peakPwT = s.t;
      }
      if(s.inc[me] > A.peakInc)
      {
         A.peakInc = s.inc[me];
         A.peakIncT = s.t;
      }
      i++;
   }
   A.turns = M.tr.length;
   A.styles = hwaStatsStyles(M,A);
   A.lessons = hwaStatsLessons(M,A);
   return A;
};
_global.hwaStatsStyles = function(M, A)
{
   // playstyle labels, strongest first, each with the number behind it
   var W = HWA_STYLE;
   var out = new Array();
   var mv = Math.max(1,A.moves);
   var x;
   if(A.moves >= 10)
   {
      x = A.att / mv;
      if(x >= W.aggr)
      {
         out.push({n:"Aggressive",c:"#E8A060",s:x / W.aggr,why:Math.round(x * 100) + "% of your moves were attacks"});
      }
      else if(x <= W.calm)
      {
         out.push({n:"Cautious",c:"#9FC4E8",s:W.calm / Math.max(x,0.02),why:"only " + Math.round(x * 100) + "% of your moves were attacks"});
      }
      x = A.expand / mv;
      if(x >= W.expand)
      {
         out.push({n:"Expansionist",c:"#8FBF8F",s:x / W.expand,why:Math.round(x * 100) + "% of your moves claimed new ground"});
      }
      x = A.merge / mv;
      if(x >= W.merge)
      {
         out.push({n:"Siege builder",c:"#C8B070",s:x / W.merge,why:"you merged armies " + A.merge + " times to build up strike forces"});
      }
      x = A.sea / mv;
      if(x >= W.sea)
      {
         out.push({n:"Seafarer",c:"#9FC4E8",s:x / W.sea,why:A.sea + " of your moves were at sea"});
      }
   }
   if(A.firstKill && A.firstKill <= W.blitz)
   {
      out.push({n:"Blitz",c:"#FF9070",s:W.blitz / A.firstKill,why:"first nation down by turn " + A.firstKill});
   }
   var me = M.human;
   var q;
   var top = -1;
   if(A.def >= W.defN && A.held / A.def >= W.defHeld)
   {
      q = 0;
      while(q < M.P)
      {
         if(q != me && (top < 0 || A.R[q].att > A.R[top].att))
         {
            top = q;
         }
         q++;
      }
      out.push({n:"Defender",c:"#9FC4E8",s:A.held / A.def / W.defHeld,why:"you held off " + A.held + " of " + A.def + " attacks" + (A.R[top].att * 2 < A.def ? "" : ", mostly from " + hwaNation(M,top))});
   }
   if(A.att >= 5 && A.kills >= W.kd * Math.max(1,A.myLoss))
   {
      out.push({n:"Efficient",c:"#8FBF8F",s:A.kills / Math.max(1,A.myLoss) / W.kd,why:"you destroyed " + hwaRatio(A.kills,A.myLoss) + " enemy troops for every one you lost"});
   }
   top = -1;
   q = 0;
   while(q < M.P)
   {
      if(q != me && (top < 0 || A.R[q].myAtt > A.R[top].myAtt))
      {
         top = q;
      }
      q++;
   }
   if(A.att >= W.focusN && A.R[top].myAtt >= W.focus * A.att)
   {
      out.push({n:"Focused",c:"#E8A060",s:A.R[top].myAtt / A.att / W.focus,why:Math.round(100 * A.R[top].myAtt / A.att) + "% of your attacks hit " + hwaNation(M,top)});
   }
   out.sort(function(a, b)
   {
      return b.s - a.s;
   });
   return out;
};
_global.hwaStatsLessons = function(M, A)
{
   // key moments and habits worth knowing, as {c: colour, s: text}
   var me = M.human;
   var L = new Array();
   var good = "#8FBF8F";
   var warn = "#C8B070";
   var bad = "#FF8070";
   var S = A.series;
   var n = S.length;
   var i;
   var j;
   var q;
   var e;
   var s;
   // who was strongest, and when you took the lead for good
   var ahead = new Array(n);
   var best;
   i = 0;
   while(i < n)
   {
      best = -1;
      q = 0;
      while(q < M.P)
      {
         if(q != me && (best < 0 || S[i].pw[q] > S[i].pw[best]))
         {
            best = q;
         }
         q++;
      }
      ahead[i] = S[i].pw[me] > S[i].pw[best];
      S[i].top = best;
      i++;
   }
   if(n >= 2)
   {
      j = n - 1;
      while(j >= 0 && ahead[j])
      {
         j--;
      }
      var led = 0;
      i = 0;
      while(i < n)
      {
         if(ahead[i])
         {
            led++;
         }
         i++;
      }
      if(j < 0)
      {
         L.push({c:good,s:"You led in power the whole game."});
      }
      else if(j < n - 1)
      {
         L.push({c:good,s:"Turning point: you passed " + hwaNation(M,S[j].top) + " in power on turn " + S[j + 1].t + " and never fell behind again."});
      }
      else if(M.result == "loss" && led > 0)
      {
         L.push({c:bad,s:"You led in power on " + led + " of " + n + " turns and still lost your capital. Total power doesn\'t protect a capital; its own garrison and the armies next to it do."});
      }
      else
      {
         L.push({c:warn,s:hwaNation(M,S[n - 1].top) + (!A.live ? " finished" : " is") + " stronger than you (" + S[n - 1].pw[S[n - 1].top] + " power vs " + S[n - 1].pw[me] + ")."});
      }
   }
   // your best turn: troops destroyed plus towns, ports and capitals taken
   var bt = null;
   var bs = 0;
   var sc;
   var c;
   var names;
   var kills;
   i = 0;
   while(i < M.tr.length)
   {
      c = M.tr[i];
      sc = 0;
      j = M.result == "win" && i == M.tr.length - 1 ? c.ei1 : c.ei0;
      while(j < (c.ei1 >= 0 ? c.ei1 : M.ev.length))
      {
         e = M.ev[j];
         if(e.p == me)
         {
            sc += e.dL + (e.cx != 1 ? (e.cx != 2 ? (e.cx != 3 ? 0 : 60) : 10) : 25);
         }
         j++;
      }
      if(sc > bs)
      {
         bs = sc;
         bt = c;
      }
      i++;
   }
   if(bt)
   {
      names = new Array();
      kills = 0;
      j = bt.ei0;
      while(j < (bt.ei1 >= 0 ? bt.ei1 : M.ev.length))
      {
         e = M.ev[j];
         if(e.p == me)
         {
            kills += e.dL;
            if(e.cx)
            {
               names.push(e.nm + (e.cx != 3 ? "" : " (capital)"));
            }
         }
         j++;
      }
      L.push({c:good,s:"Best turn: " + bt.t + ". " + (!names.length ? "" : "You took " + hwaAnd(names) + (!kills ? "." : " and ")) + (!kills ? "" : (!names.length ? "You " : "") + "destroyed " + kills + " troops.")});
   }
   // the enemy round that hurt most
   var wr = null;
   var wd = 0;
   i = 0;
   while(i < M.ends.length)
   {
      s = M.ends[i];
      if(s.nx && s.pw[me] - s.nx.pw[me] > wd)
      {
         wd = s.pw[me] - s.nx.pw[me];
         wr = s;
      }
      i++;
   }
   if(wr)
   {
      var took = new Array(M.P);
      var hits = new Array(M.P);
      var beat = new Array(M.P);
      var tl = 0;
      q = 0;
      while(q < M.P)
      {
         took[q] = new Array();
         hits[q] = 0;
         beat[q] = 0;
         q++;
      }
      j = wr.ei;
      while(j < wr.nx.ei)
      {
         e = M.ev[j];
         if(e.p != me)
         {
            if(e.own == me && e.cx)
            {
               took[e.p].push(e.nm);
            }
            if(e.k == 1 && e.d == me)
            {
               hits[e.p]++;
               tl += e.dL;
               if(e.w)
               {
                  beat[e.p]++;
               }
            }
         }
         j++;
      }
      var parts = new Array();
      var pp;
      q = 0;
      while(q < M.P)
      {
         if(took[q].length || hits[q])
         {
            pp = new Array();
            if(hits[q])
            {
               pp.push("attacked " + hwaTimes(hits[q]) + (!beat[q] ? "" : " (won " + beat[q] + ")"));
            }
            if(took[q].length)
            {
               pp.push("took " + hwaAnd(took[q]));
            }
            parts.push(hwaNation(M,q) + " " + hwaAnd(pp));
         }
         q++;
      }
      L.push({c:bad,s:"Worst enemy round: after turn " + wr.t + " you lost " + wd + " power. " + (!parts.length ? "Nobody attacked; it was morale." : parts.join("; ") + (!tl ? "." : ", costing you " + tl + " troops."))});
   }
   // the capital
   if(M.result == "loss")
   {
      L.push({c:bad,s:"Your capital " + M.capF.town_name + " fell on turn " + M.endT + " to " + hwaNation(M,M.endBy) + (!A.capHits.length ? "." : " after holding off " + A.capHits.length + " attack" + (A.capHits.length != 1 ? "s" : "") + ".")});
   }
   else if(A.capHits.length)
   {
      L.push({c:warn,s:"Close calls: your capital was attacked " + hwaTimes(A.capHits.length) + " (turn " + hwaAnd(A.capHits.slice(0,5)) + ") and held."});
   }
   // trading troops
   var lost = A.att - A.attW;
   if(A.att >= 5 && A.kills < A.myLoss)
   {
      L.push({c:bad,s:"You lost more troops (" + A.myLoss + ") than you destroyed (" + A.kills + "). A winner loses troops in proportion to the loser\'s power, so attacks with a big power edge cost the least."});
   }
   if(lost >= 3)
   {
      L.push({c:warn,s:lost + " of your attacks failed. Ties go to the defender, a failed attack loses the whole army, and your nation loses morale for it."});
   }
   // moves left unused
   var st = 0;
   var sm = 0;
   var hh = 0;
   var agree = 0;
   i = 0;
   while(i < M.tr.length)
   {
      c = M.tr[i];
      if(c.done && c.mp > 0)
      {
         st++;
         sm += c.mp;
         if(c.want != undefined && !c.hhSpare)
         {
            hh++;
         }
         else if(c.want != undefined)
         {
            agree++;
         }
      }
      i++;
   }
   if(st)
   {
      L.push({c:!hh ? "#BBBBBB" : warn,s:"You ended " + st + " turn" + (st != 1 ? "s" : "") + " with moves unused (" + sm + " in all)" + (!hh ? (agree != st ? "." : "; Hex Helper's plans passed on those too.") : "; Hex Helper would have used them on " + hh + " of those.")});
   }
   // speech and pact
   if(!M.speechT && M.over && M.result != "win" && A.nowT >= 5)
   {
      L.push({c:warn,s:"Your speech went unused: +50 morale on every army could have helped you hold on."});
   }
   if(M.brokeT && M.brokeBy == me)
   {
      L.push({c:bad,s:"You broke your pact with " + hwaNation(M,M.pactWith) + " on turn " + M.brokeT + ", which gave all their armies +30 morale."});
   }
   else if(!M.pactT && A.nowT >= 5)
   {
      L.push({c:warn,s:"You never signed a pact. One pact keeps an AI nation off you while 3 or more capitals stand."});
   }
   return L;
};
_global.hwaCareerSave = function(M)
{
   // career record on this computer (Flash local storage); one entry per finished match
   if(M.saved || !_global.SharedObject || M.endT < 1)
   {
      return undefined;
   }
   M.saved = true;
   var so = SharedObject.getLocal("hexhelper_career","/");
   if(!so || !so.data)
   {
      return undefined;
   }
   var d = so.data;
   if(!d.games)
   {
      d.games = 0;
      d.wins = 0;
      d.losses = 0;
      d.quits = 0;
      d.turns = 0;
      d.fastest = 0;
      d.recent = new Array();
      d.styles = new Object();
   }
   d.games++;
   d.turns += M.endT;
   if(M.result == "win")
   {
      d.wins++;
      if(!d.fastest || M.endT < d.fastest)
      {
         d.fastest = M.endT;
      }
   }
   else if(M.result == "loss")
   {
      d.losses++;
   }
   else
   {
      d.quits++;
   }
   var st = !M.A.styles.length ? "Balanced" : M.A.styles[0].n;
   if(!d.styles[st])
   {
      d.styles[st] = 0;
   }
   d.styles[st]++;
   d.recent.push((M.result != "win" ? (M.result != "loss" ? "Q" : "L") : "W") + M.endT);
   while(d.recent.length > 12)
   {
      d.recent.shift();
   }
   so.flush();
   M.career = d;
};
_global.hwaCareerLoad = function()
{
   if(!_global.SharedObject)
   {
      return null;
   }
   var so = SharedObject.getLocal("hexhelper_career","/");
   return !so || !so.data || !so.data.games ? null : so.data;
};
_global.hwaSumRow = function(label, value)
{
   return "<font color=\'#B5B5B5\'>" + label + "</font>\t" + value + "\n";
};
_global.hwaSumHdr = function(t)
{
   return "<font size=\'13\' color=\'#F2D27A\'><b>" + t + "</b></font>\n";
};
_global.hwaDim = function(t)
{
   return "<font color=\'#AAAAAA\'>" + t + "</font>";
};
_global.hwaSumHead = function(M, A, pg)
{
   var me = M.human;
   var res = !M.over ? "live" : M.result;
   var title = res != "win" ? (res != "loss" ? (res != "quit" ? (res != "draw" ? "MATCH SO FAR" : "DRAW") : "SURRENDERED") : "DEFEAT") : "VICTORY";
   var col = res != "win" ? (res != "live" ? "#FF7070" : "#F2D27A") : "#8FDF8F";
   var ms = (!M.over ? getTimer() : M.tEnd) - M.t0;
   var dn = M.diff != 10 ? (M.diff != 5 ? (M.diff != 0 ? "difficulty " + M.diff : "Easy") : "Medium") : "Hard";
   var s = "<font face=\'_sans\' size=\'12\' color=\'#DDDDDD\'>";
   if(pg != 0)
   {
      return s + "<font size=\'14\' color=\'" + col + "\'><b>" + title + "</b></font>" + hwaDim("  " + A.nowT + (A.nowT == 1 ? " turn · " : " turns · ") + (pg != 1 ? "lessons and Hex Helper" : "power through the match (troops + morale at the start of each of your turns)")) + "</font>";
   }
   s += "<font size=\'22\' color=\'" + col + "\'><b>" + title + "</b></font>\n";
   s += hwaNation(M,me) + hwaDim((M.seed == undefined ? "" : " · map " + M.seed) + " · " + dn + " · " + A.nowT + (A.nowT == 1 ? " turn · " : " turns · ") + hwaClock(ms)) + "\n";
   if(res == "win")
   {
      s += "You conquered the map on turn " + M.endT + ".";
   }
   else if(res == "loss")
   {
      s += M.capF.town_name + " fell to " + hwaNation(M,M.endBy) + " on turn " + M.endT + ".";
   }
   else if(res == "quit")
   {
      s += "You surrendered on turn " + M.endT + ".";
   }
   else if(res == "draw")
   {
      s += "The turn limit ran out.";
   }
   else
   {
      var S = A.series;
      var rank = 1;
      var q = 0;
      while(q < M.P)
      {
         if(S[S.length - 1].pw[q] > S[S.length - 1].pw[me])
         {
            rank++;
         }
         q++;
      }
      s += "Turn " + A.nowT + ": you are #" + rank + " in power.";
   }
   return s + "</font>";
};
_global.hwaSumNumbers = function(M, A)
{
   var s = "<font face=\'_sans\' size=\'12\' color=\'#FFFFFF\'><textformat tabstops=\'[136]\'>" + hwaSumHdr("Your numbers");
   var me = M.human;
   s += hwaSumRow("Moves made",A.moves + hwaDim(" in " + A.turns + (A.turns == 1 ? " turn" : " turns")));
   s += hwaSumRow("Battles","<font color=\'#8FBF8F\'>won " + A.attW + "</font> · <font color=\'#FF8070\'>lost " + (A.att - A.attW) + "</font>");
   s += hwaSumRow("Attacks held off",A.held + " of " + A.def);
   s += hwaSumRow("Troops lost",A.myLoss);
   s += hwaSumRow("Troops destroyed",A.kills + hwaDim(" (" + hwaRatio(A.kills,A.myLoss) + " per one lost)"));
   if(A.wiped)
   {
      s += hwaSumRow("Wiped with capitals",A.wiped + hwaDim(" troops"));
   }
   s += hwaSumRow("Towns","+" + A.townT + " / -" + A.townL + hwaDim(" · ports ") + "+" + A.portT + " / -" + A.portL);
   s += hwaSumRow("Capitals taken",A.capT + hwaDim(" · nations out ") + A.elims);
   s += hwaSumRow("Land claimed","+" + A.landT + hwaDim(" hexes"));
   s += hwaSumRow("Peak power",A.peakPw + hwaDim(" on turn " + A.peakPwT));
   s += hwaSumRow("Peak income",A.peakInc + hwaDim("/turn on turn " + A.peakIncT));
   s += hwaSumRow("Speech",!M.speechT ? hwaDim("not used") : "turn " + M.speechT);
   s += hwaSumRow("Pact",!M.pactT ? hwaDim("none") : hwaNation(M,M.pactWith) + hwaDim(" on turn " + M.pactT));
   if(M.brokeT)
   {
      s += hwaSumRow("Pact broken","<font color=\'#FF8070\'>by " + (M.brokeBy != me ? M.names[M.brokeBy] : "you") + "</font>" + hwaDim(" on turn " + M.brokeT));
   }
   if(M.myTime > 0)
   {
      s += hwaSumRow("Your turns",hwaClock(M.myTime) + hwaDim(" · " + hwaClock(M.myTime / Math.max(1,A.turns)) + " each"));
   }
   return s + "</textformat></font>";
};
_global.hwaSumStyleCol = function(M, A)
{
   var s = "<font face=\'_sans\' size=\'12\' color=\'#DDDDDD\'>" + hwaSumHdr("Playstyle");
   var i = 0;
   if(!A.styles.length)
   {
      s += "<font color=\'#BBBBBB\'><b>Balanced</b></font>" + hwaDim("  no single habit stood out") + "\n";
   }
   while(i < A.styles.length && i < 3)
   {
      s += "<font color=\'" + A.styles[i].c + "\'><b>" + A.styles[i].n + "</b></font>  <font color=\'#BBBBBB\'>" + A.styles[i].why + "</font>\n";
      i++;
   }
   var q = A.rival;
   if(q >= 0)
   {
      var R = A.R[q];
      s += "\nMain rival: " + hwaNation(M,q) + ". <font color=\'#BBBBBB\'>They attacked you " + hwaTimes(R.att) + " (you held " + R.held + ")" + (!R.took ? "" : " and took " + R.took + " town" + (R.took != 1 ? "s" : "") + "/port" + (R.took != 1 ? "s" : "")) + "; you attacked them " + hwaTimes(R.myAtt) + (M.elimBy[q] != M.human ? "" : " and knocked them out on turn " + M.elimT[q]) + ".</font>\n";
   }
   var d = !M.career ? hwaCareerLoad() : M.career;
   s += "\n" + hwaSumHdr("Career" + (!d || M.career ? "" : " (before this game)"));
   if(!d)
   {
      s += hwaDim("Finish a game to start your record.") + "\n";
   }
   else
   {
      s += d.games + " game" + (d.games != 1 ? "s" : "") + " · <font color=\'#8FBF8F\'>" + d.wins + " won</font> (" + Math.round(100 * d.wins / d.games) + "%) · " + d.losses + " lost" + (!d.quits ? "" : " · " + d.quits + " given up") + "\n";
      s += hwaDim((!d.fastest ? "" : "fastest win " + d.fastest + " turns · ") + "average game " + Math.round(d.turns / d.games) + " turns") + "\n";
      var top = "";
      var k;
      for(k in d.styles)
      {
         if(top == "" || d.styles[k] > d.styles[top])
         {
            top = k;
         }
      }
      if(top != "")
      {
         s += hwaDim("usual style: ") + top + hwaDim(" (" + d.styles[top] + " game" + (d.styles[top] != 1 ? "s" : "") + ")") + "\n";
      }
      s += hwaDim("recent: ");
      i = 0;
      while(i < d.recent.length)
      {
         k = d.recent[i];
         s += "<font color=\'" + (k.charAt(0) != "W" ? (k.charAt(0) != "L" ? "#B5B5B5" : "#FF8070") : "#8FBF8F") + "\'>" + k.charAt(0) + "</font>" + hwaDim(k.substr(1)) + " ";
         i++;
      }
   }
   return s + "</font>";
};
_global.hwaSumRivals = function(M, A)
{
   var me = M.human;
   var s = "<font face=\'_sans\' size=\'11\' color=\'#FFFFFF\'><textformat tabstops=\'[118,192,250,334,410,466,530]\'>";
   s += hwaDim("Nation\tAttacked you\tYou held\tTook from you\tYou attacked\tYou won\tYou took\tKnocked out") + "\n";
   var q = 0;
   var R;
   var kl = new Array();
   while(q < M.P)
   {
      if(q != me)
      {
         R = A.R[q];
         s += hwaNation(M,q) + (M.pactWith != q ? "" : hwaDim(" (pact)")) + "\t" + R.att + "\t" + R.held + "\t" + R.took + "\t" + R.myAtt + "\t" + R.myWon + "\t" + R.myTook + "\t" + (!M.elimT[q] ? hwaDim("-") : "t" + M.elimT[q] + " " + (M.elimBy[q] != me ? M.names[M.elimBy[q]] : "you")) + "\n";
         kl.push(hwaNation(M,q) + " " + R.killed + " / " + R.lostTo);
      }
      q++;
   }
   s += "</textformat>\n" + hwaDim("Troops destroyed / lost against each: ") + kl.join(hwaDim("  ·  "));
   return s + "</font>";
};
_global.hwaSumLessonsCol = function(M, A)
{
   var s = "<font face=\'_sans\' size=\'12\' color=\'#DDDDDD\'>" + hwaSumHdr("Key moments and habits");
   var i = 0;
   while(i < A.lessons.length)
   {
      s += "<font color=\'" + A.lessons[i].c + "\'>•</font> " + A.lessons[i].s + "\n";
      i++;
   }
   if(!A.lessons.length)
   {
      s += hwaDim("Nothing to report yet.");
   }
   return s + "</font>";
};
_global.hwaSumAdvisorCol = function(M, A)
{
   var s = "<font face=\'_sans\' size=\'12\' color=\'#DDDDDD\'>" + hwaSumHdr("Hex Helper");
   var cmp = A.fol + A.dev;
   if(cmp)
   {
      s += "Followed its plan on " + A.fol + " of " + cmp + " moves (" + Math.round(100 * A.fol / cmp) + "%)" + (!A.np ? "" : hwaDim(", " + A.np + " more while it was thinking")) + ".\n";
   }
   else
   {
      s += hwaDim("No moves to compare with its plans.") + "\n";
   }
   if(M.keySteps)
   {
      s += hwaDim(M.keySteps + " plan steps played with N / A.") + "\n";
   }
   // a turn's grade: the plan's score after the enemies' reply minus your moves' score, both predicted
   // from the start of that turn; a capital lost or a game won moves the score by a million
   var g = 0;
   var onP = 0;
   var off = 0;
   var cost = 0;
   var beat = 0;
   var ag = 0;
   var worst = new Array();
   var saved = new Array();
   var i = 0;
   var c;
   var huge = HWA_STYLE.gapHuge;
   while(i < M.tr.length)
   {
      c = M.tr[i];
      if(c.aggr)
      {
         ag++;
      }
      if(c.gap != undefined)
      {
         g++;
         if(c.gap <= - huge)
         {
            saved.push(c.t);
         }
         else if(c.gap < - HWA_STYLE.gapOk)
         {
            beat++;
         }
         else if(c.gap <= HWA_STYLE.gapOk)
         {
            onP++;
         }
         else
         {
            off++;
            if(c.gap < huge)
            {
               cost += c.gap;
            }
            worst.push(c);
         }
      }
      i++;
   }
   if(g)
   {
      s += "Turns played its way: " + onP + " of " + g + ".\n";
      if(beat || saved.length)
      {
         s += "<font color=\'#8FBF8F\'>Your own moves beat its plan on " + (beat + saved.length) + " turn" + (beat + saved.length != 1 ? "s" : "") + (!saved.length ? "" : " (turn " + hwaAnd(saved) + " kept a capital its plan would have lost)") + ".</font>\n";
      }
      worst.sort(function(a, b)
      {
         return b.gap - a.gap;
      });
      var nh = 0;
      i = 0;
      while(i < worst.length)
      {
         if(worst[i].gap < huge)
         {
            nh++;
         }
         i++;
      }
      if(nh)
      {
         s += hwaDim(off + " turns went another way; " + (nh != off ? "leaving out the decisive ones, " : "") + "they scored " + Math.round(cost / nh) + " points below its plan on average.") + "\n";
      }
      i = 0;
      while(i < worst.length && i < 3)
      {
         c = worst[i];
         s += (i != 0 ? "" : "Costliest turns:\n") + "<font color=\'#FF8070\'>  turn " + c.t + "  " + (c.gap < huge ? "-" + Math.round(c.gap) : (!c.pWin ? (!c.aCap ? "decisive" : "capital lost") : "missed a win")) + "</font>" + hwaDim(" · " + (c.gap < huge ? "power after replies " + c.aPw + " vs " + c.pPw + "; " : "") + "it wanted " + c.want) + "\n";
         i++;
      }
   }
   if(M.predTot)
   {
      s += "Enemy replies predicted exactly: " + Math.round(100 * M.predOk / M.predTot) + "% of the armies they moved.\n";
   }
   if(M.thinkN && M.thinkSum > 0)
   {
      s += hwaDim("Average plan time " + Math.round(M.thinkSum / M.thinkN / 100) / 10 + "s") + "\n";
   }
   if(ag)
   {
      s += hwaDim("Aggressive mode on " + ag + " of " + M.tr.length + " turns.") + "\n";
   }
   if(g)
   {
      s += hwaDim("Points are its position score after the enemies reply, roughly one per troop.");
   }
   return s + "</font>";
};
_global.hwaSumField = function(mc, name, depth)
{
   mc.createTextField(name,depth,0,0,100,20);
   var tf = mc[name];
   tf.html = true;
   tf.multiline = true;
   tf.wordWrap = true;
   tf.selectable = false;
   tf.autoSize = "left";
   return tf;
};
_global.hwaSumLabel = function(lab, i, x, y, w, html)
{
   lab.createTextField("l" + i,i + 1,x,y,w,16);
   var tf = lab["l" + i];
   tf.html = true;
   tf.selectable = false;
   tf.htmlText = "<font face=\'_sans\' size=\'10\' color=\'#AAAAAA\'>" + html + "</font>";
   return tf;
};
_global.hwaNiceStep = function(x)
{
   if(x <= 1)
   {
      return 1;
   }
   var p = Math.pow(10,Math.floor(Math.log(x) / Math.LN10 + 1.0E-9));
   var m = x / p;
   return (m > 1 ? (m > 2 ? (m > 5 ? 10 : 5) : 2) : 1) * p;
};
_global.hwaSumChart = function(c, M, A, x0, y0, w, h)
{
   // line chart of every nation's power over the match; x marks an elimination; returns the bottom y
   var S = A.series;
   var n = S.length;
   var g = c.ch;
   var lab = c.lab;
   var me = M.human;
   var top = 1;
   var i = 0;
   var q;
   while(i < n)
   {
      q = 0;
      while(q < M.P)
      {
         if(S[i].pw[q] > top)
         {
            top = S[i].pw[q];
         }
         q++;
      }
      i++;
   }
   var step = hwaNiceStep(top / 4);
   top = Math.ceil(top / step) * step;
   var li = 0;
   var yy;
   var k = 0;
   g.lineStyle(1,3355443,100);
   while(k * step <= top)
   {
      yy = y0 + h - k * step / top * h;
      g.moveTo(x0,yy);
      g.lineTo(x0 + w,yy);
      hwaSumLabel(lab,li++,x0 - 46,yy - 8,42,"<p align=\'right\'>" + k * step + "</p>");
      k++;
   }
   g.lineStyle(1,6710886,100);
   g.moveTo(x0,y0);
   g.lineTo(x0,y0 + h);
   g.lineTo(x0 + w,y0 + h);
   hwa.sumChart = null;
   if(n < 2)
   {
      hwaSumLabel(lab,li++,x0 + 10,y0 + h / 2 - 8,300,"The chart fills in as turns are played.");
      return y0 + h + 8;
   }
   var dx = w / (n - 1);
   // turn numbers along the bottom, spaced so they don't overlap
   var every = n > 12 ? (n > 30 ? 10 : 5) : 1;
   var lastX = -100;
   var x;
   i = 0;
   while(i < n)
   {
      x = x0 + i * dx;
      if((i == 0 || S[i].t % every == 0 || i == n - 1) && x - lastX >= 24 && (i == n - 1 || x0 + w - x >= 24))
      {
         hwaSumLabel(lab,li++,x - 15,y0 + h + 2,30,"<p align=\'center\'>" + (!S[i].fin ? (!S[i].live ? S[i].t : "now") : "end") + "</p>");
         lastX = x;
      }
      i++;
   }
   // speech and pact markers
   var mk = new Array();
   if(M.speechT)
   {
      mk.push({t:M.speechT,s:"S"});
   }
   if(M.pactT)
   {
      mk.push({t:M.pactT,s:"P"});
   }
   k = 0;
   while(k < mk.length)
   {
      i = 0;
      while(i < n && !(S[i].t == mk[k].t && !S[i].fin))
      {
         i++;
      }
      if(i < n)
      {
         x = x0 + i * dx;
         g.lineStyle(1,15913594,50);
         g.moveTo(x,y0);
         g.lineTo(x,y0 + h);
         hwaSumLabel(lab,li++,x - 6,y0 - 15,14,"<font color=\'#F2D27A\'>" + mk[k].s + "</font>");
      }
      k++;
   }
   // the lines, yours last and thickest
   var pass = 0;
   var prev;
   var v;
   var xs;
   while(pass < 2)
   {
      q = 0;
      while(q < M.P)
      {
         if((pass == 0) != (q == me))
         {
            xs = new Array();
            g.lineStyle(q != me ? 2 : 3,M.cols[q],q != me ? 80 : 100);
            prev = S[0].pw[q];
            g.moveTo(x0,y0 + h - prev / top * h);
            i = 1;
            while(i < n)
            {
               v = S[i].pw[q];
               if(prev > 0)
               {
                  g.lineTo(x0 + i * dx,y0 + h - v / top * h);
                  if(v <= 0)
                  {
                     xs.push(x0 + i * dx);
                  }
               }
               else
               {
                  g.moveTo(x0 + i * dx,y0 + h - v / top * h);
               }
               prev = v;
               i++;
            }
            g.lineStyle(2,M.cols[q],100);
            k = 0;
            while(k < xs.length)
            {
               g.moveTo(xs[k] - 5,y0 + h - 5);
               g.lineTo(xs[k] + 5,y0 + h + 5);
               g.moveTo(xs[k] - 5,y0 + h + 5);
               g.lineTo(xs[k] + 5,y0 + h - 5);
               k++;
            }
         }
         q++;
      }
      pass++;
   }
   var lg = "";
   q = 0;
   while(q < M.P)
   {
      lg += "<font color=\'" + hwaHex(M.cols[q]) + "\'><b>—</b> " + M.names[q] + "</font>" + (q != me ? "" : hwaDim(" (you)")) + "     ";
      q++;
   }
   var tf = hwaSumLabel(lab,li++,x0,y0 + h + 18,w,lg);
   tf.autoSize = "left";
   tf = hwaSumLabel(lab,li++,x0,tf._y + tf._height,w,"x = knocked out · S = speech · P = pact · point at the chart for details");
   tf.autoSize = "left";
   hwa.sumChart = {x:x0,y:y0,w:w,h:h,n:n,top:top,dx:dx};
   return tf._y + tf._height;
};
_global.hwaSumHover = function()
{
   // vertical guide + values under the mouse on the chart page
   var c = _root.hwa_sum.c;
   var G = hwa.sumChart;
   c.hov.clear();
   c.tip._visible = false;
   if(hwa.sumPage != 1 || !G || !hwa.ms)
   {
      return undefined;
   }
   var mx = c._xmouse;
   var my = c._ymouse;
   if(mx < G.x - 6 || mx > G.x + G.w + 6 || my < G.y - 4 || my > G.y + G.h + 4)
   {
      return undefined;
   }
   var M = hwa.ms;
   var S = hwa.sumA.series;
   var i = Math.round((mx - G.x) / G.dx);
   i = Math.max(0,Math.min(G.n - 1,i));
   var x = G.x + i * G.dx;
   var s = S[i];
   c.hov.lineStyle(1,16777215,35);
   c.hov.moveTo(x,G.y);
   c.hov.lineTo(x,G.y + G.h);
   var t = "<font face=\'_sans\' size=\'11\' color=\'#DDDDDD\'><b>" + (!s.fin ? (!s.live ? "Turn " + s.t : "Now, turn " + s.t) : "End, turn " + s.t) + "</b>";
   var q = 0;
   var y;
   while(q < M.P)
   {
      t += "\n" + hwaNation(M,q) + "  " + (s.pw[q] > 0 ? s.pw[q] + hwaDim(" power · " + s.tw[q] + " towns · +" + s.inc[q] + "/turn") : hwaDim("out"));
      if(s.pw[q] > 0)
      {
         y = G.y + G.h - s.pw[q] / G.top * G.h;
         c.hov.lineStyle(0,0,0);
         c.hov.beginFill(M.cols[q],100);
         hwaCircle(c.hov,x,y,3);
         c.hov.endFill();
      }
      q++;
   }
   c.tip.htmlText = t + "</font>";
   c.tip._x = x + 12 + c.tip._width <= G.x + G.w ? x + 12 : x - 12 - c.tip._width;
   c.tip._y = G.y + 2;
   c.tip._visible = true;
};
_global.hwaSumMake = function()
{
   var sm = _root.createEmptyMovieClip("hwa_sum",1048004);
   sm.createEmptyMovieClip("bg",1);
   sm.createEmptyMovieClip("c",2);
   var c = sm.c;
   c.createEmptyMovieClip("ch",1);
   c.createEmptyMovieClip("lab",2);
   c.createEmptyMovieClip("hov",3);
   hwaSumField(c,"head",10);
   hwaSumField(c,"colA",11);
   hwaSumField(c,"colB",12);
   hwaSumField(c,"foot",13);
   var tip = hwaSumField(c,"tip",14);
   tip.wordWrap = false;
   tip.background = true;
   tip.backgroundColor = 1118481;
   tip.border = true;
   tip.borderColor = 5592405;
   tip._visible = false;
   var i = 0;
   var t;
   var nm = ["Overview","Timeline","Lessons","×"];
   while(i < 4)
   {
      t = c.createEmptyMovieClip("tab" + i,20 + i);
      t.createEmptyMovieClip("bg",1);
      t.createTextField("txt",2,7,2,10,10);
      t.txt.autoSize = "left";
      t.txt.html = true;
      t.txt.selectable = false;
      t.page = i;
      t.label = nm[i];
      t.onRelease = function()
      {
         if(this.page < 3)
         {
            hwaSumPage(this.page);
         }
         else
         {
            hwaSumShow(false,false);
         }
      };
      i++;
   }
   sm.bg.onPress = function()
   {
      this._parent.startDrag();
   };
   sm.bg.onRelease = sm.bg.onReleaseOutside = function()
   {
      this._parent.stopDrag();
   };
   sm.bg.useHandCursor = false;
   sm.onEnterFrame = function()
   {
      hwaSumFrame();
   };
   sm._visible = false;
};
_global.hwaSumBg = function(x, y, w, h)
{
   var g = _root.hwa_sum.bg;
   g.clear();
   g.lineStyle(1,6710886,90);
   g.beginFill(0,94);
   g.moveTo(x,y);
   g.lineTo(x + w,y);
   g.lineTo(x + w,y + h);
   g.lineTo(x,y + h);
   g.lineTo(x,y);
   g.endFill();
};
_global.hwaSumRender = function()
{
   // lay out the current page; the box is 640 wide and as tall as its content, centred on the stage
   var M = hwa.ms;
   var c = _root.hwa_sum.c;
   var A = !M.over ? hwaStatsAnalyze(M,hwaBoard()) : M.A;
   hwa.sumA = A;
   var W = 640;
   var pg = hwa.sumPage;
   var i = 0;
   var x = 14;
   var t;
   while(i < 4)
   {
      t = c["tab" + i];
      t.txt.htmlText = "<font face=\'_sans\' size=\'12\' color=\'" + (i != pg ? "#AAAAAA" : "#F2D27A") + "\'>" + (i != pg ? "" : "<b>") + t.label + (i != pg ? "" : "</b>") + "</font>";
      t.bg.clear();
      t.bg.lineStyle(1,i != pg ? 4473924 : 8947848,100);
      t.bg.beginFill(i != pg ? 1118481 : 3355443,100);
      t.bg.moveTo(0,0);
      t.bg.lineTo(t.txt._width + 14,0);
      t.bg.lineTo(t.txt._width + 14,t.txt._height + 4);
      t.bg.lineTo(0,t.txt._height + 4);
      t.bg.lineTo(0,0);
      t.bg.endFill();
      t._x = i != 3 ? x : W - 14 - t._width;
      t._y = 10;
      x += t._width + 6;
      i++;
   }
   c.head._x = 14;
   c.head._y = 40;
   c.head._width = W - 28;
   c.head.htmlText = hwaSumHead(M,A,pg);
   var y = c.head._y + c.head._height + 10;
   c.ch.clear();
   c.hov.clear();
   c.tip._visible = false;
   c.createEmptyMovieClip("lab",2);
   hwa.sumChart = null;
   c.colA._x = 14;
   c.colA._y = y;
   c.colB._y = y;
   c.colB._x = 350;
   c.colB._width = W - 350 - 14;
   if(pg == 0)
   {
      c.colA._width = 326;
      c.colA.htmlText = hwaSumNumbers(M,A);
      c.colB.htmlText = hwaSumStyleCol(M,A);
   }
   else if(pg == 1)
   {
      y = hwaSumChart(c,M,A,62,y + 14,W - 62 - 18,180) + 14;
      c.colA._y = y;
      c.colA._width = W - 28;
      c.colA.htmlText = hwaSumRivals(M,A);
      c.colB.htmlText = "";
   }
   else
   {
      c.colA._width = 326;
      c.colA.htmlText = hwaSumLessonsCol(M,A);
      c.colB.htmlText = hwaSumAdvisorCol(M,A);
   }
   var bottom = Math.max(c.colA._y + c.colA._height,!c.colB.text.length ? 0 : c.colB._y + c.colB._height);
   c.foot._x = 14;
   c.foot._y = bottom + 10;
   c.foot._width = W - 28;
   c.foot.htmlText = "<font face=\'_sans\' size=\'10\' color=\'#AAAAAA\'>&lt; &gt; switch pages · S summary on / off · H or Esc close · drag to move</font>";
   var h = c.foot._y + c.foot._height + 8;
   var b = {x:80,y:Math.max(6,Math.round((600 - h) / 2)),w:W,h:h};
   c._x = b.x;
   c._y = b.y;
   hwa.sumBox = b;
   if(!hwa.sumAnim)
   {
      hwaSumBg(b.x,b.y,b.w,b.h);
   }
};
_global.hwaSumPage = function(p)
{
   if(hwa.sumAnim)
   {
      return undefined;
   }
   hwa.sumPage = (p + 3) % 3;
   if(hwa.sumVis)
   {
      hwaSumRender();
   }
};
_global.hwaSumShow = function(vis, grow)
{
   // grow = expand out of the small panel (when a match ends)
   var sm = _root.hwa_sum;
   hwa.sumVis = vis && hwa.ms != null;
   sm.stopDrag();
   sm._visible = hwa.sumVis;
   if(!hwa.sumVis)
   {
      hwa.sumAnim = null;
      return undefined;
   }
   if(hwa.auto)
   {
      hwa.auto = false;
      hwaRender(hwaBoard());
   }
   _root.hwa_tip._visible = false;
   sm._x = 0;
   sm._y = 0;
   if(grow)
   {
      hwa.sumPage = 0;
   }
   hwa.sumAnim = null;
   hwaSumRender();
   var pn = _root.hwa_panel;
   if(grow && pn.bg._width > 0)
   {
      hwa.sumAnim = {k:0,n:10,x:pn._x,y:pn._y,w:pn.bg._width,h:pn.bg._height};
      sm.c._visible = false;
      hwaSumBg(pn._x,pn._y,pn.bg._width,pn.bg._height);
   }
   else
   {
      sm.c._visible = true;
   }
};
_global.hwaSumFrame = function()
{
   if(!hwa.sumVis)
   {
      return undefined;
   }
   var A = hwa.sumAnim;
   if(A)
   {
      var b = hwa.sumBox;
      A.k++;
      var t = 1 - (1 - A.k / A.n) * (1 - A.k / A.n);
      hwaSumBg(A.x + (b.x - A.x) * t,A.y + (b.y - A.y) * t,A.w + (b.w - A.w) * t,A.h + (b.h - A.h) * t);
      if(A.k >= A.n)
      {
         hwa.sumAnim = null;
         _root.hwa_sum.c._visible = true;
      }
      return undefined;
   }
   hwaSumHover();
};
if(!_global.hwa)
{
   _global.hwa = {show:true,replies:false,auto:false,autoWait:0,sig:"",plan:new Array(),danger:new Array(),thinking:false,job:null,keepPlan:false,endEarly:false,aggr:false,target:-1,level:3,predN:0,predAcc:0,predNext:null,awaitSnap:false,ms:null,sumVis:false,sumPage:0,sumAnim:null,sumChart:null};
   var hwaPanel = hwaMakeBox("hwa_panel",1048001);
   hwaPanel._x = 8;
   hwaPanel._y = 8;
   // drag the panel by its background; the mode button sits on top and gets its own clicks
   hwaPanel.bg.onPress = function()
   {
      this._parent.startDrag(false,0,0,Math.max(0,800 - this._parent._width),Math.max(0,600 - this._parent._height));
   };
   hwaPanel.bg.onRelease = hwaPanel.bg.onReleaseOutside = function()
   {
      this._parent.stopDrag();
   };
   hwaPanel.bg.useHandCursor = false;
   hwaPanel.createTextField("keys",4,0,0,10,10);
   hwaPanel.keys.autoSize = "left";
   hwaPanel.keys.html = true;
   hwaPanel.keys.selectable = false;
   var hwaBtn = hwaPanel.createEmptyMovieClip("mode",3);
   hwaBtn.createEmptyMovieClip("bg",1);
   hwaBtn.createTextField("txt",2,4,2,10,10);
   hwaBtn.txt.autoSize = "left";
   hwaBtn.txt.html = true;
   hwaBtn.txt.selectable = false;
   hwaBtn.onRelease = function()
   {
      hwaToggleMode();
   };
   var hwaTip = hwaMakeBox("hwa_tip",1048002);
   hwaTip._visible = false;
   hwaSumMake();
   hwaStatsInstall();
   var hwaCtl = _root.createEmptyMovieClip("hwa_ctl",1048003);
   hwaCtl.onEnterFrame = function()
   {
      hwaTick();
   };
   var hwaKeys = new Object();
   hwaKeys.onKeyDown = function()
   {
      var c = Key.getCode();
      var B = hwaBoard();
      if(hwa.sumVis && (c == 37 || c == 39))
      {
         hwaSumPage(hwa.sumPage + (c != 37 ? 1 : -1));
      }
      else if(c == 83 || hwa.sumVis && c == 27)
      {
         hwaSumShow(!hwa.sumVis && c == 83,false);
      }
      else if(c == 72 && (hwa.sumVis || hwa.ms && hwa.ms.over && hwa.ms.board == _root.game_board))
      {
         // after a match H hides / shows the summary instead of the panel
         hwaSumShow(!hwa.sumVis,false);
      }
      else if(c == 72)
      {
         hwa.show = !hwa.show;
         hwaRender(B);
         hwaDraw(B);
      }
      else if(hwa.sumVis || B && B._parent.wnd)
      {
         // Do not act on the board behind a summary or a game dialog.
         return undefined;
      }
      else if(c == 82 && hwaMyTurn(B))
      {
         hwa.replies = !hwa.replies;
         hwaRender(B);
         hwaDraw(B);
      }
      else if(c == 78)
      {
         hwaDoPlanStep(B);
      }
      else if(c == 65)
      {
         hwa.auto = !hwa.auto && hwaMyTurn(B);
         hwa.autoWait = 0;
         hwaRender(B);
      }
      else if(c == 69)
      {
         if(hwaMyTurn(B))
         {
            B.move_points = 0;
         }
      }
      else if(c == 77)
      {
         hwaToggleMode();
      }
   };
   Key.addListener(hwaKeys);
}
// ===================== END MOD: NEXT BEST MOVE ADVISOR =====================
stop();
