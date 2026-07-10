#set text(font: "Noto Sans", size: 11pt, lang: "en")
#set par(justify: true)
#set list(marker: image("images/icons/bullet.png", height: 1em))

#place(center + horizon, 
  image("images/warzone.png")
)

#set page(
  footer: context [
    #set text(fill: gray)
    Warzone Open Rules Manual 
    #h(1fr)
    #counter(page).display(
      (..nums) => "Page " + nums
        .pos()
        .map(str)
        .join(" / "),
      
      both: true,
    )
  ]
)

#show link: underline
#show link: emph
#show title: set text(size: 1.4em)
#show title: set block(below: 0.3em)
#show heading.where(level: 1): set text(size: 1.4em)
#set par(spacing: 6em)

#show heading: smallcaps

#place(
  top,
  float: true,
  scope: "parent",
  [
    #title[WARZONE OPEN RULES] <introduction>
    #rect(
      width: 100%,
      fill: rgb("#dbdbdb")
    )[
      #pad(x: 2pt, y: 2pt, smallcaps[== complete manual, revision 14/0])
    ]
  ]
)

#set par(spacing: 0.5cm)

#let img(path) = {
  block(clip: true, radius: 8pt, image("images/" + path, width: 100%))
}

#let head(title, subtitle) = {
  pagebreak()
  heading(title, level: 1)
  
  block(below: 2em, above: 0.0em)[
    #show text: smallcaps
    #heading(subtitle,
      level: 2,
      numbering: none,
      outlined: false,
      bookmarked: false,
    )
  ]
}

#let inset(body) = {
  pad(x: 10pt)[
    #body
  ]
}

#let padcol(count, body) = {
  columns(2)[
    #inset(body)
  ]
}

#let icon(icon, label) = {
  box(
    height: 1em, 
    clip: false, 
    baseline: 10%, 
    image("images/icons/" + icon, height: 1.25em, alt: label)
  )
}

#let lucky() = icon("dice_2.png", "A die with a number '2' on it")

#padcol(2)[

    Warzone is a table-top strategy game where you compete for resources and territory. All you need to play is a automatic pencil, eraser (preferably small or also automatic) a single K6 dice and a notebook with grid paper where the game map will be located.
    
    The main goal of the game is to survive, everything else is just a mean to an end. But the neat part is that there is no winning, or losing for that matter. Countries may rise and fall but players are never considered 100% gone, every country can be resurrected if there is a will to do so. This game is about the journey, the politics, and the betrayals along the way, not the goal. Victories feel great and defeats personal and soul crashing. Play at you own (and you friendships) risk, and expect to get stabbed in the back. 
    
    The last player in a round (the one who does their turn last) is the Game Master, contrary to some other games they are not responsible for much. To their duties belong executing trades, incrementing the turn counter, as well as making sure people don't fight outside the game.
    
    Every player has to choose a symbol from the top row that will identify them (the ones in the bottom row show how a unit of that symbol looks with armor equipped). 
    
    #img("symbols.png")
    #colbreak()
    
    To start playing you will also need a map, you can either use on of the publicly available ones and copy it into your notebook, or design your own, but know that it's not so simple to do right. After the map is drawn put away your pen you won't need it anymore everything after that point should be done with a pencil. 
    
    #img("test.png")
    
    You can use the table of contents below to jump to a relevant section. Thanks for playing Warzone!
    
    #v(1em)
    #outline(title: none, depth: 1)
  

]

#head("GETTING STARTED", "the basics of the game") <basics>

#inset()[

  The two main resources you will need to manage are (the creatively named) _Materials_ and _Units_. Every turn you can summon one new unit (for example #icon("infa_unit.png", "Infa Unit")) from your capital (#icon("infa_capital.png", "Infa Capital")) inside your country borders.
  
  #columns(2)[
    
    #img("country_diagram.png")
    #colbreak()
      
    New units can only be summoned inside your country at most 10 tiles (you can count diagonally) from the capital and must follow normal unit movement rules.

    Learn how to move your units in the #link(<units>)[units] chapter. 
      
  ]
  
  The second resource - materials - can be obtained by building mines on top of deposits #icon("mine_build.png", "Building a mine on a deposit") (this can be done for free) increasing the income field in your statistics. 
  But to do that you will need to take over the land they are on, by colonizing it. 
  
  #columns(2)[
    
    #img("colonize.png")
    #colbreak()
      
    The unit you select to colonize with must have been standing there at the end of the previous turn (you cannot colonize with a moved or freshly summoned units) but you can still move it after colonizing or shot with it at any point. 
      
  ]
  
  #columns(2)[
    
    #img("colonize_areas.png")
    #colbreak()
      
    After you made the selection and announced it to other players roll the D6 dice. 
    If the number is odd your unit dies (unless it has armor - then it just losses it). 
    Additionally if you roll #lucky() you gain extra terrain according to the "large" pattern. 
      
  ]
  
  #columns(2)[
    
    #img("colonize_after.png")
    #colbreak()
      
    The border after rolling #lucky() and moving the unit 2 tiles right. 
    Remember that you can only colonize once per turn and that you cannot take over the territory of other countries (there is a separate colonization method for that). 
    Learn more in the #link(<colonization>)[colonization] chapter.
      
  ]
  
  You can also sometimes find Surface Deposits (#icon("surface_deposit.png", "Surface Deposit")) on the map, once they are inside your country you can, at any point, erase them and add 2m (2 Materials) to your warehouse per each tile.

  At the beginning of every turn add the income from your mines to the warehouses (see #link(<statistics>)[statistics]). If not everything fits the excess is lost, so be sure to have enough storage space for your materials by building a warehouse as soon as posible. You can learn about buildings in the see #link(<buildings>)[buildings] chapter.
  
  Remember to always summon new units, not summoning a unit is always a mistake, you need a lot of units to colonize, protect your country, and wage wars.
  
]

#head("STATISTICS", "player statistics") <statistics>

#inset()[

  Statistics are a separate from the main map page or section where all the information about the resources held by all players is stored. They are public for all to see and for you to modify. 
  Every player is given a row similar to the one below:

  #img("stats.png")

  #columns(2)[
  
    - *A* is for ammunition
    - *Z* is for armor
    - *B* is for bombs
    - *N* is for nuclear weapons
    - *U* is for uranium
    - *R* is for dirty bombs
    - The number after the plus sign is the income (the number of material mines)
    - The number between the square brackets is the material count in "local warehouse"
    - "Xam Empire" is the country name
    - "Bob" is the player name
    - The arrow in the top-right corner is described in more details in the #link(<trading>)[trading] chapter.
  
    #let boxed(body) = box(height: 1em, width: 1.2em, clip: false, align(horizon + center,  rect(height: 1.1em, width: 1.1em, body)))
  
    And the boxed #boxed("1") followed by  "13" indicates 13 materials in non-local warehouse \#1. 
  
    #colbreak()
    
    Your statistics sections doesn't need to looks _exactly_ like this, but it will probably be quite similar. 
    
    All the resources (apart from the materials stored in non-local warehouses) are tied to the player not the country, which means that you cannot be robbed of them even when your whole country is conquered. 
    
    If your country is conquered the warehouse section of the row should be crossed out with a large X like so: (as with the rest of the game use a pencil not a pen!) 
    
    #img("stats_crossed.png")
  
  ]

  === warehouses

  Your local warehouse has the maximum capacity of 10 by default, and 20 if you bought the capacity upgrade in the parliament (#icon("parliament.png", "Parliament")). To be able to build more expensive buildings you will need something a bit more roomy - a fully-fledged warehouse, learn more about that in the #link(<buildings>)[buildings] chapter. 

  You can freely move materials between all your warehouses at any point of your turn. This can be useful if one of your warehouses is at risk of being conquered or destroyed.

]

#head("BUILDINGS", "list and description of all buildings") <buildings>

#let building(path, name, cost) = {
  box(height: 3.2em,
    grid(
      columns: 2,
      rows: (1fr, 1fr),
      gutter: 0pt,
      
      grid.cell(
        rowspan: 2,
        image("images/icons/" + path, height: 100%),
      ),
      rect(stroke: none, name),
      rect(stroke: none, cost),
    )
  )
}

#inset()[

  You can build buildings only inside of your country, all buildings require some amount of materials to construct. 
  When you construct any structure (like a factory, warehouse or bridge) you can use it starting with the next turn - 
  the building is considered working right after you end your turn. (This detail can make a big difference, for example, when it comes to Shields!).
  Also note that buildings cannot be moved after you place them (of course as long as you didn't end your turn it's fine to change your mind about anything). 
  You can't build on units, move them out of the way first if you want to construct something where they stand.
  
  You can demolish buildings to immediately (in the same turn) get back 40% of their 
  original price (rounded down) but only if they are not in use (you can't demolish a factory while also producing ammunition) AND you have 
  to have some space to store the materials - you can't destroy a building if *none* of the materials would fit into any warehouse.

  #building("warehouse.png", "Warehouse", "10m")
  
  Allows you to store up to 100m. Every warehouse has a unique for its country number (from 1 to 9) in the empty slot on its right side. See #link(<statistics>)[statistics] 
  to learn how to denote materials being stored in one. You can have a maximum of 9 warehouses, and if by some chance you happen to gain more it immediately collapses
  and the contents are lost. You cannot demolish a non-empty warehouse, but it can be destroyed by your enemies, so be careful!
  
  Warehouse is usually the first building you will want to construct as it allows you to hold more than 10 materials, it is also one of the few buildings you are allowed to rotate sideways when placing.
  
  #building("factory.png", "Factory", "10m")
  
  Allows you to produce ammunition (1a for 1m) and armor (1z for 1m). One factory can produce 2 things per turn, the produced articles are immediately available for use (in the same turn). 
  
  #building("parliament.png", "Parliament", "10m")
  
  Allows you to buy upgrades, those upgrades will works as long as you have at least one parliament in your country. 
  See the list of available upgrades in the #link(<upgrades>)[upgrades] chapter. When you loose the parliament you do not loose your upgrades, but they do deactivate until you can get a new parliament.
  
  #building("bomb_factory.png", "Bomb Factory", "20m")
  
  Allows you to produce bombs (1b for 10m), nuclear weapons (1n for 100m + 1u), and dirty bombs (1r for 1b + 1u). One bomb factory can produce 1 thing per turn, the produced articles are NOT immediately available for use, they are considered ready right after your turn ends. 
  
  Bomb factories work with very volatile materials and explode when destroyed (you can still demolish them just fine). When exploding they destroy all neighboring tiles. Look at the "Safe Refining" parliamentary upgrade to avoid this.
  
  #building("launcher.png", "Rocket Launcher", "20m")
  
  Allows you to shot others (or yourself) with bombs (b), nuclear weapons (n), and dirty bombs (r) if they are within range (you can count diagonally) of 10 tiles on a A5 map, 20 tiles on a A4 map, 30 on a A3 one, and so on. One launcher can be used once per turn.
  
  #building("shield.png", "Shield", "20m")
  
  A shield is used to protect yourself from bombings coming from abroad, it can shoot down bombs both normal and dirty, but is powerless against incoming nuclear warheads. When a bomb enters the protected area and the owner of the shield _wants_ to shoot it down one bomb will be used up and the incoming bomb will be destroyed. 
  
  #columns(2)[
    
    #img("shield_diagram.png")
    #colbreak()
    
    Shield protects an area in Manhattan distance of 5 tiles from itself (marked on the image with a gray line). Be aware that because of the way bombs work even though the #icon("bomb_factory.png", "Bomb Factory") is inside the protected area it can still be destroyed by shooting the *A* point. To make sure your buildings are safe place them at a distance of 4 tiles from the shield, like the two factories.
    
    It's usually a good idea to plan where you will place your shield before placing the other buildings to get them all under its umbrella.
  
  ]
  
   #building("harbor.png", "Harbor", "10m")
  
  Allows you to construct new ships and place them on the neighbouring water tiles.
  When building a harbor it must be placed next to at least one tile of water.
  Ships on water tiles neighbouring with a harbor are to be considered _docked_.
  For more information about using ships see the #link(<water>)[water] chapter.
  
  #building("infa_city.png", "City", "100m")

  You can summon a new unit every turn from it in the same way you do it from the capital. Also similarly to capitals it cannot be destroyed by shooting with ammunition nor bombing, only a nuclear strike can destroy it. It cannot be demolished once build. When occupied it grants control over some of the terrain surrounding it. 
  Cities can be used to connect a colony with the rest of the country, learn more in the #link(<cities>)[cities] chapter. 

  #building("infa_fortress.png", "Fortress", "50m")
  
  Works similarly to cities but doesn't allow for new units to be summoned. You can upgrade it to a city later by paying an additional 60m. 
  Unlike cities, you cannot move your capital there, learn more in the #link(<cities>)[cities] chapter. 

  #building("pier.png", "Pier", "5m")
  
   Piers are a 1x1 structure that can be built on water, with one side touching the land. They are used to connect a colony with the rest of the country. 
  It can also be constructed extraterritorially by your ships. When built, it automatically grants you
  one tile of terrain (the piece of land it faces). If that piece of terrain is taken from you by 
  another player, the symbol on the pier changes, and the pier stops being yours. 
  Ships on water tiles neighbouring with a pier are to be considered _docked_.
  Learn more in the #link(<water>)[water] and #link(<colonies>)[colonies] chapters.

]

#head("OTHER STRUCTURES", "structures that are not quite buildings") <structures>

#inset()[

  There are also some other structures you are able to build that are not buildings in the traditional sense such as railroads and bridges. In most aspects they behave in the same way as all the other buildings. 
  
  #columns(2)[
  
    #img("railroad.png")
    #colbreak()
    
    == railroads
    
    Allows you to "teleport" units between connected stations (as on the image) you can exit a station only by the walls not connected to rails. Station costs 2m, and a piece of rail 1m. You can connect rails to bridges. 
  
  ]
  
  #columns(2)[
  
    #img("bridge.png")
    #colbreak()
    
    == bridges
    
    As opposed to railroads it has to be build in one go, and is considered a single structure. It cannot cross other bridges or turn. The maximum bridge length is 5 tiles. One tile costs 2m. When a single tile of a bridge is destroyed the whole bridge collapses.
  
  ]
  
  #columns(2)[
  
    #img("fortifications.png")
    #colbreak()
    
    == fortifications
    
    From left to right, fences (Fence) 1m, walls (Wall) 3m, and coastal defenses (Coastal Defenses) 2m. Learn more in the units and #link(<water>)[water] chapters. A fence can be upgraded to a wall by paying 2m. 
  
  ]
  
  #columns(2)[
  
    #img("mines.png")
    #colbreak()
    
    == mines
    
    Mines can only be build on top of deposits. Uranium mines cost 10m and produce a single piece of uranium when build, they also cannot be demolished. Red arrows show what happens when a mine is destroyed. 
  
  ]
  
  Railroads can be build one tile at a time - you can always add some more rails and more stations but bridges are considered a single structure and have to be build in one go. 
  
  Bridges also work as rails when connected to a rail network, you can use them link stations on two different lands and traverse even larger distances.

]

#head("COLONIZATION", "the two ways of taking things away") <colonization>

#inset()[

  The basics of using colonization where outlined in the #link(<basics>)[basics] chapter, here it will be described in more detail. To colonize with a unit that unit doesn't necessarily have to stand at the border, for example it can stand one tile away but then your only chance to gain anything with such a unit to to roll a #lucky(). Remember that borders don't connect diagonally! 

  There are two types of colonization: _normal_ - used to take territory that didn't belong to anyone else before, and _military_ that can be used to steal (or as some may call it "justly regain") territory owned by other players. 

  #columns(2)[
  
    #img("extra_tiles.png")
    
    This can sometimes cause players to gain extra tiles due to someone else's colonization.
    
    #colbreak()
    
    After colonization _some_ neighboring tiles (marked green) should be additionally granted (see green arrows) if they are not already owned.
    
    - To player A if they border with player A from 1 side, and with blocked tiles (water, lava, etc.) from the other 3
    - To player B if they border with player A from 1 side, and with player B from the other 3
    
  
  ]

  /*
  
  If after colonization any of the neighboring tiles (touching vertically or horizontally) itself only neighbors with tiles that can't be colonized (like water, lava, radiation, or the map border), or from one side with anther player and from three others with you, but is itself not owned by anyone then that tile should be granted to you additionally. 
  */  
  
  #columns(2)[
  
    #img("encircle.png")
    #colbreak()
  
    If you manage to encircle some territory (that is - there is a ring of your territory around it, be it with normal or military colonization) you gain all of it, unless the territory belongs to another player and has a city, fortress or the country capital inside. The encircled territory can contain some blocked tiles like water, lava, or radiation. 
  
  ]
  
  The military colonization can be used to completely conquer a nation (see chapter #link(<cities>)[cities]), but it does have a price - it requires a payment of 2 ammunition to perform.
  
  Other than the cost it works very much in the same way the normal colonization does, but can't be used to gain any "not owned" territory (that can only be done with normal colonization). Military colonization is also blocked by units of other players - you can't gain the tiles on which the units are located nor the ones behind them (that could potentially apply if you were to roll a #lucky()). 

  == bridges
  
  If you colonize at the end of a bridge you will also be able to gain tiles on the other side, notice that you gain tiles around the colonizing unit as per-usual. If the #icon("cross_unit.png", "Unit of The Cross") was to roll a #lucky() they would also get the tile marked with a pink dot. This mechanic also works with military colonization. 

  #columns(2)[
  
    #img("colonize_bridge_1.png")
    #colbreak()
    #img("colonize_bridge_2.png")
  
  ]

]

#head("BOMBS", "deadly fireworks") <bombs>

#inset()[

  This chapter depicts how bomb explosions work, to learn how to send those bombs to their target see the Rocket Launcher (#icon("launcher.png", "Rocket Launcher")) in the #link(<buildings>)[buildings] chapter. 
  
  The tiles marked black inside of the pattern on those drawings are covered with radiation after detonation, all other ones are just destroyed. When even a single tile of a building is destroyed the whole building is as well. 
  
  Radiation is only ever placed on non-water/non-lava tiles that can be destroyed by normal detonation. 
  If you shoot a city (or capital) with a dirty bomb, the radiation won't be placed on the city; the same applies to nuclear warheads.
  
  #v(1em)
  
  #columns(2)[
  
    #img("bomb_normal.png")
    #colbreak()
    
    == normal bomb
    
    Destroys a relatively small area and creates no radiation. 
  
  ]
  
  #columns(2)[
  
    #img("bomb_dirty.png")
    #colbreak()
    
    == dirty bomb
    
    Destroys the same area as a normal bomb but completely covers is with radiation. Can be used to destroy material mines of the enemy for good.  
  
  ]
  
  #columns(2)[
  
    #img("bomb_nuclear.png")
    #colbreak()
    
    == nuclear warhead
    
    Destroys an enormous area and covers a large part of it with radiation, a direct strike of this fat boy can destroy entire cities and the capital in nuclear flames. Learn more in the #link(<cities>)[cities] chapter. 
  
  ]

]

#head("UNITS", "moving and shooting") <units>
  
#inset()[
  
  Every unit can either move or shoot every turn. You can also equip or unequip armor from any unit within your borders at any point of the turn. 
  
  == moving
  
  Every unit has 5 movement points available (or 6 if you have a parliament and the "tactical maps" upgrade - learn more in the #link(<upgrades>)[upgrades] chapter). 
  When you are moving a unit, every time you _enter_ a tile you subtract an appropriate number of movement points, if the resulting number is negative you cannot enter that tile. 
  
  Inside of your borders every tile is worth 1 movement point, and outside 2 movement points. If your starting position is on a tile owned by a player and the ending one is on a no man's land then that unit needs to have an armor equipped to be able to perform that move (if you start from no man's terrain and end on it that requirement is not present). You can cross a no man's terrain with a unarmored unit if you don't stop there. 
  
  You can't move any units though anything drawn on the map except for your other units, your capital, cities, fortresses, and rails. 
 
  #columns(2)[
  
    #img("mountains.png")
    #colbreak()
    
    == mountains
    Every time you cross the brown line (a level) the unit needs to stop at the very next tile, and the tiles with a brown line though the middle (slopes) have to be considered untraversable like lava or water. 
  
  ]
  
  #columns(2)[
  
    #img("rails_and_bridges.png")
    #colbreak()
    
    == railroads and bridges
    Railroads and bridges can essentially be treated as teleports. A unit can be moved from one of the tiles marked on the image to any other one of the same color. Look at the image on the left to see how a unit can be moved using a railroad. A unit cannot teleport between the tiles around a single station - two stations are needed. 
  
  ]
  
  == shooting
  
  Every unit can shoot once per-turn, there is no limit on how many units can shoot every turn. Every shot costs 1 ammunition. It's usually a good idea to have at least 20 ammunition on hand, as large conflicts can require a lot of it. To lower the impact of the initial attack it's a good idea to protect your borders with not only units but also fortifications.
 
  Every unit has a shooting range of 2 tiles (as marked on the image below). But you can't shoot through other units (yours or not) nor through fortifications or any other structures and buildings (with some exceptions mentioned later). 
  
  #columns(2)[
  
    #img("shooting_range.png")
    #colbreak()
    
    The shooting range. The diagram on the right shows valid targets with green (#icon("factory.png", "Factory"), #icon("fence.gif", "Fence"), two triangles) and some invalid (unreachable) ones in red. 
  
  ]
  
  Armored units survive being shot, they just lose their armor, the next shot will however kill them. So to kill a armored unit you would need to shot twice from two different units. Remember that you can only equip armor while inside your borders. 

  #columns(2)[
  
    #img("shooting_fortifications.png")
    #colbreak()
    
    == fortifications
    The image on the left shows who the circle can shoot during their turn with green and who not with red. Fences block shooting in both directions while walls only in one. Remember that if a fortification is on your territory you can first demolish it and then shoot. 
  
  ]
  
  == attacking buildings
  
  You can destroy buildings of your enemy (or your own if you want) by shooting them *3 times in one turn* with your units. There are some exceptions that require less ammunition to destroy. Some structures like the City, Fortress, and the Captital, can't be attacked. 
  
  Those structures require only 2 ammunition to destroy: 
    - Piers
    - Bridges (you need to be shooting the same tile!)
    - Mines (of any type)
    
  And those require only 1 ammunition to destroy:
    - All fortifications
    - Rails (single piece)
    - Railway stations

]

#head("WATER", "water and lava") <water>

#inset()[

  The most basic way of getting over bodies of water is the bridge. It has a maximum length of 5 (or 10 with an upgrade) and has to be build in one go. It allows one to connect two shores in a straight line. A peculiar fact about the bridge is that its ownership (who can demolish it) is determined by the ownership of both edges. If one end of it is owned by one player and other by another the bridge cannot be demolished by either of them. You can only demolish a bridge if you own both sides or if one of the edges is connected with no man's territory. A good way of blocking a bridge from being build is making coastal defenses as you can't connect a bridge to a shore that has them build. 
  
   Lava is similar to water, just slightly more red. There is no way to traverse lava pools, so don't even try.

  == ships
  
  Ships are made in a #icon("harbor.png", "Harbor") and can move on water. The table below shows the maximum amounts of goods that can be stored on a war ship of given tier. The ships of tier 1 and 2 can be upgraded after being build to tier 2 and 3 respectively by paying 5m while docked in a Harbor (#icon("harbor.png", "Harbor")). You can upgrade the ships of other players. 
  
  #table(
    columns: 8,
    inset: (x: 10pt),
    align: horizon,
    fill: (x, y) => if y == 0 { rgb("#d5d5d5") },
    stroke: 1pt,
    
    table.header(
      [*Tier*], 
      [*Price*], 
      [*Speed*], 
      [*Units*], 
      [*Bombs*], 
      [*Armor*], 
      [*Ammo*], 
      [*Name*]
    ),
    
    "1",  "5m", "3",  "5", "0", "1",  "5",  "Corvette",
    "2", "10m", "4", "10", "1", "2",  "5",   "Frigate",
    "3", "15m", "5", "10", "2", "4", "10", "Destroyer",
  )
  
  *Building:* When a ship is constructed it must be placed touching the harbor so that it is docked, it can then be used starting with the next turn. Every ship is marked on the map with a number,  that number must correspond to a entry in the _ship list_. With each new ship pick a number larger by one, there is no limit on how large this number can get (ship numbers can have multiple digits). 
  
  *Actions:* A ship can do one of two things: shoot or move, similarly to units. If a ship doesn't shoot it also has the option to land troops, build a pier, and move resources (only when docked/next to another ship) either after or before moving. A ship is considered docked when it touches a pier or harbor. 

  #columns(2)[
    
      #img("ship_docked.png")
      #colbreak()
      
      Shown in red are the undocked ships, and in green the docked ones. A single structure can have multiple ships docked at the same time.
    
  ]

  *Damage:* When a ship is hit with ammunition it loses 1 armor, when that runs out it loses one tier (and all the resources that don't fit anymore) when the tier gets to 0 the ship sinks. If a bomb (or torpedo) hits a ship it immediately sinks.

  *Movement:* Ships can move only on water tiles _(duh!)_ it can swim under bridges but can't stop there, it can however both swim though and stop on tiles with coastal defenses. The number of tiles a ship can traverse in a single turn is determined by its speed value from the table above.
  
  *Defences:* A ship _can_ stay on the same water tile the coastal defenses are located. but it can't land units nor build a pier there. Remember that there can be multiple coastal defenses on one water tile (up to the theoretical 4) but that is still treated as a single structure and can be destroyed with a single ammunition.
  
  *Landing:* Landing can be performed only when the ship touches land (no coastal defenses between them). It allows you to get max 4 units from the ship onto the ground 1 tile (with diagonals) from the ship. You can also load max 4 units from those tiles back onto the ship, players without a country can also exchange resources with units standing in this area and the ship.
  
  *Piers:* A ship can build a pier next to itself. When you build a pier it automatically grants you 1 tile of territory, irrespective of who owned that tile before. Learn more in #link(<buildings>)[buildings] chapter. If that tile is ever taken by another player the symbol on the pier changes respectively to match the new owner.
  
  #columns(2)[
  
    #img("ship_landing.png")
    #colbreak()
    
    The dots show where the respective ships can land troops, and the colored piers show where they can build a new pier. The landed units can't be moved in the same turn after exiting the ship.
    
  ]
  
  *Resources:* While the ship is docked you can move any resources between the country that owns the pier or hearbor and your ship. You can also put people on a ship by moving them "into" the pier or harbor. If you don't want your units on a ship anymore you can do the same things in reverse. When two ships touch each other you can move any resources (and units) between them. Remember that you can only put unarmored units on ships. There are no limits on transferring resources and units. For a ship to be able to move it must have at least one unit on board, if a unit of another country tries to enter an empty ship the ship becomes theirs. 
  
  #columns(2)[
  
    #img("ship_loading.png")
    #colbreak()
    
    The image on the left shows two units entring ship 1 - one though a pier and one directly from the land as it stands in the landing zone. Entering a ship though a harbor works the same as doing it though a pier, as seen with ship 2.
  
  ]
  
  *Shooting:* Ships can shoot in two ways, either using torpedoes (bombs) or ammunition. Torpedoes can only go in a straight line from the ship (up to 4 tiles) and always hit the first thing they encounter, be it another ship, a bridge, unit, or factory (yes they can go onto land). They work similarly to bombs but destroy only a single tile. Shooting with ammunition works similarly to doing the same with normal units, but has the range of 2 in all directions (including diagonally) and can't be blocked (it always hits the target, even if there is something in the way). A ship can use both ammunition and torpedoes in the same turn.
  
  #columns(2)[
  
    #img("ship_ranges.png")
    #colbreak()
    
    The red outline around ship 1 shows its torpedo firing range, and the red outline around ship 2 shows its ammunition fire range.
  
  ]
  
  *Shield:* Ships of tiers 2 and 3 can purchase a so called "shield module" for 5m while in a _harbor_. It allows you to shot down bombs that _fall_ in a range of 2 tiles (without diagonals) with your own bombs (the ones stored on the ship).
  
  #columns(2)[
  
    #img("ship_shield.png")
    #colbreak()
    
    The red outline around ship 1 shows the range of its "shield module".
      
    Shield module is denoted in the ship list by adding a letter 's' in the tier column after the tier number. So Ship of tier 2 with a shield would have a tier '2s'.
  
  ]
  
  *Sinking:*  When the ship sinks (or loses a tier causing some people to be lost as they don't fit anymore) and is within 2 tiles of any land, you can evacuate all the to-be-lost units onto the land, as long as they fit in that 2 tile area (same area as defined by the ship's shooting range).

]

#head("THE CAPITAL AND CITIES", "and how to conquer them") <cities>

#inset()[

  The capital is a city, and the most important place in your country, you have to protect it to avoid being conquered. Surround it with units and always keep a distance between it and the borders of your country. 

  #columns(2)[
  
    #img("conquer_1.png") 
    #img("conquer_2.png")
    #v(1em)
    
    Making a move that results in any of the tiles around _your_ capital getting blocked with radiation is not allowed. 
    
    #colbreak()
    
    There are multiple ways to take over a country, you can use military colonization to take any of the four tiles of its capital, it works similarly to colonizing buildings but you take over the whole country. You can also employ a direct nuclear strike at any of the four tiles of the capital to destroy it. In that case, the whole country becomes a disconected colony and you can start taking it over with normal colonization. 
    
    You can also besiege cities, by blocking all the empty tiles around them with your units. If the city has a contact with water, lava, mountain slopes, or radiation those tiles can be ignored. Alternatively you can also use radiation to block all the tiles, the city should then be treated as destroyed and covered with radiation. 
  
  ]
  
  If the country whose capital was taken has some other city (occupied capitals don't count) the capital moves to it. The city is redrawned to look like a capital, and the reverse is done with the old capital. You can also move a capital on your own accord if you want, but that can be the only thing you do in your turn (no income, no new units, no anything). 
  
  == occupied capitals
  
  An occupied capital is created when a country is conquered (see the picture below), it allows the occupier to summon new units like from a normal city. 
  
  #columns(2)[
  
    #img("conquered_capital.png")
    #colbreak()
    
    Occupied capital retains the original symbol and can't be used to create colonies. If at any point a connection between the occupier and the territory on which the occupied capital is located is severed the original country regains independence and returns to the game with all the territory now connected to its regained capital. 
  
  ]
  
  == cities
  
  Cities allow you to create a safe colony (a one that can't be disconnected from you). They are immune to bombs and similarly to the capital can be used to summon a unit every turn. They can be taken in all the same ways the capital can, when that happens a ring of terrain around it is granted to the conqueror. In a case that the city is the last remaining connection of a colony conquering it, grants the conqueror the terrain of the whole colony.
  
  == protected range
  
  Protected range is a ring of terrain (see image below) around cities, fortresses and capitals in which all players except for the owner of said
  center of power, have impeded ability to colonize both militarily and normally. If a #lucky() is rolled in this range
  the dice must be rerolled until a different number is obtained.
  
  #columns(2)[
  
    #img("city_ring.png")
    #colbreak()
    
    Another function of the protected range (shown on the image to the left) is that when you
    conquere a city, fortress, or a capital that whole ring of terrain is aditionally granted to you.
    Only tiles already owned by <em>some</em> other player are granted in this way (you won't gain any no man's territory).
  
  ]
  
  == fortresses
  
  Fortresses allow you to connect a colony. They work in much the same way as cities, but can't be used to summon units. Upon being conquered they also grant you a ring of terrain (or the whole colony if they are the last link).
  
  You can't move your capital into a fortress. 
  A fortress can be upgraded into a city, learn more in the #link(<buildings>)[building] chapter 

]

#head("COLONIES", "the sun shall never set over your empire") <colonies>

#inset()[

  Colony is a territory not _directly_ connected with the rest of the country but, 
  for example, with a bridge over a river, piers or cities.

  #columns(2)[
  
    #img("colony.png")
    #colbreak()
    
    Your colony needs to always stay connected. You can use bridges (as on the image), piers (see #link(<water>)[water]) or place a city/fortress inside (see #link(<cities>)[cities]). The cities and/or fortresses are the safest way to ensure that your colony never gets disconnected. 
  
  ]
  
  == disconnected colonies
  When a colony gets disconnected for all intents and purposes it should be treated as no man's land. You can't use the buildings located there, 
  build new ones, demolish old ones, nor get materials from the mines. 
  Your units move as if outside of your country, and you can't equip armor on them.
  One important difference is that it can be colonized with _both miliatry and normal_ colonization. 
  Once you regain connection with the lost territory everything gets back to normal. 

  Note that a part of your normal territory that was separated from you, for example, by exchanging parts of it or it being cut off with military colonization is to be considered a disconnected colony.
  
  It's also worth remembering here that borders don't connect diagonally! 
  
]

#head("LOSING", "and what to do with it") <losing>

#inset()[

  Loosing the capital doesn't end the game for you - you may lose all the territory but you can still fight. for the time of you being without a capital some special abilities activate for all your units. 
  
  You can now equip armor anywhere on the map, move unarmored units onto no man's land, trade with other countries by having at least one of your units on their territory and make kamikaze attacks! Also all your units gain one extra movement point so that they have 6 in total (equal to having the tactical maps upgrade). 
  
  When you lose your country you do not loose local resources (such as ammunition, armor, bombs, etc.) and materials in the local warehouse. Those resources always remain yours.
  
  If you have less than 12 units you most likely won't be able to retake the capital (and even with that it's quite unlikely) so you will need to find some "patron" to help you regain the fatherland by taking it from the occupier and transferring it back to you. Even when you have 0 people you can still return to the game if some other player retakes your capital and decides to give it back to you. Remember that this kind of territory transfers need to be agreed upon from both sides - you need to agree to your capital being returned to you. 

  == kamikaze attacks
  
  The name is quite self-explanatory. If you own any bombs (normal, dirty, or even nuclear) you can now detonate one of your units with them!
  
  #columns(2)[
    
    #img("kamikaze.png")
    #colbreak()
    
    The image shows an armored unit of Circle detonating itself with a normal bomb.
  
  ]

]

#head("UPGRADES", "list of parliamentary upgrades") <upgrades>

#inset()[

  For you to buy and use those upgrades you need at last one parliament in your country (learn more in #link(<buildings>)[buildings]), if you loose it all your upgrades deactivate but you don't loose them, once you rebuild the parliament they will start working again. When you buy an upgrade put your symbol next to the upgrade's on the parliament page/section of the map. Upgrades start working immediately (in the same turn) after being bought. 

  #let upgrade(path, name, cost, describe) = {
    v(1.5em)
    grid(
      columns: (1fr, 1fr),
      building("upgrade/" + path, name, cost),
      describe
    )
  }
  
  #upgrade("colonization.png", "Double Colonization", "20m")[
    Allows you to colonize two times per turn independently of the colonization type. 
  ]
  
  #upgrade("recycle.png", "Recycling", "10m")[
    Allows you to get back 60% of the price when demolishing a building, and get 3m instead of 2m when collecting Surface Deposits (#icon("surface_deposit.png", "Surface Deposit")). 
  ]
  
  #upgrade("local.png", "Expanded Storage", "5m")[
    Allows you to store up to 20m in the local warehouse.  
  ]
  
  #upgrade("npp.png", [Expanded #icon("launcher.png", "Rocket Lanucher") Range], "15m")[
    Extends the range of Rocket Launchers (#icon("launcher.png", "Rocket Lanucher")) by 5 tiles.  
  ]
  
  #upgrade("spp.png", [Expanded #icon("shield.png", "Shield") Range], "10m")[
    Extends the range of Shields (#icon("shield.png", "Shield")) by 1 tile. 
  ]
  
  #upgrade("bridge.png", "Longer Bridges", "10m")[
    Allows you to construct bridges up to 10 tiles long. 
  ]
  
  #upgrade("bpp.png", "Safe Refining", "5m")[
    With this upgrade your Bomb Factories (#icon("bomb_factory.png", "Bomb Factory")) don't explode when destroyed.  
  ]
  
  #upgrade("maps.png", "Tactical Maps", "10m")[
    All your units gain an extra movement point, learn more in #link(<units>)[units] chapter. 
  ]

]

#head("TRADING", "and gifts") <trading>

#inset()[

  Trading in this game is allowed, even encouraged, but the whole system is based only on honor, there is no requirement for anyone to go through on their agreements and promises. You can send some resources to another player, but they can refuse to pay you for it. 
  
   You can only send resources to countries with which you have direct contact with (the borders touch horizontally or vertically, or are connected by a bridge). If the only way between you and your trading partner is through another player you will need to strike an agreement with them to be your middleman. Additionally, if two players are connected by a railway (one station in one country and one in another) those two players can directly trade with each other even if they don't share a border. 
   
  To send something (a, z, b, n, u, r, or m) to another player you have to denote it using the trade arrow in your player statistics, see it in the #link(<statistics>)[statistics] chapter. Be very precise here, the game master has the right and duty to cancel any transfer that is in any way incorrect. You also cannot modify it after your turn ends. 

  #columns(2)[
  
    #img("trade_arrow.png") 
    #colbreak()
    
     At the end of the round, the game master executes all the valid trade arrows by moving the resources and erasing the arrows.

    You can have multiple resources on one arrow (#icon("trade_example_combined.png", "3m and 2a to Cross")). 
    
  ]
  
  If the transfer is impossible to carry out either because the connection between the two countries has been lost by the end of the round or because origin no longer has all the promised resources the arrow is cancelled and erased, even if its cyclical. 
  
  == cyclic transfers
  
  To save yourself some work with drawing an arrow every turn add a "times" clause to the arrow, (like x2, x3, x∞) then the game master would only decrement the number until it reaches 0 and erase the arrow after. You can cancel a cyclic transfer during your turn. For example: 2m to X for 3 turns

  == territory transfers
  
  Independently of the normal resource transfers players can also transfer their territory. There is no concrete rule as to what is allowed and what not, but you can't use this to cheat the game. E.g. you can't give someone else a piece of terrain if that helps you win a war or save a part of your nation, nor use it to grant others access to your buildings, nor any other clever trick you may conceive. A good rule of thumb is to only do teritory transfers when boths sides are not currently in any war. A territory transfer needs to be agreed upon by both sides.

]
