mob
 var
  jpack=0
  tmp
   currentweapon=""
 proc
  Weapon()
   set category = null
   if(usr.Weapon)
    if(usr.Weapon:name=="Flamethrower"&&!usr.flaming&&!usr.up)
     spawn(1)
     usr.flaming=1
    usr.Attack()
 verb
  Unattack()
   set category = null
   for(var/obj/items/weapon/Flamethrower/O in usr)
    if(usr.flaming==1 && O)
     usr.flaming=0
     if(usr.dir==EAST)usr.icon_state="EAST"
     else usr.icon_state="WEST"
     usr.overlays+=usr.Weapon:overlai
     usr.Has_Control=1
     usr.can_attack=1
     spawn(1)
     for(var/obj/effect/fire/Ob in world)
      if(Ob.owner==usr)
       del(Ob)
      else
     for(var/obj/ammo/Fire/Ob in world)
      if(Ob.ownr==usr)
       del(Ob)













mob/verb/Reboot()
 world.Reboot()

mob
 var
  q=SOUTH
mob
 proc/Attack()
  if(dir==NORTH)
   if(icon_state == "EAST")
    dir=EAST
   else dir=WEST
   dir=icon_state



  if(Weapon&&Has_Control&&can_attack)
   can_attack=0
   spawn(Weapon:reload)
    can_attack=1
   src.overlays-=src.Weapon:overlai
   if(Weapon:name=="Flamethrower")
    src.icon_state="[src.Weapon:flck]"
    var/obj/A=new Weapon:ammo(src.loc)
    A:ownr=src
   else
    flick("[src.Weapon:flck]",src)
   Has_Control=0
   spawn(Weapon:chrgtm)
    if(name!="Flamethrower")
     src.overlays+=src.Weapon:overlai
     var/obj/A=new Weapon:ammo(src.loc)
     A:ownr=src
     if(src.Weapon:name=="Gravity Gun")
      sleep(10)
     if(hp>0)
      sleep(2)
      Has_Control=1

mob/var/oitems=0
mob/var/tmp/drtd=0
mob/var/tmp/flaming=0
var/t=0
obj/ammo/proc/Explode()
 for(var/obj/grass/O in src.loc)del(O)
 new src.effct(src.loc)
 for(var/obj/stage/O in range(1,src))del(O)
 new/obj/effect/rockt2/on(locate(src.x,src.y-1,src.z))
 new/obj/effect/rockt2/a(locate(src.x,src.y+1,src.z))
 new/obj/effect/rockt2/b(locate(src.x+1,src.y,src.z))
 new/obj/effect/rockt2/c(locate(src.x-1,src.y,src.z))
 new/obj/effect/rockt2/de(locate(src.x+1,src.y+1,src.z))
 new/obj/effect/rockt2/e(locate(src.x-1,src.y+1,src.z))
 new/obj/effect/rockt2/f(locate(src.x-1,src.y-1,src.z))
 new/obj/effect/rockt2/g(locate(src.x+1,src.y-1,src.z))
 del(src)
proc/Tug(atom/A , direction)
 var/g=A.dir
 var/h = 0
 if(step(A, direction) == TRUE)
  h = 1
 A.dir=g
 return(h)

proc/Tug_Away(mob/M,mob/N)
 var/Q = M.dir
 step_away(M,N)
 M.dir = Q
mob/proc/Fling()
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 up=1
 Gravity()
obj/items/proc/Fling()
 // Used for the gravity gun to fling things in the air.
 up=1
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 sleep(1)
 Tug(src,NORTH)
 Fall()

obj/stage/proc/Fall()
 var/up=0
 sleep(1)
 while(up==0)
  for(var/mob/M in range(1,src))
   if(M.loc==locate(src.x,src.y-1,src.z))
    if(M.hp!=55555555)
     M.hp=-652
     M.DCause="\blue [M]\black was crushed to death."
     M.density=0
     M.HPCheck()
  if(Tug(src,SOUTH)==TRUE)
   if(icon_state=="wb") icon_state="cracked"
   else if(icon_state=="wa")icon_state="wacked"
   sleep(1)
   for(var/obj/stage/Pillar/O2 in world)
    if(O2.x==src.x)
     O2.Fall()
  else up=1
 for(var/obj/items/O in world)if(O.swib==0)spawn(1){O.up=1;O.Fall()}
 for(var/mob/M in range(src))if(M.up==0){M.up=1;M.Gravity()}
mob/proc/On_Fire()
// for(var/obj/effect/fire/O in src.loc)del(O)
 if(src.hp>=60)
  r
 src.overlays+=new/obj/effect/burn
 spawn(100)
  if(hp>=0)
   hp=-42
   DCause="[src] has burned to death."
   HPCheck()
mob
 verb
  UseItem1()
   set category = null
   if(!src.Weapon)
    var/g=0
    if(g==0)
     for(var/obj/items/weapon/O in orange(0,usr))
      if(O && g == 0)
       g = 1
       usr.PickUp(O,3)
   else
    usr.Weapon()

  UseItem2()
   set category = null
   var/g = 0
   for(var/obj/items/other/O in usr)
    if(O.swib == 1)
     g = 1
     O.Use(usr)
   if(g==0)
    var/g2 = 0
    for(var/obj/items/other/Ob in orange(0,usr))
     if(Ob && g2 == 0)
      g2=1
      usr.PickUp(Ob,1)
  UseItem3()
   set category = null
   var/g = 0
   for(var/obj/items/other/O in usr)
    if(O.swib == 2)
     g = 1
     O.Use(usr)
   if(g==0)
    var/g2 = 0
    for(var/obj/items/other/Ob in orange(0,usr))
     if(Ob && g2 == 0)
      g2=1
      usr.PickUp(Ob,2)
  DropItem2()
   set category = null
   for(var/obj/items/other/o in usr)
    if(o.swib == 1)
     src.client.screen -= o
     src.contents -= o
     o.layer=OBJ_LAYER
     o.loc=usr.loc
     o.up=1
     o.swib=0
     if(o.hjump==1)
      tmomentum-=3
      ju--
     if(o.hjump==2)
      jpack=0
      src.overlays-=/obj/overlay/Jetpack
     o.Fall()
  DropItem3()
   set category = null
   for(var/obj/items/other/o in usr)
    if(o.swib == 2)
     o.layer=OBJ_LAYER
     src.client.screen -= o
     src.contents -= o
     o.loc=usr.loc
     o.up=1
     o.swib=0
     if(o.hjump==1)
      tmomentum-=3
      ju--
     if(o.hjump==2)
      jpack=0
      src.overlays-=/obj/overlay/Jetpack
     o.Fall()
  DropItem1()
   set category = null
   for(var/obj/items/weapon/o in usr)
    if(can_attack == 1)
     overlays-=src:Weapon:overlai
     Weapon=0
     src.client.screen -= o
     src.contents -= o
     o.layer=OBJ_LAYER
     o.loc=usr.loc
     o.up=1
     o.Fall()

 proc
  PickUp(obj/O,swibb)
   if(Has_Control==1)
    if((O in orange(0,src))&&!up)
     switch(swibb)
      if(1)
       O.screen_loc="4,1"
       O:swib=1
      if(2)
       O:swib=2
       O.screen_loc="5,1"
      if(3)
       client.screen+=O
       src.Weapon=O
       src.overlays+=O:overlai

     O.loc=src
     O.layer=MOB_LAYER+2
     if(O:hjump==1)
      tmomentum+=3
      ju++
     else if(O:hjump ==2)
      jpack=1
      src.overlays+=/obj/overlay/Jetpack
     src.client.screen+=O
   r


mob/var/swib=0
obj
 effect
  layer=MOB_LAYER+1
  icon='Special Effects.dmi'
  var/deld=0
  var/icno=""
  var/wat=0
  var/owner=null
  blood
   icno="blood"
   deld=4
  ablood
   icno = "ablood"
   deld = 4
  headblood
   icno="headblood"
   deld=4
  mblood
   icno="mblood"
   deld=4
  exhaust
   icno="exhaust"
   deld=3
  burn
   name="Fire"
   deld=40
   icon='Special Effects.dmi'
   icon_state="Fire"
  fire
   deld=1000000
   icon='Ammo.dmi'
   icon_state="Fire"
   New()
    spawn()
     Burn()
   proc
    Burn()
     dir=owner:q
     while(src)
      for(var/obj/grass/G in src.loc)
       spawn()
        G.Burn()
      for(var/mob/M in src.loc)
       if(M)
        M.hp-=5
        spawn()M.HPCheck()
        spawn()M.On_Fire()
      sleep(1)
  rockt
   icno="blast"
   deld=7

  rockt2
   icno="others"
   deld=7
   wat=1
   on
    wat=0
   a
    dir=NORTH
   b
    dir=EAST
   c
    dir=WEST
   de
    dir=NORTHEAST
   e
    dir=NORTHWEST
   f
    dir=SOUTHWEST
   g
    dir=SOUTHEAST
   New()
    ..()
    spawn(4)
     for(var/obj/items/O in src.loc)if(O.swib==0)spawn(1){O.up=1;O.Fall()}
     for(var/obj/stage/dirt/O in src.loc)
      del(O)
     for(var/obj/grass/O in src.loc)
      for(var/obj/grass/B in range(1,O))
       if(B.loc==locate(O.x,O.y+1,O.z))
        del(B)
      del(O)
     for(var/obj/stage/Pillar/O in src.loc)
      del(O)
     for(var/obj/stage/O2 in range(1,src))
      if(O2.x==src.x&&O2.y>=src.y)
       O2.Fall()
     for(var/obj/stage/Pillar/O2 in world)
      if(O2.x==src.x&&O2.y>=src.y)
       O2.Fall()
  beam
   deld=10
   icno="laser"
   icon_state="laser"
   b2
    icon_state="lb"
    icno="lb"
  New()
   spawn()
    flick("[icno]",src)
   spawn(3)
    if(wat==1)
     for(var/mob/M in src.loc)
      M.hp-=25
      M.DCause="\blue [M]\black was killed in an explosion."
      M.HPCheck()
     for(var/obj/powercell/O in src.loc)
      O.DCheck(2)

   spawn(deld)
    del(src)
 items
  var
   hjump=0
   swib=0
   tmp
    momentum=0
    up=0
  icon='Items.dmi'
  other
   proc/Use()
   First_Aid_Kit
    // Heals 5 hp when used.
    icon_state="Health"
    Use(mob/M)
     if(loc==M)
      M.hp+=5
      M.HPCheck()
      M.oitems--
      if(M.hp>=M.max_hp)M.hp=M.max_hp
      viewers(M)<<"[M] regains 5 points of health from a health pack."
      del(src)
     ..()
   Excavation_Drill
    // Digs a hole.  can be used to dig trenches to trap aliens and stuff.
    icon_state="Excavation Drill"
    Use(mob/M)
     if(loc==M)
      if(M.can_attack&&M.Has_Control&&M.up==0)
       M.can_attack=0
       M.Has_Control=0
       sleep(1)
       for(var/obj/stage/dirt/o in range(1,M))
        if(M.q==get_dir(M,o))
         sleep(6)
         if(o)o.Disintegrate()
       M.can_attack=1
       M.Has_Control=1
     ..()

   Document
    // Was going to be a mission objective early on, but no longer serves a purpose.
    icon_state="Document"
    Use(mob/M)
     if(loc==M)
      M<<"<i>It's something about recovered alien technology."
     ..()
   Nike_Air_Force_1_Supremes
    // Helps you jump high like Micheal Jordan.  Also helps cushon falls to a small extent.
    icon_state="Air Force One Supremes"
    hjump=1

   Jetpack
    // Lets you fly around.  You can't use some weapons while airborne.
    icon_state = "Jetpack"
    hjump = 2

  weapon
   screen_loc="2,1"
   var
    dmg=8
    ammo=/obj/ammo/Bullet // The ammo
    overlai=0 // what your overlay is
    chrgtm=0 // how long after use until projectile is fired
    flck="" // the icon after use
    reload=4 // how long to wait until you can fire again
   Knife
    // Basic Melee weapon.
    icon_state="Knife"
    overlai=/obj/overlay/Knife
    ammo=/obj/ammo/stab
    flck="STAB"
   Brass_Knuckles
    // Unfinished. Would turn fists in to a melee weapon with very fast recharge time.
   Shillelagh
    // Unfinished. Would have a range of 2 and would be slow, but would stun enemies as well as damage them.
   Pistol
    // Basic firearm.
    icon_state="Pistol"
    overlai=/obj/overlay/Pistol
    flck="SHOOT"

   Sniper_Rifle
    // Slow to hit but almost guaranteed 1 hit ko.  Only really useful in tunnels.
    icon_state="Sniper Rifle"
    overlai=/obj/overlay/Sniper
    flck="SNIPE"
    ammo=/obj/ammo/Sniper_Bullet
    chrgtm=21
    reload=25
   Dart_Gun
    // Kills in 3 hits no matter what manner of healing is used.
    icon_state="Dart Gun"
    overlai=/obj/overlay/Dart
    ammo=/obj/ammo/Dart
    flck="DART"
    chrgtm=6
    reload=6
   Rocket_Launcher
    // Blows up after it hits and does heavy damage to target and about half damage to adjacent units.
    // Is still very glitchy.
    icon_state="Rocket Launcher"
    overlai=/obj/overlay/Rocket
    ammo=/obj/ammo/Rocket
    flck="ROCKET"
    chrgtm=13
    reload=15
   Gravity_Gun
    // Flings enemies in the air, enemies may sustain heavy falling damage.
    icon_state="Gravity Gun"
    overlai=/obj/overlay/Gravity
    flck="GRAVITY"
    ammo=/obj/ammo/Beam
    chrgtm=3
    reload=12
   Shotgun
    // Self explanatory.  You can move while reloading.
    icon_state="Shotgun"
    overlai=/obj/overlay/Shotgun
    chrgtm=2
    flck="SHOTGUN"
    ammo=/obj/ammo/Pellets
    reload=16
   Flamethrower
    // Sets stuff on fire.  If you live the initial blast, you will still run around until you die.
    // You can't move while using it, and a very brief time after.
    // Is also a bit glitchy.
    icon_state="Flamethrower"
    overlai=/obj/overlay/Flamethrower
    flck="FLAME"
    chrgtm=1000000000
    ammo=/obj/ammo/Fire
    reload=25
   Lightning_Bolt_Gun
    // Unfinished.  Would summon a fractured bolt to hit everything near the target, but not the target itself.
   Explosive_Liquid_Hydrogen_Gun
    // Unfinished.  Would cause massive frostbite to targets, and anyone caught at the maximum range would catch fire.


    MouseDown(src)
     if(!usr.up&&loc==usr)
      if(name=="Flamethrower"&&!usr.flaming)
       spawn(1)
       usr.flaming=1
       usr.Attack()
    MouseUp()
     if(usr.flaming==1)
      usr.flaming=0
      if(usr.dir==EAST)usr.icon_state="EAST"
      else usr.icon_state="WEST"
      usr.overlays+=usr.Weapon:overlai
      usr.Has_Control=1
      usr.can_attack=1
      spawn(1)
      for(var/obj/effect/fire/O in world)
       if(O.owner==usr)
        del(O)
      for(var/obj/ammo/Fire/O in world)
       if(O.ownr==usr)
        del(O)

    MouseDrag()
     if(usr.flaming==1)
      usr.flaming=0
      if(usr.dir==EAST)usr.icon_state="EAST"
      else usr.icon_state="WEST"
      usr.overlays+=usr.Weapon:overlai
      usr.Has_Control=1
      usr.can_attack=1
      spawn(1)
      for(var/obj/effect/fire/O in world)
       if(O.owner==usr)
        del(O)
      for(var/obj/ammo/Fire/O in world)
       if(O.ownr==usr)
        del(O)
   DblClick()
    if(loc==usr)
     if(name!="Flamethrower")
      usr.Attack()
    else if((src in range(1))&&usr.Has_Control&&!up)
     if(usr.Weapon!=0)
      usr<<"You are already carrying a weapon."
      r
     src.loc=usr
     swib=2
     usr.client.screen+=src
     src.layer=MOB_LAYER+2
     usr.Weapon=src
     usr.overlays+=src.overlai
     viewers(src)<<"[usr] picks up the [src]"
 ammo
  icon='Ammo.dmi'
  var
   range=10
   dmg=1
   ownr=/mob
   effct=/obj/effect/blood
   q=5
  Bullet
   icon_state="Bullet"
   dmg=7
  Dart
   icon_state="Dart"
   dmg=2
   range=4
  Sniper_Bullet
   icon_state="Sniper Bullet"
   dmg=50
   range=165
   effct=/obj/effect/headblood
  Fire
   dmg=0
   range=5
   effct=/obj/effect/fire
  Rocket
   icon_state="Rocket"
   dmg=50
   range=15
   effct=/obj/effect/rockt
  stab
   icon_state=null
   dmg=8
   range=1
  Beam
   icon_state=null
   dmg=0
   range=6
  Pellets
   icon_state="Pellets"
   dmg=10
   range=9
  bite
   icon_state=null
   dmg=5
   range=1
  smash
   icon_state=null
   dmg=6
   effct=/obj/effect/mblood
  New()
   spawn()
    Target()
  proc/Target()
   for(var/mob/M in world)
    if(ownr==M)
     if(M.icon_state=="WEST")
      src.dir=WEST
     else src.dir=EAST
     dir=M.dir
   for(var/j=1,j<range,j++)
    Tug(src,dir)

    if(src.name=="Beam")
     var/g=0
     for(var/mob/M in src.loc)if(M)g=1
     if(j==range)g=1
     for(var/obj/O in src.loc)if(O.density==1)g=1
     var/obj/g2
     if(g==1)g2=new/obj/effect/beam/b2(src.loc)
     else g2=new/obj/effect/beam(src.loc)
     g2.dir=src.dir

    if(name=="Rocket")
     if(q>0)
      sleep(1)
      q--

    sleep(1)
    for(var/obj/stage/S in src.loc)if(S.density==1)j=range

    if(name=="Fire")
     if(src)
      var/obj/qw=new/obj/effect/fire(src.loc,src.dir)
      qw:owner=ownr
      if(j==range)
       qw.icon_state="End"
    else
     for(var/obj/effect/fire/O in src.loc)
      if(O) j=range
    if(name=="Beam")
     for(var/obj/items/O in src.loc)
      if(!O.swib)
       O.Fling()
       del(src)
    for(var/obj/powercell/O in src.loc)
     if(O)
      spawn()
       new src.effct(O.loc)
       O.DCheck(round(dmg/2))
      spawn()
       del(src)


    for(var/mob/M in src.loc)
     if(M.density==1&&name!="Fire")
      if(src.name=="Beam")
       M.Fling()
      if(name=="Pellets")
       var/qq=M.dir
       Tug(M,dir)
       M.dir=qq
       M.SHOTGUNNED = 1
      M.hp-=dmg
      if(M.Alien == 1)
       new/obj/effect/ablood(M.loc)
      else
       new src.effct(M.loc)
      if(M.hp<=0)M.DCause="\blue [M]\black was killed by \red <b>[src.ownr]<b>."
      if(name=="smash")
       Tug_Away(M,ownr)
      if(src.name=="Dart")
       M.drtd++
       if(M.drtd==3)
        spawn()
         del(src)
        M.Poison()
        M.Has_Control=0
      M.HPCheck(ownr)
      if(name=="Rocket")
       Explode()
      else del(src)
   if(name=="smash")
    step(ownr,dir)
   if(src.name=="Rocket") Explode()
   del(src)
obj/overlay
 layer=MOB_LAYER+1
 Pistol
  icon='Pistol.dmi'
 Knife
  icon='Knife.dmi'
 Sniper
  icon='Sniper.dmi'
 Dart
  icon='Dart.dmi'
 Rocket
  icon='Rocket.dmi'
 Gravity
  icon='Gravity.dmi'
 Shotgun
  icon='Shotgun.dmi'
 Flamethrower
  icon='Flamethrower.dmi'
 Jetpack
  icon='Jetpack.dmi'
  //layer=FLOAT_LAYER+1
obj/HUD/HPMeter
 icon='HP Meter.dmi'
 screen_loc="13,1"
mob/proc/Poison()
 while((hp>0)&&src)
  Has_Control=0
  icon_state="dead2"
  density=0
  hp-=2
  sleep(15)
  HPCheck()
mob/proc/HPCheck(mob/Killer)
 // Handles HP and death too.  The medals were planned for later down the line.
 if(src.Alien == 0)
  for(var/obj/HUD/HPMeter/m in src.client.screen)
   if(hp<=0)m.icon_state="10"
   if(hp>0)m.icon_state="9"
   if(hp>5)m.icon_state="8"
   if(hp>10)m.icon_state="7"
   if(hp>15)m.icon_state="6"
   if(hp>20)m.icon_state="5"
   if(hp>25)m.icon_state="4"
   if(hp>30)m.icon_state="3"
   if(hp>35)m.icon_state="2"
   if(hp>40)m.icon_state="1"
   if(hp>45)m.icon_state="0"
   if(drtd>=3)m.icon_state="11"
   if(drtd>=3&&(hp<=0))m.icon_state="12"
  if(hp<=0)
   overlays=null
   spawn(1)Gravity()
   spawn(4)Gravity()
   if(drtd>=3)
    DCause="\blue [src]\black has died from \red <b>Curare Poisoning<b>."
    drtd=-1
   if(hp!=55555555)
    world<<DCause
   Has_Control=0
   if(hp==-652)icon_state="obliterated"
   if(hp==-42)
    icon_state="burned"
   else icon_state="dead"
   density=0
   hp=55555555
   for(var/obj/items/O in src)
    O.loc=src.loc
   spawn(35)
    Erase()
    r
 else
  if(Alien == 1)
   if(src.hp <= 0)
    icon_state = "dead"
    density = 0
    spawn(90)
     del(src)
 if(icon_state == "dead")
  if(Killer.client)
   Killer.Kills ++

	  var/params = list("Kill Count"=Kills)
	  world.SetScores("[Killer.key]", list2params(params))


	  world.SetScores(src,"Kill Count"="Kill Count"+1)
	  switch(Killer.Kills)
	   if(1)
	    Killer.Give_Award("Killer")
	   if(2)
	    Killer.Give_Award("Double Killer")
	   if(3)
	    Killer.Give_Award("Serial Killer")
	   if(4)
	    Killer.Give_Award("Mass Murderer")
	   if(5)
	    Killer.Give_Award("Soldier")
	   if(6)
	    Killer.Give_Award("Private First Class")
	   if(7)
	    Killer.Give_Award("Public First Class")
	   if(8)
	    Killer.Give_Award("Sergeant")
	   if(9)
	    Killer.Give_Award("Killing Machine")
	   if(10)
	    Killer.Give_Award("Decimator")
	   if(15)
	    Killer.Give_Award("Colonel")
	   if(20)
	    Killer.Give_Award("Field Marshall")
	   if(50)
	    Killer.Give_Award("Destructinator")
	   if(100)
	    Killer.Give_Award("Killbot")
	   if(155)
	    Killer.Give_Award("War Mongler")
	   if(300)
	    Killer.Give_Award("Al Megrahi")
	   if(500)
	    Killer.Give_Award("Terrorist")
	   if(1000)
	    Killer.Give_Award("Angel of Death")
	   if(2000)
	    Killer.Give_Award("Angel of More Death")
	   if(4000)
	    Killer.Give_Award("Genocide")
	   if(8000)
	    Killer.Give_Award("Megacide")
	   if(16000)
	    Killer.Give_Award("Regicide")

