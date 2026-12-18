obj
 Spawn
  icon = 'Special Effects.dmi'
  icon_state = "Spawn"
  invisibility = 101
  one
  two
  three
  four
  five
  New()
   spawn()
    Cycle()
  proc
   Cycle()
    while(src)
     if(Gipp > 0)
      var/Y = 0
      for(var/mob/player/Mo in world)
       if(Mo)
        Y ++
      sleep(50 - (5 * (Y - 1)))
      var/W = 0
      var/W2 = 0
      for(var/mob/Alien/M in world)
       if(M)
        W ++
        if(M in range(3,src))
         W2 ++
      if(W < 40 && W2 < 4)
       var/list/Alientype = list()
       var/X = 0
       for(var/mob/Alien/Hopper/Ma in world)
        if(Ma)
         X ++
       if(X < 35)
        Alientype += /mob/Alien/Hopper

       X = 0
       for(var/mob/Alien/Spiker/Ma in world)
        if(Ma)
         X ++
       if(X < 8)
        Alientype += /mob/Alien/Spiker

       var/mob/M = pick(Alientype)
       var/mob/MM = new M
       MM.loc = loc
     else
      sleep(5)

mob
 var/Alien = 0
 var/Attackobj
 var/tmp/FOUND = 0
 var/tmp/SHOTGUNNED = 0
 Alien
  density = 1
  Alien = 1
  can_attack = 1
  var
   Intelligence
   Jump
   Speed = 0
   Recharge = 1



  Hopper
   icon = 'Hopper.dmi'
   hp = 25
   Recharge = 5
   Speed = 15
   Jump = 7
   Intelligence = 1
   Attackobj = /obj/ammo/bite

  Spiker
   icon = 'Spiker.dmi'
   hp = 45
   Jump = 3
   Speed = 10
   Intelligence = 2
   Attackobj = /obj/ammo/smash

  Cloaker
   // Unfinished.  Can turn invisible for a half second before attacking.
   hp = 35
   Speed = 3
   Jump = 5
   Intelligence = 3

  Sunblotter
   // Unfinished.  AI would jump high in to the air and dive-bomb the player.
   hp = 90
   Jump = 10
   Speed = 5
   Intelligence = 2

  Phaser
   // Unfinished.  Would teleport randomly behind targets or to the power source.
   hp = 30
   Speed = 2
   Jump = 2
   Intelligence = 3


  New()
   spawn()
    dir = EAST
    Gravity()
   spawn()
    Run_AI()



  proc
   Run_AI()
    var/direc = WEST
    while(src && src.hp > 0)
     direc = null
     sleep(round(30/Speed))
     FOUND=min(FOUND,1)
     var/ll = 120
     var/mob/q
     for(var/mob/player/M in world)
      if(get_dist(M,src) <= ll && M.density == 1)
       FOUND = 1
       q = M
      if(!M)
       FOUND = 0
     for(var/mob/player/M in world)
      if(q == M)
       direc = get_dir(src,M)
       FOUND = 1
     if(FOUND == 0)
      for(var/mob/Alien/Ma in range(6,src))
       direc = Ma.dir
     for(var/obj/powercell/O in range(1,src))
      if(can_attack == 1)
       FOUND = 2
       spawn()
        Attackit()
     if(FOUND != 2)
      for(var/mob/player/M in range(1,src))
       if(can_attack == 1 && M.hp > 0)
        FOUND = 2
        spawn()
         Attackit()

     if(FOUND != 2)
      if(SHOTGUNNED == 0)
       MoveAI(direc)
      else
       SHOTGUNNED = 0



//    for(var/obj/O in range(1,src))
//     if(O && O.density == 1)
//      var/g = get_dir(src,O)
//      switch(g)
//       if(NORTH)
//        N=1
   Attackit()
    if(can_attack==1)
     can_attack=0
    else return
		  if(dir==NORTH)
		   if(icon_state == "EAST")
		    dir=EAST
		   else dir=WEST
		   dir=icon_state
		  if(Alien == 1)
		   can_attack = 0
		   spawn(src:Recharge)
		    can_attack = 1
		   flick("attack1",src)
	//	   if(dir==WEST)
	//	    pixel_x -= 8
	//	    spawn(round(src:Recharge / 2))
	//	     pixel_x -= 8
	//	   if(dir==EAST)
	//	    pixel_x += 8
	//	    spawn(round(src:Recharge / 2))
	//	     pixel_x += 8
		   if(name=="Hopper")

 		   for(var/mob/player/M in range(1))
		     if(get_dir(src,M) == src.dir)
		      new/obj/effect/blood(M.loc)
		      M.hp -= 3
		      spawn()
 		      M.HPCheck()
		   var/obj/A = new src.Attackobj(src.loc)
		   A:ownr = src

		   spawn(Recharge)
		    can_attack=1



   MoveAI(direct)
    var/subdirect = SOUTHWEST
    if(direct == null)

     subdirect = pick(WEST,EAST)
    else
     if(direct==EAST||direct==SOUTHEAST)
      subdirect = EAST
     else if(direct==SOUTHWEST||direct==WEST)
      subdirect = WEST
     else if(direct==NORTH)
      spawn()
       if(FOUND!=2)
        src.JUMP()
     else if(direct==NORTHWEST)
      subdirect = WEST
      spawn()
       if(FOUND!=2)
        src.JUMP()
     else if(direct==NORTHEAST)
      subdirect = EAST
//     else if(direct == NORTH)
      spawn()
       if(FOUND!=2)
        src.JUMP()
     if(subdirect != SOUTHWEST)
      if(step(src,subdirect) == 0)
       spawn()
       if(FOUND!=2)
        src.JUMP()
       spawn(ju)
        step(src,subdirect)
    Gravity()


   JUMP()
    if(can_attack==1)
 		  q=NORTH
 		  if(up==0)
 		   up=1

 		   for(var/j=1,j<ju,j++)
 		    var/a=0
 		    var/turf/T=locate(x,y+1,z)
	 	    for(var/obj/stage/o in T)
	 	     if(o&&o.density==1)
	 	      a=1
	 	    if(a==0)
	 	     var/g=dir
	 	     Tug(src,NORTH)
	 	     dir=g
	 	     sleep(2)
