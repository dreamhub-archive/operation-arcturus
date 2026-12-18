// Pretty much whatever doesn't fit elsewhere.
mob
 player
 var
  tmp
   up=0
   momentum=0
   tmomentum=6
   hp=50
   max_hp=50
   can_attack=1
   Has_Control=1
   Weapon=0
   teamspeak=0

  Kills = 0
  Deaths = 0
  Wins = 0
  Losses = 0
  Steps = 0
 icon='Defender.dmi'
 Login()
		var/savefile/F = new(client.Import())
 	if(F)
			Read(F)
  world<<"[src] has logged in."
  src<< "Press 1-3 to pick up an item you are on top of, or to use it.  Shift + 1-3 to drop it."
  src.icon_state="EAST"
//  for(var/obj/items/o in world)world<<o
  src.invisibility=1
  src.Has_Control=0
  loc=locate(7,7,2)
  client.show_popup_menus = 0
 Logout()
  world<<"[src] has logged out."
		var/savefile/F = new()
		Write(F)
		client.Export(F)
  if(src.team==1)
   team1--
  if(src.team==2)
   team2--
  ..()
var
 Game=0
 Time=600
 team1=0
 team2=0
 players=0
mob
 var
  team=0
obj
 Barrier
  density=1
  icon='BG.dmi'
  icon_state="Barr"
  layer = 5
 Arcturus
  scrnfade
   layer = 6
   icon = 'Special Effects.dmi'
  border
   icon = 'Special Effects.dmi'
   icon_state = "bg"
  title
   density = 1
   icon='scrnshot1.png'
  observe
   layer = 7
   icon='Observe.bmp'
  help
   layer = 7
   icon='Help.bmp'


  Join_Raiders
   layer = 7
   icon='joinraiders.png'
   DblClick()
    if(usr.team==0)
     if(team1<5)
      team1++
      usr.team=1
      players++
      if(Game==0)
       world<<"[usr] joins the waiting list on the Raiders' side."
       GameCheck()
      else
       usr.Initialize()
       if(team2 == 0 && team1 == 0)
        world << "<i>The game countdown will begin when at least one person is on each team.</i>"
      if(Game == 0)
       spawn() GameCheck()

     else {usr<<"The raiders' side is full.";r}

  Join_Defenders
   icon='joindefenders.png'
   layer = 7
   DblClick()
    if(usr.team==0)
     if(team2<5)
      team2++
      usr.team=2
      players++
      if(Game==0)
       world<<"[usr] joins the waiting list on the side of Project Arcturus."
       GameCheck()
      else
       usr.Initialize()
       if(team1 == 0)
        world << "<i>The game countdown will begin when at least one person is on each team.</i>"
     else {usr<<"Project Arcturus's side is full.";r}
mob
 proc
  Initialize()
   if(src.team == 2)
    world<<"[src] joins Project Arcturus."
    icon = 'Defender.dmi'
    loc=locate(75,47,1)
   invisibility=0
   Has_Control=1
   client.screen += new/obj/HUD/bg/a
   client.screen += new/obj/HUD/bg/b
   client.screen += new/obj/HUD/bg/c
   client.screen += new/obj/HUD/bg/q
   client.screen += new/obj/HUD/bg/e
   client.screen += new/obj/HUD/bg/f
   client.screen += new/obj/HUD/bg/g
   client.screen += new/obj/HUD/bg/h
   client.screen += new/obj/HUD/bg/i
   client.screen += new/obj/HUD/bg/j
   client.screen += new/obj/HUD/bg/k
   client.screen += new/obj/HUD/bg/l
   client.screen += new/obj/HUD/bg/m
   client.screen += new/obj/HUD/bg/weap
   client.screen += new/obj/HUD/bg/item1
   client.screen += new/obj/HUD/bg/item2
   client.screen += new/obj/HUD/HPMeter
   client.screen += new/obj/HUD/teamspeak

   Gravity()
  Erase()
   if(team==1)
    team1--
   else team2--
   team = 0
   icon = null
   Has_Control = 0
   density = 1
   icon_state = "EAST"
   invisibility = 101
   client.screen = 0
   loc=locate(7,7,2)
obj
 background
  layer = TURF_LAYER-1
  icon = 'sky.dmi' // 32x32 icon
  screen_loc = "SOUTHWEST,NORTHEAST" // stretch it over the entire screen


proc
 GameCheck()
  if(team1>0 || team2>0) // Switch to &&
   Game = 1
   world<<"Game will begin in 30 seconds.."
   for(var/mob/M in world)
    if(M.team)
     M.Initialize()

   world<<Countdown()
  else world<<"The game countdown will begin when at least one person is on each team."
 Countdown()
  var/c=1
  while(c<300)
   if(team1>=1||team2>=1)
    c++
    sleep(1)
   else break
  if(c==300)
   world<<"The raid is beginning!  The defenders must protect the fusion bubble until dawn!"
   for(var/obj/Barrier/o in world)del(o)
   Game=1
   for(var/turf/sky/t in world)
    flick("d",t)
   Gipp=Time
   world<<TimeProc()
 TimeProc()
  while(Gipp>0)
   Gipp--
   for(var/turf/sky/T in world)
//    var/icon/I = T.icon
//    I.Blend('day.dmi',function=ICON_ADD)
//    T.icon = I
   sleep(10)
  world << "<font size = 6 color = blue><b>Game Over!</font>"
  sleep(25)
  world<<" The Defenders have successfully protected the fusion bubble!"


  spawn(60)
  world.Reboot()


var/Gipp=0
mob/Stat()
 if(Game==0)
  stat("No game in progress.")
 else
  if(Time>=1)
   stat("Time Remaining: [Gipp] seconds.")
  else stat("Time Remaining: 2.14748e+999 seconds")
 stat("<br><br>Raiders:<br>")
 for(var/mob/Ma in world)if(Ma.team==1)
  stat("[Ma]")
 stat("<br><br>Defenders:<br>")
 for(var/mob/Me in world)if(Me.team==2)
  stat("[Me]")
 stat("<br><br><b>Watching:</b><br>")
 for(var/mob/M in world)if(M.team==0)
  stat("<small>---[M]</small>")
 winset(src,"info1",null)
