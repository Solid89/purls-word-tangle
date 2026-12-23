// Draws the <template> from the values the game returns, changing only what differs, so animations keep running.
class DCLogic {
  constructor(props) { this.props = props || {}; this.state = {}; }
  setState(x) { this.state = { ...this.state, ...x }; draw(); }
}
const A = {"t-wool-empty":"img/t-wool-empty.webp","t-wool-full":"img/t-wool-full.webp","t-wool-done":"img/t-wool-done.webp","t-wood-empty":"img/t-wood-empty.webp","t-wood-full":"img/t-wood-full.webp","t-wood-done":"img/t-wood-done.webp","t-candy-empty":"img/t-candy-empty.webp","t-candy-full":"img/t-candy-full.webp","t-candy-done":"img/t-candy-done.webp","t-clay-empty":"img/t-clay-empty.webp","t-clay-full":"img/t-clay-full.webp","t-clay-done":"img/t-clay-done.webp","t-ice-empty":"img/t-ice-empty.webp","t-ice-full":"img/t-ice-full.webp","t-ice-done":"img/t-ice-done.webp","t-brass-empty":"img/t-brass-empty.webp","t-brass-full":"img/t-brass-full.webp","t-brass-done":"img/t-brass-done.webp","t-moon-empty":"img/t-moon-empty.webp","t-moon-full":"img/t-moon-full.webp","t-moon-done":"img/t-moon-done.webp","b-wool":"img/b-wool.webp","b-wood":"img/b-wood.webp","b-candy":"img/b-candy.webp","b-clay":"img/b-clay.webp","b-ice":"img/b-ice.webp","b-brass":"img/b-brass.webp","b-moon":"img/b-moon.webp","w-wool":"img/w-wool.webp","w-wood":"img/w-wood.webp","w-candy":"img/w-candy.webp","w-clay":"img/w-clay.webp","w-ice":"img/w-ice.webp","w-brass":"img/w-brass.webp","w-moon":"img/w-moon.webp","map":"img/map.webp","home":"img/home.webp","cog-ring":"img/cog-ring.webp","cog-face":"img/cog-face.webp","cog-done":"img/cog-done.webp","c-spool":"img/c-spool.webp","c-teacosy":"img/c-teacosy.webp","c-birdhouse":"img/c-birdhouse.webp","c-boat":"img/c-boat.webp","c-cupcake":"img/c-cupcake.webp","c-lolly":"img/c-lolly.webp","c-cactus":"img/c-cactus.webp","c-can":"img/c-can.webp","c-globe":"img/c-globe.webp","c-penguin":"img/c-penguin.webp","c-clock":"img/c-clock.webp","c-lantern":"img/c-lantern.webp","c-rocket":"img/c-rocket.webp","c-saturn":"img/c-saturn.webp","c-cocoa":"img/c-cocoa.webp","c-candle":"img/c-candle.webp","c-books":"img/c-books.webp","c-teddy":"img/c-teddy.webp","c-gramo":"img/c-gramo.webp","c-golden":"img/c-golden.webp","c-shroom":"img/c-shroom.webp","c-duck":"img/c-duck.webp","c-sunny":"img/c-sunny.webp","c-fish":"img/c-fish.webp","c-radio":"img/c-radio.webp","c-gnome":"img/c-gnome.webp","c-snail":"img/c-snail.webp","c-robot":"img/c-robot.webp","i-hint":"img/i-hint.webp","i-undo":"img/i-undo.webp","i-check":"img/i-check.webp","i-button":"img/i-button.webp","i-gift":"img/i-gift.webp","i-star":"img/i-star.webp","i-lock":"img/i-lock.webp","i-cloud":"img/i-cloud.webp","i-map":"img/i-map.webp","i-home":"img/i-home.webp","i-balloon":"img/i-balloon.webp","attic":"img/attic.webp","m-wool":"img/m-wool.webp","m-wood":"img/m-wood.webp","m-candy":"img/m-candy.webp","m-clay":"img/m-clay.webp","m-ice":"img/m-ice.webp","m-brass":"img/m-brass.webp","m-moon":"img/m-moon.webp"};
const DAILY = {"wool":[{"t":"Rise and shine","h":"Things at breakfast","w":["COFFEE","PLATE","SAUSAGE","BERRIES"],"b":"BAGEL","g":[[0,4],[1,3],[2,3],[3,2]]},{"t":"Got your back","h":"Things you find on a chair or sofa","w":["THROW","PATTERN","SPRINGS","CRUMBS"],"b":"COINS","g":[[0,0],[0,4],[1,0],[3,4]]},{"t":"Warm hugs","h":"Cosy things","w":["PAJAMAS","SWEATER","CANDLE","HOODIE"],"b":"LAMPS","g":[[0,5],[1,4],[1,5],[2,3]]},{"t":"Pull yourself together","h":"Things that hold things together","w":["BUTTON","MAGNET","STAPLE","STITCH"],"b":"CLAMP","g":[[0,0],[0,2],[0,5],[2,3]]},{"t":"In a flap","h":"Things that flap","w":["LAUNDRY","SPARROW","SKIRT","SHEETS"],"b":"SAIL","g":[[0,4],[0,5],[1,5],[2,4]]},{"t":"Counting sheep","h":"Things that help you sleep","w":["HAMMOCK","COTTON","SILENCE","CUDDLE"],"b":"MILK","g":[[0,0],[0,5],[1,2],[3,2]]},{"t":"Rise and shine","h":"Things at breakfast","w":["BUTTER","OATMEAL","WAFFLE","PANCAKE"],"b":"BACON","g":[[0,2],[1,5],[2,2],[3,5]]},{"t":"Got your back","h":"Things you find on a chair or sofa","w":["JACKET","TEDDY","BUTTONS","SPRINGS"],"b":"GUEST","g":[[0,3],[0,5],[1,2],[2,6]]},{"t":"Warm hugs","h":"Cosy things","w":["FIRE","SLIPPER","CUDDLE","BLANKET"],"b":"SCARF","g":[[0,1],[0,3],[1,1],[3,6]]},{"t":"Pull yourself together","h":"Things that hold things together","w":["BUCKLE","VELCRO","THREAD","STRING"],"b":"RIVET","g":[[0,0],[0,2],[1,4],[2,0]]},{"t":"In a flap","h":"Things that flap","w":["CURTAIN","CHICKEN","PIGEON","WINGS"],"b":"CAPE","g":[[0,5],[0,6],[1,4],[2,2]]},{"t":"Counting sheep","h":"Things that help you sleep","w":["TEDDY","BLANKET","CURTAIN","MUSIC"],"b":"DARK","g":[[0,0],[1,3],[2,0],[3,2]]}],"wood":[{"t":"Into the woods","h":"Things in a forest","w":["RACCOON","BRANCH","BADGER","BEAR","BERRIES"],"b":"ACORN","g":[[0,0],[0,2],[1,0],[2,2],[4,4]],"k":[0,2]},{"t":"Build it up","h":"Things a carpenter uses","w":["STAIN","VARNISH","SANDER","LADDER"],"b":"NAILS","g":[[0,1],[0,4],[1,0],[2,3]],"k":[0,1]},{"t":"Row, row, row","h":"Things you see on a river","w":["ANCHOR","SALMON","ISLAND","PADDLE"],"b":"CANOE","g":[[0,1],[0,3],[1,0],[1,2]],"k":[0,2]},{"t":"Top of the morning","h":"Things you see at sunrise","w":["HORIZON","ROBIN","ORANGE","JOGGER"],"b":"HAZE","g":[[0,3],[0,5],[1,2],[2,4]],"k":[0,1]},{"t":"Going in circles","h":"Round things","w":["WREATH","TARGET","BARREL","DOLLAR"],"b":"GLOBE","g":[[0,0],[0,3],[0,4],[2,5]],"k":[0,1]},{"t":"Make some noise","h":"Things that make noise","w":["ROOSTER","TRUMPET","THUNDER","BLENDER"],"b":"DRUM","g":[[0,1],[0,4],[0,5],[2,4]],"k":[1,2]},{"t":"Into the woods","h":"Things in a forest","w":["TRAIL","STREAM","CEDAR","BADGER","RANGER"],"b":"CABIN","g":[[0,0],[0,1],[0,4],[1,5],[2,2]],"k":[1,3]},{"t":"Build it up","h":"Things a carpenter uses","w":["GLOVES","PLIERS","PENCIL","PLANE"],"b":"APRON","g":[[0,1],[0,3],[1,0],[1,2]],"k":[0,2]},{"t":"Row, row, row","h":"Things you see on a river","w":["BRIDGE","ANGLER","CURRENT","TROUT"],"b":"BARGE","g":[[0,4],[2,0],[2,1],[2,6]],"k":[0,1]},{"t":"Top of the morning","h":"Things you see at sunrise","w":["FARMER","PAPER","SPARROW","STARS"],"b":"FROST","g":[[0,3],[0,5],[1,2],[3,1]],"k":[0,2]},{"t":"Going in circles","h":"Round things","w":["ORANGE","MARBLE","PEARL","PLATE"],"b":"BAGEL","g":[[0,0],[0,1],[0,3],[1,4]],"k":[0,2]},{"t":"Make some noise","h":"Things that make noise","w":["WHISTLE","TOASTER","SNORER","MONKEY"],"b":"SIREN","g":[[0,1],[0,4],[1,1],[2,1]],"k":[0,1]}],"candy":[{"t":"Birthday wishes","h":"Things at a birthday party","w":["BALLOON","COUSIN","FRIENDS","GIFTS"],"b":"CARDS","g":[[0,4],[0,6],[1,2],[2,0]],"j":[[0,1],[1,3],[2,2],[2,5],[3,0],[3,3]]},{"t":"Stick with me","h":"Sticky things","w":["CANDY","CARAMEL","STICKER","TOFFEE"],"b":"RESIN","g":[[0,0],[0,1],[2,1],[3,1]],"j":[[0,2],[1,5],[2,5],[3,3]]},{"t":"Shake it up","h":"Things you shake","w":["BOTTLE","KETCHUP","PRESENT","PAINT"],"b":"SALT","g":[[0,0],[0,2],[1,6],[3,1]],"j":[[0,4],[1,0],[1,4],[2,1],[2,4],[3,2]]},{"t":"Hot and cold","h":"Things you drink","w":["COFFEE","CIDER","SELTZER","SHAKE"],"b":"SODA","g":[[0,0],[0,4],[2,4],[3,3]],"j":[[0,1],[1,1],[2,2],[3,0]]},{"t":"Bubbling over","h":"Things that bubble","w":["GRAVY","BATTER","SAUCE","SHAMPOO"],"b":"YEAST","g":[[0,3],[1,2],[2,3],[3,5]],"j":[[0,0],[1,0],[1,4],[2,1],[3,0],[3,3]]},{"t":"Bite size","h":"Tiny things","w":["BUTTON","LADYBUG","MARBLE","SCREW"],"b":"CRUMB","g":[[0,0],[0,1],[2,5],[3,4]],"j":[[0,3],[1,0],[2,0],[3,1]]},{"t":"Birthday wishes","h":"Things at a birthday party","w":["PLATES","FAMILY","DANCING","RIBBON"],"b":"GAMES","g":[[0,1],[1,3],[2,0],[3,2]],"j":[[0,2],[1,0],[2,2],[2,5],[3,4]]},{"t":"Stick with me","h":"Sticky things","w":["VELCRO","FINGERS","BANDAGE","TAPE"],"b":"PASTE","g":[[0,3],[0,4],[1,3],[3,0]],"j":[[0,0],[1,1],[2,0],[2,3],[3,2]]},{"t":"Shake it up","h":"Things you shake","w":["JUICE","CARPET","BLANKET","HANDS"],"b":"DICE","g":[[0,3],[0,4],[1,5],[2,3]],"j":[[0,0],[1,1],[2,1],[3,0],[3,3]]},{"t":"Hot and cold","h":"Things you drink","w":["LATTE","COFFEE","JUICE","PUNCH"],"b":"TONIC","g":[[0,4],[2,0],[2,1],[3,0]],"j":[[0,1],[1,0],[2,2],[3,2]]},{"t":"Bubbling over","h":"Things that bubble","w":["CHEESE","STREAM","SPRING","SOUP"],"b":"TONIC","g":[[0,4],[0,5],[1,5],[2,5]],"j":[[0,0],[1,1],[2,1],[3,2]]},{"t":"Bite size","h":"Tiny things","w":["MOUSE","PEBBLE","KITTEN","EARRING"],"b":"GRAIN","g":[[0,2],[0,4],[2,0],[2,5]],"j":[[0,0],[1,3],[2,1],[3,3]]}],"clay":[{"t":"Soup of the day","h":"Things in a soup","w":["SPOON","PUMPKIN","CHICKEN","GARLIC"],"b":"CREAM","g":[[0,1],[0,4],[2,3],[3,0]]},{"t":"Down on the farm","h":"Things on a farm","w":["DONKEY","CHICKEN","BUCKET","PASTURE"],"b":"HORSE","g":[[0,3],[2,1],[2,5],[3,1]]},{"t":"Pick of the bunch","h":"Fruits","w":["CHERRY","QUINCE","TANGELO","APPLE"],"b":"GRAPE","g":[[0,2],[1,0],[2,5],[2,6]]},{"t":"Picnic time","h":"Things at a picnic","w":["CHEESE","MELON","BLANKET","GUITAR"],"b":"ANTS","g":[[0,5],[1,2],[1,3],[2,6]]},{"t":"Small and slow","h":"Things that take their time","w":["TODDLER","STEAMER","TRAFFIC","BAKING"],"b":"SNAIL","g":[[0,2],[0,6],[2,6],[3,2]]},{"t":"Dig this","h":"Things a dog loves","w":["SMELLS","FRIENDS","CHICKEN","BACON"],"b":"BEACH","g":[[0,1],[0,5],[1,4],[2,3]]},{"t":"Soup of the day","h":"Things in a soup","w":["CABBAGE","PARSLEY","SHRIMP","TURNIP"],"b":"BEANS","g":[[0,2],[0,6],[1,0],[1,2]]},{"t":"Down on the farm","h":"Things on a farm","w":["TROUGH","TURKEY","FARMER","APPLES"],"b":"GOAT","g":[[0,0],[0,1],[0,3],[3,1]]},{"t":"Pick of the bunch","h":"Fruits","w":["OLIVE","AVOCADO","CURRANT","KUMQUAT"],"b":"LEMON","g":[[0,3],[1,4],[2,1],[2,2]]},{"t":"Picnic time","h":"Things at a picnic","w":["GRAPES","SHADE","BASKET","COOKIES"],"b":"CHIPS","g":[[0,3],[0,4],[0,5],[2,3]]},{"t":"Small and slow","h":"Things that take their time","w":["MONDAY","GARDEN","GLACIER","KETCHUP"],"b":"PAINT","g":[[0,3],[1,0],[2,3],[3,5]]},{"t":"Dig this","h":"Things a dog loves","w":["POSTMAN","SCRATCH","CUDDLES","BELLY"],"b":"LEASH","g":[[0,3],[0,4],[1,5],[2,4]]}],"ice":[{"t":"On thin ice","h":"Things on a frozen lake","w":["MITTENS","BUCKET","HOCKEY","PLAYER"],"b":"STICK","g":[[0,0],[0,4],[1,2],[2,5]],"z":[[0,5],[1,1],[2,1],[3,1]]},{"t":"Winter coats","h":"Animals with fur or feathers","w":["WOMBAT","RACCOON","PENGUIN","SHEEP"],"b":"BISON","g":[[0,4],[1,2],[1,6],[2,0]],"z":[[0,0],[0,2],[2,4],[3,1]]},{"t":"Blown away","h":"Things the wind moves","w":["CLOUDS","LEAVES","BANNER","FEATHER"],"b":"SCARF","g":[[0,1],[1,4],[2,2],[3,0]],"z":[[0,2],[0,4],[1,3],[2,0],[3,4]]},{"t":"Light as a feather","h":"Things that weigh next to nothing","w":["GLITTER","FLAKE","BALLOON","SHADOW"],"b":"STRAW","g":[[0,1],[1,3],[2,4],[3,3]],"z":[[0,2],[2,0],[3,1]]},{"t":"Pack your bags","h":"Things for a trip","w":["CHARGER","TRUNKS","BOOTS","PILLOW"],"b":"SHIRT","g":[[0,4],[0,6],[1,2],[2,1]],"z":[[0,0],[0,2],[1,3],[3,0]]},{"t":"Peaks and valleys","h":"Things on a mountain","w":["SUMMIT","CLIMBER","VALLEY","LODGE"],"b":"TRAIL","g":[[0,2],[1,1],[2,0],[3,2]],"z":[[0,1],[1,4],[2,5],[3,3]]},{"t":"On thin ice","h":"Things on a frozen lake","w":["TRACKS","SHELTER","NET","PENGUIN"],"b":"CHAIR","g":[[0,0],[0,5],[1,5],[2,0]],"z":[[0,4],[3,4]]},{"t":"Winter coats","h":"Animals with fur or feathers","w":["KOALA","SPANIEL","HAMSTER","BADGER"],"b":"BEAR","g":[[0,3],[0,4],[2,6],[3,2]],"z":[[0,1],[1,1],[1,3],[2,2],[2,4],[3,3]]},{"t":"Blown away","h":"Things the wind moves","w":["TREES","SKIRT","CURTAIN","BALLOON"],"b":"KITE","g":[[0,0],[0,1],[3,2],[3,4]],"z":[[2,1],[3,0]]},{"t":"Light as a feather","h":"Things that weigh next to nothing","w":["POLLEN","SMOKE","TISSUE","FEATHER"],"b":"PETAL","g":[[0,4],[1,0],[1,1],[3,0]],"z":[[1,3],[2,1],[3,4]]},{"t":"Pack your bags","h":"Things for a trip","w":["PHONE","SWEATER","BELT","TICKET"],"b":"TOWEL","g":[[0,0],[0,1],[1,4],[3,1]],"z":[[0,3],[1,0],[1,3],[2,0],[3,2]]},{"t":"Peaks and valleys","h":"Things on a mountain","w":["ROPE","BOULDER","GLACIER","STREAM"],"b":"CABLE","g":[[0,0],[1,3],[2,4],[3,5]],"z":[[0,2],[1,2],[1,4],[3,1]]}],"brass":[{"t":"Off the rails","h":"Things at a train station","w":["COFFEE","TROLLEY","VENDOR","BRIDGE","GUARD"],"b":"TRAIN","g":[[0,4],[2,3]],"c":[[1,1,"PRW"],[0,1,"UOE"],[1,3,"SLP"],[0,0,"RPC"],[0,2,"DWF"],[4,1,"IAU"]]},{"t":"All in good time","h":"Things with a timer or clock","w":["ALARM","PARKING","TRAFFIC","SOCCER"],"b":"PAGER","g":[[0,1],[2,6]],"c":[[0,2,"OAE"],[0,3,"YKR"],[2,3,"PYF"],[3,4,"UAE"],[1,4,"OAI"],[1,0,"NPC"]]},{"t":"Fix it","h":"Things in a toolbox","w":["HAMMER","BATTERY","SCREWS","GLOVES"],"b":"BOLTS","g":[[0,2],[0,4]],"c":[[0,5,"LSR"],[2,5,"KNS"],[1,2,"WGT"],[1,0,"FCB"],[3,1,"MLD"],[0,1,"UIA"]]},{"t":"Shiny happy things","h":"Things that shine","w":["CANDLE","CUTLERY","SILVER","POLISH"],"b":"PEARL","g":[[0,4],[2,0]],"c":[[0,5,"UOE"],[0,0,"SCG"],[2,1,"EIA"],[1,5,"GSR"],[3,0,"NFP"],[3,5,"PHD"]]},{"t":"Turn it on","h":"Things with a switch","w":["BLENDER","COOLER","SPEAKER","GUITAR"],"b":"RADIO","g":[[0,1],[0,6]],"c":[[0,5,"IUE"],[1,1,"EAO"],[2,3,"EAU"],[2,0,"HGS"],[3,3,"SLT"],[2,4,"LBK"]]},{"t":"Press here","h":"Things you push","w":["PIANO","BUTTON","BOULDER","SHOVEL"],"b":"PEDAL","g":[[0,4],[1,2]],"c":[[2,5,"IOE"],[2,3,"SLT"],[1,1,"OAU"],[2,4,"FDW"],[3,1,"WDH"],[3,0,"CSP"]]},{"t":"Off the rails","h":"Things at a train station","w":["TUNNEL","WHISTLE","STEAM","TRACKS","DOORS"],"b":"CROWD","g":[[0,0],[2,3]],"c":[[1,3,"PSW"],[0,4,"UEI"],[0,5,"SLP"],[0,1,"EUA"],[3,1,"CWR"],[1,2,"OAI"]]},{"t":"All in good time","h":"Things with a timer or clock","w":["TABLET","WATCH","STATION","PARKING"],"b":"PHONE","g":[[0,5],[3,6]],"c":[[0,1,"OEA"],[2,4,"AIU"],[2,6,"MLN"],[0,2,"FBY"],[3,2,"YRD"],[0,3,"WGL"]]},{"t":"Fix it","h":"Things in a toolbox","w":["WASHER","BATTERY","CABLE","PENCIL"],"b":"NAILS","g":[[0,4],[1,0]],"c":[[0,1,"IUA"],[0,5,"WGR"],[1,2,"YRT"],[1,6,"CYL"],[2,0,"BSC"],[0,2,"KMS"]]},{"t":"Shiny happy things","h":"Things that shine","w":["BUTTON","TROPHY","GLITTER","EMERALD"],"b":"MEDAL","g":[[0,2],[1,1]],"c":[[2,5,"UOE"],[0,4,"EOI"],[2,1,"DLT"],[1,3,"GSP"],[3,6,"NPD"],[0,1,"IUO"]]},{"t":"Turn it on","h":"Things with a switch","w":["VACUUM","SCANNER","BOILER","LIGHT"],"b":"TORCH","g":[[0,3],[2,3]],"c":[[1,3,"GPN"],[0,2,"PHC"],[2,2,"AOI"],[3,4,"NTM"],[1,6,"HGR"],[1,5,"AOE"]]},{"t":"Press here","h":"Things you push","w":["TROLLEY","BARROW","CHAIR","VACUUM"],"b":"MOWER","g":[[0,1],[3,3]],"c":[[1,1,"IOA"],[0,2,"EOA"],[2,0,"DTC"],[1,0,"MBG"],[0,6,"GLY"],[0,0,"CTP"]]}],"moon":[{"t":"Night owls","h":"Things awake at night","w":["BURGLAR","RACCOON","PARENT","HAMSTER","DRIVER"],"b":"NURSE","g":[[0,5],[0,6],[1,6],[3,2]]},{"t":"Look up","h":"Things in the sky","w":["THUNDER","ROCKET","SPARROW","GALAXY"],"b":"CLOUD","g":[[0,6],[1,3],[3,4]]},{"t":"Take me to your leader","h":"Things that need a pilot or driver","w":["DIGGER","CAMPER","ROCKET","SHUTTLE"],"b":"MOPED","g":[[0,5],[1,0],[2,5]]},{"t":"Make a wish","h":"Things you wish on","w":["BRIDGE","CLOVER","TUNNEL","EYELASH"],"b":"ACORN","g":[[0,2],[0,5],[1,1]]},{"t":"Zero gravity","h":"Things that float","w":["ICEBERG","OTTER","FERRY","SEAWEED"],"b":"BARGE","g":[[0,0],[0,4],[1,1]]},{"t":"Space to think","h":"Things for doing puzzles","w":["FRIENDS","PICTURE","CHAIR","LOGIC"],"b":"CLUES","g":[[0,1],[0,5],[1,2]]},{"t":"Night owls","h":"Things awake at night","w":["BAKER","VAMPIRE","CLEANER","STUDENT","GHOST"],"b":"GUARD","g":[[0,3],[0,4],[1,2],[3,6]]},{"t":"Look up","h":"Things in the sky","w":["THUNDER","ANGEL","ECLIPSE","SMOKE"],"b":"PLANE","g":[[0,3],[0,5],[3,1]]},{"t":"Take me to your leader","h":"Things that need a pilot or driver","w":["TRUCK","CHARIOT","GONDOLA","PLANE"],"b":"TRAIN","g":[[0,3],[1,2],[1,5]]},{"t":"Make a wish","h":"Things you wish on","w":["SANTA","CANDLE","RAINBOW","FAIRY"],"b":"STAR","g":[[0,2],[0,4],[2,0]]},{"t":"Zero gravity","h":"Things that float","w":["CANOE","FEATHER","DEBRIS","BUBBLE"],"b":"CLOUD","g":[[0,3],[0,4],[2,2]]},{"t":"Space to think","h":"Things for doing puzzles","w":["PIECES","NUMBERS","LETTERS","WORDS"],"b":"TIMER","g":[[0,4],[1,0],[3,3]]}]}; // twelve daily puzzles for each world
const OWN = {"wool":[{"t":"Bundle up","h":"Things to wear in the cold","w":["HAT","CLOAK","WOOL"],"b":"COAT","g":[[0,1],[1,2],[2,0]]},{"t":"Hot stuff","h":"Things that warm you up","w":["COFFEE","VEST","BLANKET"],"b":"STOVE","g":[[0,4],[1,3],[2,1]]},{"t":"Tails, you win","h":"Things with a tail","w":["COMET","MERMAID","PLANE"],"b":"COIN","g":[[0,2],[0,3],[0,4]]},{"t":"All legs, no walking","h":"Things with legs that stay put","w":["BENCH","JEANS","LADDER","TRIPOD"],"b":"TABLE","g":[[0,2],[1,0],[2,2],[3,4]]},{"t":"Stick it out","h":"Things with a neck","w":["HUMAN","CAMEL","GIRAFFE","SWEATER"],"b":"SWAN","g":[[0,2],[1,4],[2,4],[3,1]]},{"t":"Cracking up","h":"Things you can crack","w":["MIRROR","SCREEN","KNUCKLE","BACK"],"b":"SMILE","g":[[0,5],[1,1],[2,4],[3,0]]},{"t":"Tough on the outside","h":"Things with a shell","w":["CRAB","PRAWN","SHRIMP","OYSTER","TURTLE"],"b":"CLAM","g":[[0,3],[1,0],[1,3],[3,0],[3,3]]},{"t":"Join the dots","h":"Things with spots","w":["JAGUAR","CARDS","LEOPARD","DOMINO","MOTH"],"b":"TOAD","g":[[0,4],[0,5],[2,2],[3,2],[4,3]]},{"t":"Up without wings","h":"Things that fly without wings","w":["BALLOON","ARROW","SPARK","FEATHER","TIME"],"b":"KITE","g":[[0,1],[0,4],[1,1],[2,0],[3,3]]},{"t":"What a mess","h":"Things in a tangle","w":["WEB","CABLE","BRAID","HAIR","STRING","ROOTS"],"b":"LACES","g":[[0,0],[0,2],[2,1],[2,3],[4,1],[5,1]]}],"wood":[{"t":"Branching out","h":"Things with branches","w":["FAMILY","MAPLE","ANTLER"],"b":"PINE","g":[[0,2],[0,4],[2,2]],"k":[1]},{"t":"Stays on top","h":"Things that float","w":["LEMON","CANOE","ICEBERG"],"b":"BARGE","g":[[0,3],[1,0],[2,0]],"k":[0]},{"t":"Knock on it","h":"Things made of wood","w":["CHAIR","CABIN","PENCIL"],"b":"BENCH","g":[[0,0],[0,4],[1,4]],"k":[0]},{"t":"Shore thing","h":"Things at the beach","w":["SANDAL","SEAGULL","BUCKET","KITE"],"b":"DUNE","g":[[0,0],[0,5],[2,0],[2,3]],"k":[1,2]},{"t":"Happy campers","h":"Things to take camping","w":["PILLOW","WHISTLE","LIGHTER","BLANKET"],"b":"TARP","g":[[0,2],[0,5],[1,1],[3,3]],"k":[1,2]},{"t":"Out on a limb","h":"Things you find in a tree","w":["MONKEY","ORANGE","LEOPARD","PEACH"],"b":"ACORN","g":[[0,1],[0,5],[1,2],[2,3]],"k":[0,1]},{"t":"Night shift","h":"Things that come out at night","w":["GECKO","BADGER","DREAMS","PLANETS","TEETH"],"b":"MOTH","g":[[0,1],[0,2],[1,2],[3,1],[3,5]],"k":[1,2]},{"t":"Tied up","h":"Things with a knot","w":["BALLOON","APRON","CARPET","THREAD","HAIR"],"b":"ROPE","g":[[0,2],[0,4],[1,1],[1,2],[3,1]],"k":[0,2]},{"t":"All hands on deck","h":"Things on a ship","w":["HAMMOCK","ANCHOR","CARGO","SAILOR","PIRATE"],"b":"MAST","g":[[0,0],[0,4],[0,5],[3,2],[4,4]],"k":[1,2]},{"t":"Gone fishing","h":"Things on a fishing trip","w":["SINKER","WADERS","STREAM","THERMOS","STOOL"],"b":"LAKE","g":[[0,1],[0,5],[1,0],[2,1],[3,5]],"k":[1,2]}],"brass":[{"t":"All wound up","h":"Things that wind","w":["TRACK","RIVER","SPRING"],"b":"VINE","g":[[0,1],[2,1]],"c":[[1,1,"OEI"],[0,2,"EAI"],[0,4,"MTK"]]},{"t":"Give us a ring","h":"Things with a bell","w":["SLEIGH","PHONE","TOWER"],"b":"HOTEL","g":[[0,5],[2,2]],"c":[[0,2,"AIE"],[1,2,"AOU"],[1,0,"SPR"],[2,0,"KTD"]]},{"t":"Under pressure","h":"Things that steam","w":["TRAIN","RICE","SHOWER"],"b":"STEW","g":[[0,1],[2,1]],"c":[[1,3,"IEU"],[0,3,"UIA"],[0,2,"OAE"],[2,0,"YWS"]]},{"t":"Here they come","h":"Things that charge","w":["CAVALRY","BUFFALO","TABLET","KNIGHT"],"b":"RHINO","g":[[0,4],[2,5]],"c":[[0,3,"OAE"],[1,2,"LYF"],[1,0,"CTB"],[1,1,"OUI"],[3,4,"KTH"],[0,5,"YMR"]]},{"t":"The missing link","h":"Things with a chain","w":["MAYOR","ANCHOR","GHOST","TOILET"],"b":"GATE","g":[[0,3],[1,3]],"c":[[2,4,"YKT"],[0,1,"IUA"],[0,4,"PYR"],[2,3,"MLS"],[3,4,"OAE"],[0,0,"NMC"]]},{"t":"Go on, press it","h":"Things with buttons","w":["JACKET","PANEL","SNOWMAN","RADIO"],"b":"COAT","g":[[0,1],[2,2]],"c":[[1,2,"LWNY"],[0,4,"IUEO"],[3,2,"LDCK"],[3,0,"FNYR"],[1,4,"KLGM"],[2,3,"HRWB"],[0,0,"CTJM"]]},{"t":"Ready to bounce","h":"Things with springs","w":["PINBALL","HINGE","SWITCH","COUCH","DOOR"],"b":"SCALE","g":[[0,1],[2,4]],"c":[[1,0,"WNHG"],[3,1,"UIAO"],[0,2,"PSNF"],[0,5,"MLWN"],[3,2,"IOUE"],[4,0,"KWDC"],[4,3,"BRWC"],[1,4,"IUEA"]]},{"t":"On a roll","h":"Things with wheels","w":["MOPED","TROLLEY","CHARIOT","CASINO","WAGON"],"b":"PLANE","g":[[0,1],[1,0]],"c":[[2,2,"IEUA"],[0,3,"AEIU"],[3,4,"BPWN"],[1,1,"MKRH"],[4,0,"LWYD"],[0,0,"HMCK"],[1,3,"KGLC"],[2,1,"DHNS"]]},{"t":"Your turn","h":"Things you turn","w":["SCREW","PANCAKE","HANDLE","TABLE","VALVE","VOLUME"],"b":"LOCK","g":[[1,4],[4,3]],"c":[[0,3,"IUEA"],[2,4,"WKLB"],[0,1,"KCBY"],[1,2,"RNSG"],[1,0,"TPHB"],[5,4,"HDSM"],[3,0,"NWHT"],[1,5,"PYWK"],[2,3,"SKWD"]]},{"t":"What makes them go","h":"Things with gears","w":["WATCH","TRUCK","SCOOTER","PRINTER","DIGGER","DRILL"],"b":"CRANE","g":[[0,2],[1,1]],"c":[[2,5,"IOE"],[0,3,"GCM"],[3,2,"UOI"],[5,3,"PLR"],[4,0,"FDL"],[2,2,"AOI"],[4,2,"MHG"],[3,0,"RPK"],[0,0,"RWD"],[0,4,"YGH"],[1,2,"EOU"],[3,3,"SNW"],[2,0,"HSD"],[1,4,"CKH"],[0,1,"OAE"]]}],"candy":[{"t":"Sweet tooth","h":"Things for dessert","w":["CUSTARD","CRUMBLE","BROWNIE"],"b":"CREAM","g":[[0,1],[0,5],[1,4]],"j":[[0,2],[1,5],[2,2],[2,5]]},{"t":"Crunch time","h":"Crunchy things","w":["NACHOS","BISCUIT","PICKLE"],"b":"CHIPS","g":[[0,2],[0,4],[0,5]],"j":[[0,0],[1,0],[1,5],[2,0],[2,4]]},{"t":"Pop quiz","h":"Things that pop","w":["ROCKS","BALLOON","BUTTON"],"b":"CORK","g":[[0,1],[1,2],[2,2]],"j":[[0,3],[1,0],[2,0]]},{"t":"On a stick","h":"Things on a stick","w":["CARROT","CANDY","CHICKEN","SIGN"],"b":"CORN","g":[[0,0],[0,2],[1,2],[3,2]],"j":[[0,4],[1,3],[2,1],[2,4],[3,0]]},{"t":"Piece of cake","h":"Things that come in slices","w":["APPLE","BREAD","ORANGE","CHEESE"],"b":"PEACH","g":[[0,0],[0,4],[1,4],[3,4]],"j":[[0,2],[1,0],[2,0],[2,3],[3,0]]},{"t":"Can't let go","h":"Things that stick","w":["HONEY","BANDAGE","PLASTER","STICKER"],"b":"TAPE","g":[[0,2],[0,3],[2,4],[3,2]],"j":[[0,0],[1,0],[1,4],[2,1],[3,3]]},{"t":"All bite, no bark","h":"Things with teeth","w":["ZIPPER","BEAVER","SHARK","WALRUS"],"b":"RAKE","g":[[0,0],[0,5],[1,0],[3,0]],"j":[[0,1],[1,3],[2,0],[3,1],[3,4]]},{"t":"Holes on purpose","h":"Things with holes","w":["SOCKET","SHOWER","SPONGE","FUNNEL"],"b":"FLUTE","g":[[0,0],[0,1],[2,3],[3,1]],"j":[[0,3],[1,4],[2,4],[3,4]]},{"t":"Take a bow","h":"Things with a bow","w":["ARCHER","SLIPPER","FIDDLE","TUXEDO","BONNET"],"b":"SHIP","g":[[0,0],[0,5],[1,1],[2,2],[3,0]],"j":[[0,3],[1,2],[2,0],[3,2],[4,0],[4,3]]},{"t":"Layer upon layer","h":"Things with layers","w":["CABBAGE","MAKEUP","PAINT","PASTRY","PLYWOOD"],"b":"OGRE","g":[[0,4],[1,5],[3,2],[3,5],[4,3]],"j":[[0,5],[1,3],[2,3],[3,3],[4,5]]}],"clay":[{"t":"In full bloom","h":"Flowers","w":["PETUNIA","THISTLE","CLOVER"],"b":"TULIP","g":[[0,1],[0,2],[0,6]]},{"t":"Buzz off","h":"Things that buzz","w":["PHONE","SHAVER","FRIDGE"],"b":"DRONE","g":[[0,1],[1,3],[2,4]]},{"t":"Watch it grow","h":"Things that grow","w":["FLOWER","CRYSTAL","CHILD"],"b":"HAIR","g":[[0,1],[0,5],[1,0]]},{"t":"Dirty work","h":"Things a gardener uses","w":["GLOVES","LADDER","PLANTER","BUCKET"],"b":"SPADE","g":[[0,1],[2,4],[3,1],[3,3]]},{"t":"Down to earth","h":"Things you find underground","w":["SUBWAY","RABBIT","DIAMOND","GOLD"],"b":"WORM","g":[[0,1],[0,2],[0,4],[2,6]]},{"t":"Handle with care","h":"Things with handles","w":["BRUSH","PITCHER","TROLLEY","DRAWER"],"b":"CRATE","g":[[0,1],[0,3],[1,2],[2,3]]},{"t":"Nobody sweeps these up","h":"Things you can break","w":["GLASS","SILENCE","PROMISE","WORDS"],"b":"NEWS","g":[[0,3],[1,5],[2,1],[2,2]]},{"t":"Heads, no brains","h":"Things with a head","w":["LETTUCE","CABBAGE","HAMMER","SHOWER"],"b":"MATCH","g":[[0,6],[1,2],[2,0],[2,2]]},{"t":"Never opens a door","h":"Things with keys or a key","w":["CHART","ORGAN","OPERA","FLORIDA","ALASKA"],"b":"PIANO","g":[[0,1],[0,2],[0,3],[1,0],[4,4]]},{"t":"Fill it up","h":"Things you fill","w":["CRACK","CUSHION","PILLOW","BOTTLE","BELLY"],"b":"BATH","g":[[0,3],[1,5],[2,0],[2,2],[3,2]]}],"ice":[{"t":"Snow day","h":"Things for a snowy day","w":["SCARF","SNOWMAN","BLANKET"],"b":"COAT","g":[[0,2],[0,4],[1,3]],"z":[[2,1],[2,5]]},{"t":"Chill out","h":"Things in the freezer","w":["WAFFLES","SPINACH","PASTRY"],"b":"FISH","g":[[0,1],[0,2],[1,1]],"z":[[0,5],[1,3],[1,5],[2,3],[2,5]]},{"t":"White out","h":"White things","w":["WEDDING","UNICORN","POLAR"],"b":"CLOUD","g":[[0,0],[0,5],[1,5]],"z":[[0,1],[2,3]]},{"t":"Slippery when wet","h":"Slippery things","w":["OCTOPUS","SALMON","MARBLE","JELLY"],"b":"SOAP","g":[[0,1],[0,3],[1,2],[1,3]],"z":[[0,5],[2,3],[3,0]]},{"t":"Let it slide","h":"Things that slide","w":["PENGUIN","SNAKE","HOCKEY","TODDLER"],"b":"SLED","g":[[0,6],[1,3],[3,2],[3,6]],"z":[[0,3],[0,5],[2,0],[2,2],[3,0]]},{"t":"Not sun-proof","h":"Things that melt","w":["CRAYON","PLASTIC","CHEESE","FUDGE"],"b":"FROST","g":[[0,0],[0,3],[1,0],[2,5]],"z":[[0,5],[1,1],[1,5],[3,2]]},{"t":"Up, down, repeat","h":"Things that go up and down","w":["STOCKS","PRICES","PLANES","WAVES"],"b":"KITE","g":[[0,3],[0,5],[1,0],[2,3]],"z":[[0,2],[1,1],[2,1],[3,2]]},{"t":"Always waving","h":"Things that wave","w":["QUEEN","PRINCE","SAILOR","MAYOR"],"b":"OCEAN","g":[[0,0],[1,1],[1,2],[1,4]],"z":[[0,1],[2,0],[2,3],[3,2]]},{"t":"No legs, still running","h":"Things that run without legs","w":["SHOP","PROGRAM","BATTERY","RIVER","FENCE"],"b":"MOVIE","g":[[0,0],[0,3],[1,4],[2,4],[4,0]],"z":[[0,1],[1,3],[2,0],[4,2]]},{"t":"To the point","h":"Things with a point","w":["ARROW","STORY","TRIDENT","PENCIL","KNIFE"],"b":"SPEAR","g":[[0,1],[1,1],[1,4],[2,2],[2,5]],"z":[[0,4],[2,3],[4,3]]}],"moon":[{"t":"Out of this world","h":"Things in space","w":["ORBIT","JUPITER","PLANET"],"b":"ALIEN","g":[[0,4],[1,2]]},{"t":"Bright ideas","h":"Things that glow","w":["PUMPKIN","PHONE","CANDLE"],"b":"HALO","g":[[0,3],[0,6]]},{"t":"Round and round","h":"Things that spin","w":["WHEELS","GLOBE","TORNADO"],"b":"BLADE","g":[[0,2],[1,2]]},{"t":"By the numbers","h":"Things with numbers on them","w":["MAILBOX","LOCKER","ROUTE","JERSEY"],"b":"TAXI","g":[[0,3],[0,5],[1,5]]},{"t":"Blast off","h":"Things that take off","w":["THIEF","ROCKET","RUNNER","SEAGULL"],"b":"KITE","g":[[0,4],[1,0],[3,5]]},{"t":"No finger needed","h":"Things with a ring","w":["STUMP","TARGET","BINDER","COFFEE"],"b":"NOSE","g":[[0,1],[1,2],[1,4]]},{"t":"Wings, no beak","h":"Things with wings but no beak","w":["DRAGON","FAIRY","CHAIR","CASTLE"],"b":"HOTEL","g":[[0,0],[0,1],[0,2]]},{"t":"Eyes that can't see","h":"Things with an eye that can't see","w":["DICE","PEACOCK","SNOWMAN","BUTTON"],"b":"MASK","g":[[0,2],[0,3],[2,6]]},{"t":"Gone in a flash","h":"Things that come and go quickly","w":["SPLASH","SHIVER","SUMMER","COMET","WEEKEND"],"b":"DREAM","g":[[0,5],[1,4],[2,2],[4,0]]},{"t":"Over your head","h":"Things above your head","w":["ROOF","SHOWER","RAINBOW","CANOPY","CLOUD"],"b":"BIRDS","g":[[0,0],[0,1],[2,3],[3,0]]}]}; // worlds with their own ten puzzles
const W = [{"k":"wool","pc":"#FFF0B2","ec":"#5D9292","n":"Woolly Hollow","ink":"#5A2414","on":"#FFFFFF","tt":"#FFFFFF","ts":"#17474A","e":["#D6A561","#A8743C","#C99550"],"f":[["#8E2015","#E8503F","#FF9A86"],["#17474A","#2F8E90","#86D3CF"],["#5C2D7C","#9A5BC4","#D7A8F2"],["#9A5E0E","#EFA52B","#FFE09A"],["#234A7C","#3F7CC4","#A5CBF5"]],"dash":"3 4"},{"k":"wood","pc":"#F3BF82","ec":"#B37F58","n":"Timber Bay","ink":"#4A2A12","on":"#FFFFFF","tt":"#FFFFFF","ts":"#4A2A12","e":["#C08E52","#7E5129","#5F3A1E"],"f":[["#174A35","#3F9A73","#8FD8B6"]],"dash":"1 0"},{"k":"candy","pc":"#FFF0FC","ec":"#A2F5FF","n":"Sugar Cliffs","ink":"#8A1846","on":"#FFFFFF","tt":"#8A1846","ts":"#D9F6FF","e":["#F2B3CB","#D987A8","#F7C9DA"],"f":[["#A81445","#F0406F","#FFFFFF"],["#1B6E8E","#35B2DA","#FFFFFF"],["#5530B0","#8A5BE8","#FFFFFF"]],"dash":"6 7"},{"k":"clay","pc":"#D4A27C","ec":"#799D4F","n":"Clay Garden","ink":"#4E2114","on":"#FFFFFF","tt":"#20330D","ts":"#A9CC7E","e":["#C98D66","#8E4C2F","#6E3320"],"f":[["#1F5F86","#39A3DA","#BDEBFF"]],"dash":"10 12"},{"k":"ice","pc":"#FEFFFF","ec":"#54ABDF","n":"Glimmer Glacier","ink":"#0E4268","on":"#FFFFFF","tt":"#0A3557","ts":"#D9F1FF","e":["#BCD9E8","#86B7D1","#A9D0E3"],"f":[["#0E5E92","#29A8EA","#E3F8FF"]],"dash":"2 9"},{"k":"brass","pc":"#46655F","ec":"#58443B","n":"The Brassworks","ink":"#3A2414","on":"#3A2414","tt":"#FFE3A8","ts":"#1C1310","e":["#1E423D","#8A5A2A","#B97E40"],"f":[["#5A2E08","#FFB02E","#FFF0B8"],["#0F3A44","#7FD6DC","#EBFEFF"],["#4A1606","#E8743C","#FFD9BF"]],"dash":"14 5"},{"k":"moon","pc":"#635B8D","ec":"#493F78","n":"Moonrock Mile","ink":"#2B2160","on":"#FFFFFF","tt":"#FFFFFF","ts":"#1D1540","e":["#5E568C","#2A2350","#9188C8"],"f":[["#4B2FC0","#8FE3FF","#FFFFFF"]],"dash":"1 0"}];
const NODES = [[108,676],[212,664],[302,618],[262,550],[158,520],[84,456],[146,386],[256,362],[308,290],[210,232]], ISLES = [[104,690],[286,640],[106,544],[284,466],[104,384],[284,306],[136,216]], NP = ["M108 676C125.3 674.0 179.7 673.7 212 664","M212 664C244.3 654.3 293.7 637.0 302 618","M302 618C310.3 599.0 286.0 566.3 262 550","M262 550C238.0 533.7 187.7 535.7 158 520","M158 520C128.3 504.3 86.0 478.3 84 456","M84 456C82.0 433.7 117.3 401.7 146 386","M146 386C174.7 370.3 229.0 378.0 256 362","M256 362C283.0 346.0 315.7 311.7 308 290","M308 290C300.3 268.3 226.3 241.7 210 232"], IP = ["M104 690C134.3 681.7 285.7 664.3 286 640","M286 640C286.3 615.7 106.3 573.0 106 544","M106 544C105.7 515.0 284.3 492.7 284 466","M284 466C283.7 439.3 104.0 410.7 104 384","M104 384C104.0 357.3 278.7 334.0 284 306","M284 306C289.3 278.0 160.7 231.0 136 216"];
const COL = [["spool","Thread spool"],["teacosy","Cosy teapot"],["birdhouse","Birdhouse"],["boat","Toy boat"],["cupcake","Cupcake"],["lolly","Lollipop"],["cactus","Cactus"],["can","Watering can"],["globe","Snow globe"],["penguin","Pip the penguin"],["clock","Alarm clock"],["lantern","Lantern"],["rocket","Rocket"],["saturn","Tiny Saturn"],["cocoa","Mug of cocoa"],["candle","Candle"],["books","Stack of books"],["teddy","Teddy bear"],["gramo","Gramophone"],["golden","Golden yarn"],["shroom","Mushroom lamp"],["duck","Rubber duck"],["sunny","Sunflower"],["fish","Goldfish bowl"],["radio","Little radio"],["gnome","Garden gnome"],["snail","Button snail"],["robot","Tin robot"]], SLOTS = [[65,248],[152,248],[238,248],[325,248],[65,352],[152,352],[238,352],[325,352],[65,456],[152,456],[238,456],[325,456],[58,529],[332,529]];
const HOP = 0.55, SKY = 'drop-shadow(0 4px 4px rgba(30,15,10,.4))', DARK = 'brightness(0) opacity(.38)';
const DAYS = [['button', '20', { coins: 20 }], ['hint', '1 hint', { hints: 1 }], ['button', '40', { coins: 40 }], ['check', '2 checks', { checks: 2 }], ['button', '60', { coins: 60 }], ['hint', '2 hints', { hints: 2 }], ['gift', 'Surprise collectible', {}]];
const GEO = { 3: [168, 118, 46, 50], 4: [146, 101, 46, 50], 5: [139, 81.5, 46, 50], 6: [135, 66, 44, 48] }; // words: first row, row step, tile, tile step
const MATES = { wool: 'Purl', wood: 'Chip', candy: 'Bonbon', clay: 'Fern', ice: 'Flurry', brass: 'Tock', moon: 'Nova' }; // the mascot of each world
const SAVE = 'purl-save-1';
const SHOP = { hint: { one: 'hint', many: 'hints', note: 'A hint fills in one right letter.', offers: [[1, 30], [3, 75]] }, check: { one: 'check', many: 'checks', note: 'A check shows which letters are wrong.', offers: [[1, 15], [3, 35]] } };
const EARLY_PAY = 10; // buttons for each bonus letter typed in before it has dropped in
const TIPS = {
  wool: { h: 'How to play', a: 'Every row is a word. The title is your clue.', b: 'Yarn joins every pair of matching letters.', c: 'Squares with a star spell the bonus word at the bottom. Solve it early to fill them all in and earn extra buttons.', go: 'Start' },
  wood: { h: 'Mind the knotholes', a: 'Some branches disappear into a knothole.', b: 'The letters that go in at the top come out at the bottom, in any order.', c: 'Fill in a letter and its branch grows out to show you where it goes.', go: 'Start growing' },
  candy: { h: 'Stuck together', a: 'Some squares are stuck together in twos.', b: 'Fill both at once with a pair of candies.', c: 'Every other square needs typing.', go: 'Dig in' },
  clay: { h: 'Words that sprout', a: 'Some words are still seeds.', b: 'Solve a word and the next one sprouts.', c: 'Letters you already found will be waiting for you.', go: 'Start planting' },
  ice: { h: 'Frozen solid', a: 'Some letters are frozen inside the ice.', b: 'Get the squares beside one right and it melts.', c: 'You can’t type into the ice.', go: 'Start melting' },
  moon: { h: 'Floating letters', a: 'No typing up here. Tap a floating rock to use its letter.', b: 'There is one rock for each letter, and you need them all.', c: 'You still type the bonus word.', go: 'Lift off' },
  brass: { h: 'Meet the cogs', a: 'Tap a cog to turn it to its next letter.', b: 'Cogs on the same chain turn together.', c: 'Plain squares still need typing.', go: 'Start turning' } };
// the title letters, cut from each world's own material: one picture a world, ten letters to a row, in squares of 1.12 by 1.36 letter sizes
const YARN = {"ch":"!',-?ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+0123456789","adv":[0.298,0.219,0.243,0.354,0.498,0.627,0.619,0.571,0.666,0.548,0.531,0.664,0.672,0.305,0.412,0.615,0.513,0.797,0.679,0.703,0.581,0.705,0.609,0.551,0.556,0.664,0.634,0.863,0.601,0.574,0.56,0.544,0.59,0.489,0.586,0.549,0.43,0.565,0.585,0.282,0.287,0.555,0.284,0.847,0.583,0.586,0.585,0.587,0.411,0.492,0.397,0.582,0.545,0.791,0.523,0.551,0.481,0.545,0.606,0.393,0.522,0.518,0.602,0.522,0.558,0.482,0.56,0.558],"space":0.2};
const letters = (text, k, mid, base, most, room) => { // text, world, middle, baseline, largest size, widest
  const all = [...text], wide = (c) => (c === ' ' ? YARN.space + 0.05 : YARN.adv[YARN.ch.indexOf(c)]) + 0.02, long = all.reduce((n, c) => n + wide(c), 0), em = Math.min(most, room / long), out = [];
  let x = mid - (em * long) / 2;
  all.forEach((c, i) => {
    const w = wide(c) * em, n = YARN.ch.indexOf(c);
    if (c !== ' ') out.push({ x: (x + w / 2 - 0.56 * em).toFixed(2), y: (base - 0.986 * em + [0, -0.8, 0.5, -0.4, 0.8][i % 5] * (em / 37)).toFixed(2), w: (1.12 * em).toFixed(2), h: (1.36 * em).toFixed(2), rot: [-2, 1.5, -1, 2.5, -1.5, 1, 2][(i * 3) % 7],
      bg: `url(img/letters-${k}.webp)`, size: `${(11.2 * em).toFixed(2)}px ${(ROWS * 1.36 * em).toFixed(2)}px`, at: `${(-(n % 10) * 1.12 * em).toFixed(2)}px ${(-Math.floor(n / 10) * 1.36 * em).toFixed(2)}px` });
    x += w;
  });
  return out;
};
const ROWS = 7;
// ---- sound. The music is one loop, made for this game; every effect is played live, in the same key as the music, so nothing clashes.
const Sound = {
  on: { music: true, fx: true }, ctx: null, last: 0,
  ready() { // browsers only allow sound after a first tap
    try { const d = JSON.parse(localStorage.getItem('purl-sound-1')); if (d) this.on = { music: d.music !== false, fx: d.fx !== false }; } catch (e) { /* defaults */ }
    if (typeof window === 'undefined' || !(window.AudioContext || window.webkitAudioContext)) return;
    ['pointerup', 'touchend', 'click', 'keydown'].forEach((e) => window.addEventListener(e, () => this.wake(), true));
    window.addEventListener('click', (e) => { if (e.target.closest && e.target.closest('button') && Date.now() - this.last > 60) this.play('tap'); });
    document.addEventListener('visibilitychange', () => { if (!this.ctx) return; if (document.hidden) this.ctx.suspend(); else this.ctx.resume().catch(() => {}); });
  },
  wake() {
    if (!this.ctx) {
      const C = window.AudioContext || window.webkitAudioContext, c = (this.ctx = new C()), wet = c.createGain(), echo = c.createDelay(1), back = c.createGain(), soft = c.createBiquadFilter();
      this.out = c.createGain(); this.out.gain.value = 0.55; this.band = c.createGain(); this.band.gain.value = 0; this.band.connect(c.destination);
      soft.type = 'lowpass'; soft.frequency.value = 5200; this.out.connect(soft); soft.connect(c.destination);
      echo.delayTime.value = 0.21; back.gain.value = 0.28; wet.gain.value = 0.2; soft.connect(wet); wet.connect(echo); echo.connect(back); back.connect(echo); echo.connect(c.destination);
    }
    if (this.ctx.state !== 'running' && !document.hidden) this.ctx.resume().catch(() => {});
    if (this.on.music) this.tune();
  },
  tune() {
    if (this.asked) return; this.asked = true;
    fetch('audio/lofi.mp3').then((r) => { if (!r.ok) throw new Error(r.status); return r.arrayBuffer(); }).then((b) => new Promise((yes, no) => this.ctx.decodeAudioData(b, yes, no))).then((buf) => {
      const s = (this.loop = this.ctx.createBufferSource()); s.buffer = buf; s.loop = true; s.loopStart = 0.5; s.loopEnd = 0.5 + LOOP; s.connect(this.band); s.start(0, 0.5); this.level();
    }).catch(() => { this.asked = false; });
  },
  level() { const t = this.ctx.currentTime, g = this.band.gain; g.cancelScheduledValues(t); g.setTargetAtTime(this.on.music ? 0.3 : 0, t, this.on.music ? 0.9 : 0.15); },
  flip(k) {
    this.on = { ...this.on, [k]: !this.on[k] }; try { localStorage.setItem('purl-sound-1', JSON.stringify(this.on)); } catch (e) { /* not kept */ }
    if (k === 'music' && this.ctx) { if (this.on.music) this.tune(); if (this.loop) this.level(); }
  },
  note(m, at, v, long = 0.5, kind = 0) { // kind 0: thumb piano, 1: soft round tone, 2: glassy bell
    const c = this.ctx, t = c.currentTime + 0.005 + at, f = 440 * 2 ** ((m - 69) / 12);
    [[[1, 1, 1], [2, 0.22, 0.4], [5.4, 0.1, 0.12]], [[1, 1, 1], [2, 0.08, 0.5]], [[1, 0.8, 1], [3, 0.22, 0.6], [4.2, 0.1, 0.35]]][kind].forEach(([h, a, l]) => {
      const o = c.createOscillator(), g = c.createGain(); o.frequency.value = f * h; g.gain.setValueAtTime(0.0001, t); g.gain.exponentialRampToValueAtTime(v * a, t + (kind === 1 ? 0.02 : 0.005)); g.gain.exponentialRampToValueAtTime(0.0001, t + 0.03 + long * l);
      o.connect(g); g.connect(this.out); o.start(t); o.stop(t + 0.06 + long * l);
    });
  },
  knock(at, v, from, to, long) { // a felt or wooden bump
    const c = this.ctx, t = c.currentTime + 0.005 + at, o = c.createOscillator(), g = c.createGain(); o.frequency.setValueAtTime(from, t); o.frequency.exponentialRampToValueAtTime(to, t + long); g.gain.setValueAtTime(0.0001, t); g.gain.exponentialRampToValueAtTime(v, t + 0.004); g.gain.exponentialRampToValueAtTime(0.0001, t + long); o.connect(g); g.connect(this.out); o.start(t); o.stop(t + long + 0.02);
  },
  play(name, i = 0, at = 0) {
    this.last = Date.now(); if (!this.on.fx || !this.ctx || this.ctx.state !== 'running') return;
    const S = [72, 74, 76, 79, 81, 84, 86, 88, 91, 93], s = (n) => S[Math.max(0, Math.min(9, n))];
    ({
      tap: () => this.knock(at, 0.2, 420, 240, 0.07),
      put: () => { this.knock(at, 0.16, 300, 160, 0.06); this.note(s(i), at, at ? 0.14 : 0.26, 0.55); },
      cog: () => { [0, 0.07, 0.14].forEach((d) => this.knock(at + d, 0.15, 900, 520, 0.035)); this.note(67, at + 0.16, 0.16, 0.4); },
      no: () => { this.note(55, at, 0.24, 0.28, 1); this.note(52, at + 0.13, 0.22, 0.36, 1); },
      hint: () => [79, 84, 88, 91].forEach((m, k) => this.note(m, at + k * 0.06, 0.13, 0.8, 2)),
      undo: () => { this.note(76, at, 0.16, 0.25); this.note(72, at + 0.07, 0.16, 0.3); },
      good: () => { this.note(76, at, 0.2, 0.5); this.note(84, at + 0.11, 0.2, 0.8); },
      word: () => [72, 76, 79, 84, 88].forEach((m, k) => this.note(m, at + k * 0.075, 0.2, 0.9)),
      drop: () => { this.note(s(5 + i), at, 0.15, 0.7, 2); this.knock(at, 0.12, 360, 200, 0.06); },
      bonus: () => [76, 79, 84, 88, 91, 96].forEach((m, k) => this.note(m, at + k * 0.08, 0.17, 1.2, 2)),
      win: () => { [60, 67, 72, 76].forEach((m) => this.note(m, at, 0.15, 1.8, 1)); [79, 84, 88, 86, 91].forEach((m, k) => this.note(m, at + 0.1 + k * 0.13, 0.2, 1.2)); },
      coin: () => { this.note(88, at, 0.18, 0.3, 2); this.note(93, at + 0.08, 0.2, 0.8, 2); },
      hop: () => { this.knock(at, 0.3, 190, 430, 0.16); this.knock(at + 0.62, 0.3, 240, 110, 0.12); },
    })[name]();
  },
};
const LOOP = 101.0526; // the music's length in seconds
const curve = (a, b, c, d, u) => { const n = 1 - u; return [0, 1].map((k) => n * n * n * a[k] + 3 * n * n * u * b[k] + 3 * n * u * u * c[k] + u * u * u * d[k]); };
// ---- the lines that join matching squares, drawn from what each world is made of. Every line is a short stack of shapes that follow its curve.
const made = {};
const strand = (d, k, lit, [dark, main, light]) => { // the line, the world, whether it has its colour yet, its colours
  const key = d + k + lit + main; if (made[key]) return made[key];
  const [x0, y0, ...c] = d.match(/-?[\d.]+(?:e-?\d+)?/g).map(Number), raw = [...Array(81)].map((_, i) => curve([x0, y0], [c[0], c[1]], [c[2], c[3]], [c[4], c[5]], i / 80)), run = [0];
  raw.forEach((p, i) => { if (i) run.push(run[i - 1] + Math.hypot(p[0] - raw[i - 1][0], p[1] - raw[i - 1][1])); });
  const L = run[80], f = (n) => n.toFixed(1);
  const on = (s, off = 0) => { // the spot s along the line and off to its side
    const q = Math.max(0, Math.min(L, s)); let i = 1; while (i < 80 && run[i] < q) i++;
    const u = (q - run[i - 1]) / (run[i] - run[i - 1] || 1), a = raw[i - 1], b = raw[i], n = Math.hypot(b[0] - a[0], b[1] - a[1]) || 1, tx = (b[0] - a[0]) / n, ty = (b[1] - a[1]) / n, o = s - q;
    return [a[0] + (b[0] - a[0]) * u - ty * off + tx * o, a[1] + (b[1] - a[1]) * u + tx * off + ty * o];
  };
  const pt = (s, o) => on(s, o).map(f).join(' '), every = (step, fn, from = 0) => { const n = Math.max(1, Math.round((L - 2 * from) / step)); return [...Array(n)].map((_, i) => fn(from + ((i + 0.5) * (L - 2 * from)) / n, i, (L - 2 * from) / n)).join(''); };
  const edge = (r) => { const n = Math.ceil(L / 1.5), a = [], b = []; for (let i = 0; i <= n; i++) { const s = (i * L) / n; a.push(pt(s, -r(s, 0))); b.unshift(pt(s, r(s, 1))); } return 'M' + a.concat(b).join('L') + 'Z'; };
  const dot = (s, o, r) => { const [x, y] = on(s, o); return `M${f(x - r)} ${f(y)}a${r} ${r} 0 1 0 ${2 * r} 0a${r} ${r} 0 1 0 ${-2 * r} 0Z`; };
  const S = (path, stroke, w, o = 1) => ({ d: path, fill: 'none', stroke, w, o }), F = (path, fill, stroke = 'none', w = 0, o = 1) => ({ d: path, fill, stroke, w, o });
  const leaf = (s, side, l) => `M${pt(s, side * 3)}Q${pt(s - 1, side * (4 + l))} ${pt(s + l, side * (4 + l * 0.8))}Q${pt(s + l * 0.9, side * 3.5)} ${pt(s, side * 3)}Z`, shade = S(d, '#1B0F0A', 13, 0.2); shade.low = 3;
  const wave = (n) => Math.sin(n * 12.9898) * 0.5 + Math.sin(n * 4.1414) * 0.5;
  const art = {
    wool() { // two-ply yarn: plump slanted twists with a soft, bumpy edge and a few loose hairs
      const n = Math.max(2, Math.round(L / 8.2)), p = L / n;
      return [shade, S(every(9, (s, i) => `M${pt(s, i % 2 ? 5 : -5)}Q${pt(s + 2, i % 2 ? 8.6 : -8.6)} ${pt(s + 5 + (i % 3), i % 2 ? 8 : -9)}`), main, 0.9, 0.9),
        F(edge((s, b) => 5.5 + 1.5 * Math.abs(Math.sin((Math.PI * (s + (b ? -2.6 : 2.6))) / p))), main, dark, 1.4),
        S(every(p, (s) => `M${pt(s - 4.8, -5.8)}C${pt(s - 0.5, -4.6)} ${pt(s + 0.5, 4.6)} ${pt(s + 4.8, 5.8)}`), dark, 1.5, 0.75),
        S(every(p, (s) => `M${pt(s - 0.4, -4)}Q${pt(s + 2.6, -1.8)} ${pt(s + 4.2, 1.6)}`), light, 1.9, 0.85),
        S(every(p, (s) => `M${pt(s - 2.6, -4.6)}Q${pt(s + 0.8, -1.4)} ${pt(s + 2, 2.6)}`), light, 0.7, 0.5)];
    },
    knit() { // a knitted cord: a row of plump V stitches, each tucked into the one before
      const n = Math.max(3, Math.round(L / 7)), p = L / n, st = [...Array(n + 1)].map((_, i) => i * p - 4), leg = (s, o) => `M${pt(s, o * 0.4)}C${pt(s + 0.5, o * 4.5)} ${pt(s + 4.5, o * 8.6)} ${pt(s + 9.4, o * 8.4)}C${pt(s + 11.4, o * 7)} ${pt(s + 9, o * 2.4)} ${pt(s + 5.6, o * 0.4)}Z`;
      return [{ ...S(d, '#1B0F0A', 17, 0.22), low: 3 }, S(d, dark, 14.5), F(st.map((s) => leg(s, 1) + leg(s, -1)).join(''), main, dark, 1), S(st.map((s) => `M${pt(s + 2, -2.4)}Q${pt(s + 4, -5.6)} ${pt(s + 8, -6.6)}M${pt(s + 2, 2)}Q${pt(s + 4, 4.6)} ${pt(s + 8, 5.8)}`).join(''), light, 1.3, 0.75)];
    },
    wood() { // a branch: bark, knots, and leaves once it comes alive
      const r = (s, b) => 5.1 + 0.9 * wave(Math.round(s / 4) + b * 9 + 3) + (Math.max(0, 6 - s) + Math.max(0, 6 - L + s)) * 0.25;
      const bark = [shade, F(edge(r), lit ? '#9A6233' : main, lit ? '#4F2E14' : dark, 1.4), S([-2.6, 0.4, 3].map((o, j) => every(17, (s, i) => `M${pt(s - 6 + j * 3, o)}Q${pt(s, o + 1.2 * wave(i + j))} ${pt(s + 5 + j, o)}`)).join(''), lit ? '#5F3A1B' : dark, 1.1, 0.7), S(every(23, (s) => `M${pt(s - 6, -3.6)}L${pt(s + 5, -3.4)}`), lit ? '#D9A266' : light, 1.3, 0.8), S(every(46, (s) => dot(s, 0.6, 1.8), 10), lit ? '#4F2E14' : dark, 1)];
      return lit ? [...bark, F(every(19, (s, i) => leaf(s - 4, i % 2 ? 1 : -1, 9.5), 7), main, dark, 1), S(every(19, (s, i) => `M${pt(s - 3, i % 2 ? 4 : -4)}L${pt(s + 2.4, i % 2 ? 9 : -9)}`, 7), light, 0.9, 0.9)] : bark;
    },
    candy() { // a sugar stick with stripes winding round it and a wet shine
      const band = (s, w) => `M${pt(s - 5, -5.6)}C${pt(s - 1, -4)} ${pt(s + 1, 4)} ${pt(s + 5, 5.6)}L${pt(s + 5 + w, 5.6)}C${pt(s + 1 + w, 4)} ${pt(s - 1 + w, -4)} ${pt(s - 5 + w, -5.6)}Z`;
      return [shade, S(d, dark, 13.4), S(d, lit ? '#FFFFFF' : light, 11.2), F(every(12.5, (s) => band(s - 3, 6), 5), main), S(every(12.5, (s) => `M${pt(s + 7, -4)}C${pt(s + 9, -2)} ${pt(s + 9, 2)} ${pt(s + 11, 4)}`, 5), main, 1, 0.55), S(every(L, () => 'M' + [...Array(21)].map((_, i) => pt((i * L) / 20, -2.9)).join('L')), '#FFFFFF', 2.2, 0.75)];
    },
    clay() { // a garden stream: a furrow with pebbles along its banks, and water once it runs
      const bank = [shade, F(edge((s, b) => 6.6 + 0.8 * wave(Math.round(s / 5) + b * 5)), '#A8572F', '#6E3320', 1.3), S(d, lit ? dark : '#6E3320', 8.6), S(d, lit ? main : '#87482B', 6.8)];
      const pebble = [F(every(15, (s, i) => dot(s, i % 2 ? 6.3 : -6.3, 1.9 + 0.5 * wave(i))), '#F0D3B2', '#8E4C2F', 0.9)];
      return lit ? [...bank, S([-1.7, 1.5].map((o, j) => every(14, (s) => `M${pt(s - 4 + j * 6, o)}Q${pt(s - 1 + j * 6, o - 1.8)} ${pt(s + 2 + j * 6, o)}`)).join(''), light, 1.3, 0.95), ...pebble,
        F(every(44, (s, i) => [0, 1, 2, 3, 4].map((a) => { const [x, y] = on(s, i % 2 ? -6.6 : 6.6), z = (a * 2 * Math.PI) / 5; return `M${f(x + 2.6 * Math.cos(z) - 2)} ${f(y + 2.6 * Math.sin(z))}a2 2 0 1 0 4 0a2 2 0 1 0 -4 0Z`; }).join(''), 12), '#FF9DB6', '#B23A5E', 0.6), F(every(44, (s, i) => dot(s, i % 2 ? -6.6 : 6.6, 1.5), 12), '#FFD54A')] : [...bank, S(every(16, (s, i) => `M${pt(s - 2, wave(i) * 2)}l.1 0`), '#C98D66', 1.8, 0.8), ...pebble];
    },
    ice() { // a cut icicle: long facets, a frosty rim, snow along the top and a glint here and there
      const n = Math.max(2, Math.round(L / 15)), p = L / n, r = (s, b) => 4.8 + 1.7 * Math.abs((((s + (b ? p / 2 : 0)) / p) % 1) - 0.5) * 2;
      const star = (s, o, z) => { const [x, y] = on(s, o); return `M${f(x)} ${f(y - z)}L${f(x + z * 0.24)} ${f(y - z * 0.24)}L${f(x + z)} ${f(y)}L${f(x + z * 0.24)} ${f(y + z * 0.24)}L${f(x)} ${f(y + z)}L${f(x - z * 0.24)} ${f(y + z * 0.24)}L${f(x - z)} ${f(y)}L${f(x - z * 0.24)} ${f(y - z * 0.24)}Z`; };
      return [shade, F(edge(r), lit ? main : '#CBE6F4', lit ? dark : '#6FA6C4', 1.5), F(every(p, (s) => `M${pt(s - p / 2, -4.4)}L${pt(s, -1)}L${pt(s + p / 2, -4.4)}L${pt(s, -5.6)}Z`), '#FFFFFF', 'none', 0, 0.6), F(every(p, (s) => `M${pt(s - p / 2, 1.2)}L${pt(s, 5.4)}L${pt(s + p / 2, 1.2)}L${pt(s, -1)}Z`), dark, 'none', 0, lit ? 0.28 : 0.13), S(every(p, (s) => `M${pt(s - p / 2, -4.4)}L${pt(s, -1)}L${pt(s + p / 2, -4.4)}M${pt(s, -1)}L${pt(s, 5)}`), '#FFFFFF', 0.9, 0.85),
        F(every(27, (s, i) => dot(s, -5.8, 2.5) + dot(s + 3.6, -6, 1.8) + dot(s - 3.2, -5.6, 1.7), 6), '#FFFFFF', '#A9D0E3', 0.5), ...(lit ? [F(every(38, (s) => star(s + 9, 1, 5), 8), '#FFFFFF')] : [])];
    },
    brass() { // a drive chain: links and pins
      const n = Math.max(2, Math.round(L / 11)), p = L / n, link = (s, w, h) => { const q = w / 2; return `M${pt(s - q, -h)}L${pt(s - q * 0.4, -h * 0.72)}L${pt(s + q * 0.4, -h * 0.72)}L${pt(s + q, -h)}Q${pt(s + q + h * 1.15, 0)} ${pt(s + q, h)}L${pt(s + q * 0.4, h * 0.72)}L${pt(s - q * 0.4, h * 0.72)}L${pt(s - q, h)}Q${pt(s - q - h * 1.15, 0)} ${pt(s - q, -h)}Z`; }, body = lit ? main : '#8A6A48', rim = lit ? dark : '#2E1D10', shine = lit ? light : '#C9A274';
      shade.w = 11; return [shade, S(d, rim, 4.5), F(every(p, (s, i) => (i % 2 ? link(s, p - 1, 4) : '')), body, rim, 1.3, 1), F(every(p, (s, i) => (i % 2 ? '' : link(s, p, 5.4))), body, rim, 1.4), S(every(p, (s, i) => (i % 2 ? '' : `M${pt(s - p * 0.5, -3.6)}L${pt(s - p * 0.2, -2.5)}L${pt(s + p * 0.2, -2.5)}L${pt(s + p * 0.5, -3.6)}`)), shine, 1.2, 0.9), F([...Array(n + 1)].map((_, i) => dot(i * p, 0, 1.9)).join(''), shine, rim, 1)];
    },
    moon() { // starlight: a glowing trail with stars in it
      const star = (s, o, z) => { const [x, y] = on(s, o); return `M${f(x)} ${f(y - z)}Q${f(x)} ${f(y)} ${f(x + z)} ${f(y)}Q${f(x)} ${f(y)} ${f(x)} ${f(y + z)}Q${f(x)} ${f(y)} ${f(x - z)} ${f(y)}Q${f(x)} ${f(y)} ${f(x)} ${f(y - z)}Z`; };
      return lit ? [S(d, '#7C5CFF', 15, 0.3), S(d, dark, 10.5), S(d, main, 6.6, 0.9), S(d, '#FFFFFF', 2.4, 0.9), F(every(11, (s, i) => dot(s, (i % 2 ? 1 : -1) * (5.4 + wave(i)), 1.1)), '#FFFFFF'), F(every(27, (s, i) => star(s, i % 2 ? 1.5 : -1.5, 8), 5), '#FFFFFF', '#8FE3FF', 0.6)]
        : [S(d, '#241C48', 11, 0.85), S(d, '#3B3170', 7.5), F(every(9, (s, i) => dot(s, wave(i) * 1.8, 1)), '#A99FDC'), F(every(27, (s, i) => star(s, 0, 5.4), 5), '#CFC6F7')];
    },
  }[k]().filter((x) => x.d).map((x) => ({ ...x, low: x.low || 0 }));
  return (made[key] = art);
};
const GIFTS = [[3, 14], [7, 15], [14, 16], [21, 17], [30, 18], [50, 19]]; // days in a row, and the collectible they bring
const STORE = [[20, 150], [21, 200], [22, 250], [23, 300], [24, 400], [25, 500], [26, 650], [27, 800]]; // collectibles for sale, and their price in buttons
const DAILY_PAY = 50;
const dayNo = () => { const d = new Date(); return Math.round(Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()) / 864e5); }; // days since 1970, by the player's own calendar
const dayWorld = (n) => (n + 3) % 7; // Monday is Woolly Hollow, Sunday is Moonrock Mile
const dayPlace = (n, open) => { const w = dayWorld(n), c = [0, 1, 2, 4].filter((i) => open[i]); return open[w] ? w : c[n % c.length]; }; // where it is played: a world still locked lends its words to an open one
const dayPuzzle = (n, k) => { // the words of the day, plain when they are away from their own world
  const o = W[dayWorld(n)].k, L = DAILY[o][Math.floor((n + 3) / 7) % 12]; if (o === k) return L;
  return { t: L.t, h: L.h, w: L.w, b: L.b, g: [...L.g, ...(L.c || []).slice(0, 2).map(([w, i]) => [w, i])] };
};
const cut = (d, a, b) => { // the part of a curve from a to b
  const n = d.match(/-?[\d.]+/g).map(Number), P = [n.slice(0, 2), n.slice(2, 4), n.slice(4, 6), n.slice(6, 8)], mix = (p, q, t) => p.map((v, i) => v + (q[i] - v) * t);
  const split = (c, t) => { const [p, q, r, z] = c, e = mix(p, q, t), f = mix(q, r, t), g = mix(r, z, t), h = mix(e, f, t), i = mix(f, g, t), j = mix(h, i, t); return [[p, e, h, j], [j, i, g, z]]; };
  const [p, q, r, z] = split(split(P, b)[0], a / b)[1].map((v) => v.map((x) => x.toFixed(1)).join(' ')); return `M${p}C${q} ${r} ${z}`;
};
const today = () => { const d = new Date(); return d.getFullYear() + '-' + (d.getMonth() + 1) + '-' + d.getDate(); };
const still = () => typeof matchMedia === 'function' && matchMedia('(prefers-reduced-motion: reduce)').matches;
// where the Play button (132 x 48) hides no level, prize or bar
const road = (k) => (k === 'wool' ? 'knit' : k); // what a world's path is made of
// the open water between two islands, as a part of the way from one to the next
const GAP = IP.map((d, i) => { const n = d.match(/-?[\d.]+/g).map(Number), at = (t) => curve(n.slice(0, 2), n.slice(2, 4), n.slice(4, 6), n.slice(6, 8), t), out = ([x, y], [a, b]) => Math.hypot((x - a) / 74, (y - b - 4) / 56) > 1, t = [...Array(101)].map((_, q) => q / 100).filter((q) => out(at(q), ISLES[i]) && out(at(q), ISLES[i + 1])); return t.length > 8 ? [t[0], t[t.length - 1]] : [0.36, 0.64]; });
const spot = ([x, y]) => {
  const solid = [...NODES.map(([a, b]) => [a - 26, b - 26, 52, 52]), ...[4, 9].map((i) => [NODES[i][0] - 24 + (i === 4 ? -7 : 46), NODES[i][1] - 24 + (i === 4 ? 46 : -48), 62, 66]), [x - 38, y - 70, 76, 90], [0, 0, 390, 96], [0, 745, 390, 99]];
  const tries = [[x - 66, y - 122], [x - 176, y - 58], [x + 44, y - 58], [x + 44, y - 20], [x - 176, y - 20], [x - 160, y - 84], [x + 28, y - 84], [x - 66, y + 32], [x - 110, y - 126], [x - 20, y - 126]].map(([a, b]) => [Math.max(12, Math.min(246, a)), b]);
  const hits = ([a, b]) => solid.reduce((n, [c, d, w, h]) => n + Math.max(0, Math.min(a + 134, c + w) - Math.max(a - 2, c)) * Math.max(0, Math.min(b + 54, d + h) - Math.max(b - 2, d)), 0);
  return tries.reduce((m, p) => (hits(p) < hits(m) ? p : m));
};
class Component extends DCLogic {
  state = { g: null };
  jobs = [];
  lines = [];
  pace = 1; // tests set this lower to see more bubbles
  later(f, ms) { this.jobs.push(setTimeout(f, ms)); }
  // Once in a while, playing or not, one square picked at random rocks a little from side to side and settles.
  // Only ever one at a time, 10 to 16 seconds apart, and never the square being typed in.
  watch() { this.eye = setTimeout(() => { this.nudge(); this.watch(); }, 1000); }
  nudge() {
    const s = this.g(), p = s.p, now = Date.now(), off = this.props.turning === false || this.props.turning === 'false';
    if (off || s.screen !== 'play' || !p || p.won) { this.due = 0; return; }
    if (!this.due) this.due = now + 7000;
    if (now < this.due || (now < (this.busy || 0) && now < this.due + 5000)) return; // lets a word finish its own celebration first
    const m = this.model(s), last = (this.state.nudge || {}).id, all = [];
    m.ws.forEach((w, r) => [...w].forEach((_, i) => { if (!(p.sel[0] === r && p.sel[1] === i) && r * 10 + i !== last) all.push(r * 10 + i); }));
    this.due = now + 10000 + Math.random() * 6000;
    this.setState({ nudge: { id: all[Math.floor(Math.random() * all.length)], n: ((this.state.nudge || { n: 0 }).n) + 1 } });
  }
  // Now and then one bubble runs along a coloured thread, down or up, and is gone when it arrives. It is moved here frame by
  // frame, not with CSS offset-path: iPhones draw that for one frame in fifty, so whatever rides on it flashes in and out.
  drift(now) {
    this.frame = requestAnimationFrame((t) => this.drift(t));
    const el = document.querySelector('[data-bubble]'), s = this.g(), quiet = s.screen === 'map' ? s.go || this.state.menu : s.screen !== 'play' || !s.p || s.p.won || this.state.shop;
    if (el !== this.ball) { this.ball = el; this.trip1 = this.lastLine = null; this.rest = now + (s.screen === 'map' ? 900 : 5000 * this.pace); }
    if (!el) return;
    let b = this.trip1; const line = b && this.lines[b.x];
    if (b && (quiet || !line || !line.on || now - b.from > b.ms)) { el.style.opacity = 0; this.trip1 = b = null; this.rest = now + (s.screen === 'map' ? 1100 : (8000 + Math.random() * 5000) * this.pace); }
    if (!b) {
      if (quiet || now < (this.rest || (this.rest = now + 1500))) return;
      const can = this.lines.filter((l) => l.on && (l.x !== this.lastLine)), all = can.length ? can : this.lines.filter((l) => l.on); if (!all.length) return;
      const l = all[Math.floor(Math.random() * all.length)], len = l.pts.reduce((n, q, i) => (i ? n + Math.hypot(q[0] - l.pts[i - 1][0], q[1] - l.pts[i - 1][1]) : 0), 0);
      b = this.trip1 = { x: l.x, from: now, ms: 1000 + len * 9, up: Math.random() < 0.5 }; this.lastLine = l.x;
      el.style.borderColor = l.c[0]; el.style.background = `radial-gradient(circle at 33% 28%, #FFFFFF 0 13%, ${l.c[2]} 32%, ${l.c[1]} 78%)`;
    }
    const half = s.screen === 'map' ? 14 : 9.5, u = Math.min(1, Math.max(0, (now - b.from) / b.ms)), e = u * u * (3 - 2 * u), z = (b.up ? 1 - e : e) * 24, i = Math.min(23, Math.floor(z)), P = this.lines[b.x].pts, k = z - i;
    const x = P[i][0] + (P[i + 1][0] - P[i][0]) * k, y = P[i][1] + (P[i + 1][1] - P[i][1]) * k, big = u < 0.16 ? 0.4 + 0.6 * (u / 0.16) : u > 0.86 ? 1 + (u - 0.86) * 3 : 1;
    el.style.transform = `translate3d(${(x - half).toFixed(2)}px, ${(y - half).toFixed(2)}px, 0) scale(${big.toFixed(3)})`; el.style.opacity = (u < 0.1 ? u * 10 : u > 0.86 ? Math.max(0, (1 - u) / 0.14) : 1).toFixed(3);
  }
  // ---- Purl's home: drag a collectible anywhere, let go, and it drops into the closest cubby
  justDragged() { return Date.now() - (this.dragEnd || 0) < 350; }
  nearest(x, y, c) { // the closest cubby. One that already lives in a cubby can trade places; one off the floor takes the closest free one
    const s = this.g(), home = Object.values(s.placed).includes(c);
    return SLOTS.map(([a, b], j) => ({ i: j + (this.state.room ? 14 : 0), d: Math.hypot(a - x, b - 28 - y) })).filter(({ i }) => home || s.placed[i] === undefined).sort((p, q) => p.d - q.d)[0].i;
  }
  touch(c, i) { // a tap without dragging: picks a thing up, puts it down again, or sets what was picked up in the cubby tapped
    const k = this.g().pick; if (k !== null && k !== c && i !== undefined) this.settle(k, i); else if (c !== undefined) this.up({ pick: k === c ? null : c });
  }
  settle(c, i, from) { // put it there, and let everything that moved glide from where it was
    const s = this.g(), old = Object.keys(s.placed).find((k) => s.placed[k] === c), other = s.placed[i], placed = { ...s.placed }, was = {};
    const at = (k) => { const el = document.querySelector(k); if (!el) return null; const r = el.getBoundingClientRect(), u = r.width / (el.offsetWidth || 1); return { x: r.left + r.width / 2, y: r.top + r.height / 2 + (k.includes('slot') ? 12 * u : 0), z: el.dataset.loose ? el.offsetWidth / 88 : 1 }; };
    const live = typeof document !== 'undefined' && !still();
    if (live) { was[i] = from !== undefined ? from : at(old === undefined ? `[data-loose="${c}"]` : `[data-slot="${old}"]`); if (old !== undefined && other !== undefined && +old !== i) was[old] = at(`[data-slot="${i}"]`); }
    if (old !== undefined) { delete placed[old]; if (other !== undefined && +old !== i) placed[old] = other; }
    placed[i] = c; this.up({ placed, pick: null, last: i }); Sound.play('drop', 1);
    if (live) requestAnimationFrame(() => Object.entries(was).forEach(([k, w]) => {
      const el = document.querySelector(`[data-slot="${k}"]`), pic = el && el.querySelector('img'); if (!pic || !w || !pic.animate) return;
      const r = el.getBoundingClientRect(), u = r.width / el.offsetWidth, x = (w.x - r.left - r.width / 2) / u, y = (w.y - r.top - r.height / 2 - 12 * u) / u;
      el.style.zIndex = 5; pic.animate([{ transform: `translate(${x}px, ${y}px) scale(${w.z || 1})`, easing: 'cubic-bezier(.3,.1,.3,1)' }, { transform: 'translate(0, 0) scale(1.06, .92)', offset: 0.7 }, { transform: 'translate(0, 0) scale(.97, 1.04)', offset: 0.85 }, { transform: 'none' }], { duration: 340 }).onfinish = () => { el.style.zIndex = ''; };
    }));
  }
  grab(e, c) {
    if (this.dragging || (e.button !== undefined && e.button > 0)) return;
    const el = e.currentTarget, id = e.pointerId, r = el.getBoundingClientRect(), u = r.width / el.offsetWidth, slot = el.dataset.slot !== undefined, z = slot ? 1 : el.offsetWidth / 88, x0 = e.clientX, y0 = e.clientY;
    const mid = [r.left + r.width / 2, r.top + r.height / 2 + (slot ? 12 * u : 0)], room = el.parentElement.getBoundingClientRect(); let dx = 0, dy = 0, moved = false, near = null, big = 1.12 / z;
    this.dragging = true; try { el.setPointerCapture(id); } catch (_) { /* the listeners below still follow the finger */ }
    const spot = () => [mid[0] + dx, mid[1] + dy], mark = (i) => { near = i; };
    const move = (v) => {
      if (v.pointerId !== id) return; dx = v.clientX - x0; dy = v.clientY - y0; if (!moved && Math.hypot(dx, dy) < 6) return;
      if (!moved) { moved = true; el.style.zIndex = 9; el.style.cursor = 'grabbing'; Sound.play('tap'); }
      el.style.transform = `translate(${dx / u}px, ${dy / u}px) scale(${big})`; const [x, y] = spot(); mark(this.nearest((x - room.left) / u, (y - room.top) / u, c)); v.preventDefault();
    };
    const end = (v) => {
      if (v.pointerId !== id) return; ['pointermove', 'pointerup', 'pointercancel'].forEach((n, k) => window.removeEventListener(n, k ? end : move)); this.dragging = false;
      const to = near, [x, y] = spot(); mark(null); if (!moved) { if (v.type === 'pointerup') { this.touch(c, slot ? +el.dataset.slot : undefined); this.dragEnd = Date.now(); } return; } el.style.transform = ''; el.style.zIndex = ''; el.style.cursor = 'grab'; this.dragEnd = Date.now();
      const door = document.querySelector('[data-door]'), q = door && door.getBoundingClientRect();
      if (v.type === 'pointerup' && q && Math.hypot(q.left + q.width / 2 - x, q.top + q.height / 2 - y) < 40 * u) { // dropped on the arrow: it goes through to the other room
        const other = this.state.room ? 0 : 14, free = [...Array(14)].map((_, i) => i + other).find((i) => this.g().placed[i] === undefined);
        if (free !== undefined) { this.setState({ room: other ? 1 : 0 }); return this.settle(c, free, null); }
      }
      if (v.type === 'pointerup') this.settle(c, to, { x, y, z: 1.12 }); else this.setState({});
    };
    window.addEventListener('pointermove', move, { passive: false }); window.addEventListener('pointerup', end); window.addEventListener('pointercancel', end);
  }
  componentDidMount() {
    if (this.real()) Sound.ready();
    if (!still()) { this.watch(); if (typeof requestAnimationFrame === 'function') this.drift(typeof performance === 'undefined' ? 0 : performance.now()); }
    if (this.real() && typeof window !== 'undefined') { this.hear = (e) => { if (e.key === SAVE) this.setState({ g: this.load(), menu: null }); }; window.addEventListener('storage', this.hear); }
    const s = this.props.screen;
    if (s === 'demo') { if (!still()) { this.auto = true; this.later(() => this.demo(), 1600); } return; }
    if ((s !== 'travel' && s !== 'unlock') || still()) return;
    const run = () => {
      if (this.touched) return;
      const g = this.init(); this.trip = (this.trip || 0) + 1; g.go.n = this.trip; this.setState({ g });
      this.later(() => { if (!this.touched) this.arrive(); }, s === 'travel' ? 2300 : 3500);
      this.later(run, s === 'travel' ? 5200 : 7000);
    };
    run();
  }
  demo() { // plays itself until someone taps
    if (this.touched) return;
    const g = this.g(), p = g.p; let wait = 1500;
    if (p.won) { this.setState({ g: this.init() }); wait = 1800; }
    else {
      const m = this.model(g), [w, i] = this.wrong(m, p, p.sel[0]) || [0, 0], cog = m.cog[m.root(w, i)];
      if (!this.lock(m, p, w, i)) {
        if (cog) this.turn(w, i); else this.fill(m, [w, i]);
        const q = this.g().p, f = q.fx; wait = 1000 * Math.max(cog ? 0.9 : 1.5, ...Object.values(f.at).map((t) => t + 1.6), ...Object.values(f.open).map((t) => t + 1.2), ...f.fly.map((x) => x.at + 1.4)); if (this.ok(m, q, m.n) && this.main(m, q)) wait += 3600;
      }
    }
    this.later(() => this.demo(), wait);
  }
  componentWillUnmount() { if (this.frame) cancelAnimationFrame(this.frame); this.jobs.forEach(clearTimeout); clearTimeout(this.eye); if (this.hear) window.removeEventListener('storage', this.hear); }
  init() {
    if (this.real()) return this.load();
    const scr = this.props.screen, w = Math.max(0, Math.min(6, (this.props.world || 3) - 1)), lv = Math.max(0, Math.min(9, (this.props.level || 7) - 1)), full = scr === 'homeFull', un = scr === 'unlock';
    let s = { screen: { travel: 'path', won: 'play', demo: 'play', fresh: 'play', worldMap: 'map', homeFull: 'home', unlock: 'map' }[scr] || scr, w, lv, prog: W.map((_, i) => (i < w || full ? 10 : i === w ? lv : 0)), open: W.map((_, i) => i <= w), coins: 340, hints: 3, checks: 3,
      owned: COL.map((_, i) => i).filter((i) => full || i <= w * 2), placed: full ? Object.fromEntries([8, 1, 12, 5, 3, 13, 9, 2, 10, 6, 4, 11, 0, 7].map((c, i) => [i, c])) : { 1: 0, 4: 3, 7: 2 }, day: 3, claimed: false, dayOn: '', on: today(), seen: [], held: null, go: null, pick: null, last: null, p: null, dp: null, dheld: null, streak: 0, best: 0, sday: 0, solved: [] };
    if (s.screen === 'play') s.p = this.deal(s, scr === 'won' ? 'all' : scr === 'fresh' ? 'fresh' : 'mid');
    if (scr === 'won') s = { ...s, ...this.award(s, s.p) };
    if (scr === 'travel') { s.lv = 7; s.prog[w] = 7; s.go = still() ? null : { from: 6, to: 7, n: 1 }; }
    if (un) { s.prog[w] = 10; s.lv = 0; s.w = w + 1; s.go = still() ? null : { from: w, to: w + 1, n: 1 }; if (still()) s.open[w + 1] = true; }
    return s;
  }
  // ---- progress, kept in this browser. Only the real game saves: the boards that show one moment never do.
  real() { return (this.props.screen || 'map') === 'map'; }
  blank() { return { screen: 'map', w: 0, lv: 0, prog: W.map(() => 0), open: W.map((_, i) => i === 0), coins: 0, hints: 3, checks: 3, owned: [], placed: {}, day: 1, claimed: false, dayOn: '', on: today(), seen: [], held: null, go: null, pick: null, last: null, p: null, dp: null, dheld: null, streak: 0, best: 0, sday: 0, solved: [] }; }
  load() {
    const s = this.blank(); let d = null;
    try { d = JSON.parse(localStorage.getItem(SAVE)); localStorage.setItem(SAVE + '-test', '1'); localStorage.removeItem(SAVE + '-test'); this.kept = true; } catch (e) { this.kept = false; }
    if (!d || d.v !== 1) return s;
    const int = (x, a, b, z) => (Number.isInteger(x) && x >= a && x <= b ? x : z), arr = (x) => (Array.isArray(x) ? x : []), txt = (x) => (typeof x === 'string' ? x : '');
    s.prog = s.prog.map((z, i) => int(arr(d.prog)[i], 0, 10, z)); s.open = s.open.map((z, i) => z || s.prog[i - 1] === 10); for (let i = 1; i < 7; i++) s.open[i] = s.open[i] && s.open[i - 1]; // a world opens when the one before it is finished
    s.w = int(d.w, 0, 6, 0); s.lv = Math.min(int(d.lv, 0, 9, 0), s.prog[s.w], 9); if (!s.open[s.w]) { s.w = s.open.lastIndexOf(true); s.lv = Math.min(s.prog[s.w], 9); }
    s.coins = int(d.coins, 0, 1e9, 0); s.hints = int(d.hints, 0, 999, 3); s.checks = int(d.checks, 0, 999, 3); s.owned = [...new Set(arr(d.owned).filter((c) => int(c, 0, COL.length - 1, -1) >= 0))];
    Object.entries(d.placed || {}).forEach(([k, c]) => { if (+k >= 0 && +k < 28 && SLOTS[k % 14] && s.owned.includes(c) && !Object.values(s.placed).includes(c)) s.placed[k] = c; });
    s.day = int(d.day, 1, 7, 1); s.claimed = d.claimed === true; s.dayOn = txt(d.dayOn); s.on = txt(d.on); s.seen = arr(d.seen).filter((x) => Number.isInteger(x));
    const h = d.held; if (h && int(h.w, 0, 6, -1) >= 0 && int(h.lv, 0, 9, -1) >= 0 && h.p && typeof h.p.val === 'object' && h.p.val && typeof h.p.fixed === 'object' && h.p.fixed) s.held = h;
    s.streak = int(d.streak, 0, 1e5, 0); s.best = Math.max(s.streak, int(d.best, 0, 1e5, 0)); s.sday = int(d.sday, 0, 1e6, 0); s.solved = arr(d.solved).filter((x) => Number.isInteger(x)).slice(-21);
    const q = d.dheld; if (q && Number.isInteger(q.n) && q.p && typeof q.p.val === 'object' && q.p.val && typeof q.p.fixed === 'object' && q.p.fixed) s.dheld = q;
    return { ...s, ...this.newDay(s) };
  }
  newDay(s) { // a new date tops hints and checks back up to three, and readies the next bonus
    const t = today(), x = {};
    if (s.on !== t) Object.assign(x, { on: t, hints: Math.max(3, s.hints), checks: Math.max(3, s.checks) });
    if (s.claimed && s.dayOn && s.dayOn !== t) Object.assign(x, { claimed: false, day: (s.day % 7) + 1 });
    return x;
  }
  bare(p) { return { val: p.val, fixed: p.fixed, used: p.used, sel: p.sel, early: p.early || 0 }; }
  hold(s) { return s.p && !s.dp ? (s.p.won ? null : { w: s.w, lv: s.lv, t: this.tag(s), p: this.bare(s.p) }) : s.held; }
  dhold(s) { return s.p && s.dp ? (s.p.won ? null : { n: s.dp.n, w: s.w, t: this.tag(s), p: this.bare(s.p) }) : s.dheld; } // the daily puzzle is kept apart, so a half-finished level waits too
  dayW(n, s) { const h = s.dheld, open = this.opened(s); return s.dp && s.dp.n === n ? s.w : h && h.n === n && open[h.w] ? h.w : dayPlace(n, open); } // a puzzle already begun stays where it is, even if a world opens meanwhile
  leave(s) { return { held: this.hold(s), dheld: this.dhold(s), p: null, dp: null, w: s.dp ? s.dp.w : s.w, lv: s.dp ? s.dp.lv : s.lv }; } // off the board, and back to where the map was
  save(s) {
    if (!this.real()) return;
    const keep = { v: 1, held: this.hold(s), dheld: this.dhold(s) }; ['w', 'lv', 'prog', 'coins', 'hints', 'checks', 'owned', 'placed', 'day', 'claimed', 'dayOn', 'on', 'seen', 'streak', 'best', 'sday', 'solved'].forEach((k) => { keep[k] = s[k]; }); if (s.dp) { keep.w = s.dp.w; keep.lv = s.dp.lv; } keep.open = this.opened(s);
    try { localStorage.setItem(SAVE, JSON.stringify(keep)); this.kept = true; } catch (e) { this.kept = false; }
  }
  tag(s) { const L = this.model(s).L; return [L.t, ...L.w, L.b].join(' '); } // a saved puzzle only fits the words it was saved with
  opened(s) { return s.open.map((o, i) => o || (!!s.go && i === s.w)); }
  g() { return this.state.g || (this.g0 && this.key === this.props.screen + '|' + this.props.world ? this.g0 : ((this.key = this.props.screen + '|' + this.props.world), (this.g0 = this.init()))); }
  up(x) { this.busy = Date.now() + 2500; if (!this.auto) this.touched = true; const g = { ...this.g(), ...x }; this.setState({ g }); this.save(g); }
  // ---- puzzle
  model(s) {
    const k = W[s.w].k, L = s.dp ? dayPuzzle(s.dp.n, k) : OWN[k][s.lv % 10], n = L.w.length, ws = [...L.w, L.b], id = (w, i) => w * 10 + i, up = {}, links = [], cog = {};
    const find = (a) => { while (up[a] !== a) a = up[a]; return a; };
    ws.forEach((t, w) => [...t].forEach((_, i) => { up[id(w, i)] = id(w, i); }));
    for (let w = 0; w < n - 1; w++) [...ws[w]].forEach((a, i) => [...ws[w + 1]].forEach((b, j) => { if (a === b) { links.push({ w, i, j, a: id(w, i), b: id(w + 1, j) }); up[find(id(w + 1, j))] = find(id(w, i)); } }));
    ws.forEach((t, w) => [...t].forEach((a, i) => { if (i && t[i - 1] === a) { links.push({ w, i: i - 1, j: i, a: id(w, i - 1), b: id(w, i), side: true }); up[find(id(w, i))] = find(id(w, i - 1)); } })); // the same letter twice in a row
    const hue = {}; let c = 0; links.forEach((k) => { const r = find(k.a); if (hue[r] === undefined) hue[r] = c++; });
    (L.c || []).forEach(([w, i, o]) => { cog[find(id(w, i))] = o; });
    const mate = {}, ice = {}; (L.j || []).forEach(([w, i]) => { mate[id(w, i)] = i + 1; mate[id(w, i + 1)] = i; }); (L.z || []).forEach(([w, i]) => { ice[id(w, i)] = true; });
    return { k, L, ws, n, cog, links, hue, mate, ice, root: (w, i) => find(id(w, i)) };
  }
  deal(s, how) {
    const m = this.model(s), p = { val: {}, fixed: {}, hist: [], bad: {}, fx: null, used: 0, msg: '', won: how === 'all', skipped: false, sel: [0, 0], cog: null };
    Object.keys(m.cog).forEach((r) => { p.val[r] = m.cog[r][0]; });
    const fill = (w, skip) => [...m.ws[w]].forEach((c, i) => { if (m.root(w, i) !== skip) p.val[m.root(w, i)] = c; });
    m.L.g.forEach(([w, i]) => { p.val[m.root(w, i)] = m.ws[w][i]; p.fixed[m.root(w, i)] = true; });
    if (how === 'all') m.ws.forEach((_, w) => fill(w));
    if (how === 'mid') {
      const z = m.n - 1, low = new Set([...m.ws[z]].map((_, j) => m.root(z, j))), can = m.links.filter((k) => k.w === 0 && !k.side && !p.fixed[m.root(0, k.i)]), k = can.find((x) => !low.has(m.root(0, x.i))) || can[0], r = k && m.root(0, k.i);
      if (!k) { p.sel = this.free(m, p, 0); this.stars(m, p, []); return p; } // nothing left to join in the first word
      if (!low.has(r)) fill(z, r);
      fill(0, r); p.sel = m.cog[r] ? this.free(m, p, 1) : [0, k.i];
    } else p.sel = this.free(m, p, 0);
    this.melt(m, p); this.stars(m, p, []); return p;
  }
  right(m, p, w) { return [...m.ws[w]].every((c, i) => p.val[m.root(w, i)] === c); }
  grown(m, p) { // Clay Garden: two words are open at first, and each solved word lets one more sprout
    if (m.k !== 'clay') return m.n;
    let g = 2; while (g < m.n && m.L.w.filter((_, w) => w < g && this.right(m, p, w)).length >= g - 1) g++;
    return g;
  }
  ok(m, p, w) { return (w === m.n || w < this.grown(m, p)) && this.right(m, p, w); }
  iced(m, p, w, i) { return !!m.ice[w * 10 + i] && !p.val[m.root(w, i)]; }
  shut(m, p, w, i) { return this.iced(m, p, w, i) || (w < m.n && w >= this.grown(m, p)); } // under ice, or still a seed
  melt(m, p) { // Glimmer Glacier: ice melts once the squares beside it are right
    const out = []; Object.keys(m.ice).forEach((c) => { const w = Math.floor(c / 10), i = c % 10; if (!this.iced(m, p, w, i) || ![i - 1, i + 1].every((j) => j < 0 || j >= m.ws[w].length || p.val[m.root(w, j)] === m.ws[w][j])) return; const r = m.root(w, i); p.val[r] = m.ws[w][i]; p.fixed[r] = true; out.push([w, i]); });
    return out;
  }
  lock(m, p, w, i) { const r = m.root(w, i); return !!p.fixed[r] || m.ws.some((t, v) => this.ok(m, p, v) && [...t].some((_, j) => m.root(v, j) === r)); }
  main(m, p) { return m.L.w.every((_, v) => this.ok(m, p, v)); }
  rows(m, p, w) { // the order to look through the words: this one first, the bonus word last and only when its turn comes
    const v = [...Array(m.n).keys()], o = w >= m.n ? [m.n, ...v] : [...v.slice(w), ...v.slice(0, w)];
    const g = this.grown(m, p), up = o.filter((x) => x === m.n || x < g);
    return w < m.n && this.main(m, p) ? [...up, m.n] : up;
  }
  free(m, p, w) {
    const o = this.rows(m, p, w);
    for (const v of o) for (let i = 0; i < m.ws[v].length; i++) if (!p.val[m.root(v, i)] && !this.shut(m, p, v, i)) return [v, i];
    for (const cog of [false, true]) for (const v of o) for (let i = 0; i < m.ws[v].length; i++) if (!this.lock(m, p, v, i) && !this.shut(m, p, v, i) && !!m.cog[m.root(v, i)] === cog) return [v, i];
    return [w, 0];
  }
  wrong(m, p, w) { for (const v of this.rows(m, p, w)) for (let i = 0; i < m.ws[v].length; i++) if (p.val[m.root(v, i)] !== m.ws[v][i] && !this.shut(m, p, v, i)) return [v, i]; return null; }
  stars(m, p, fresh) { // every letter in a found word counts: if the bonus word still needs it, it drops in
    const out = [], B = m.n, found = m.L.w.map((_, w) => w).filter((w) => this.ok(m, p, w)), slots = [...m.ws[B]].map((c, j) => ({ c, j, r: m.root(B, j) })).filter((x, i, all) => all.findIndex((y) => y.r === x.r) === i);
    for (const { c, j, r } of slots) {
      if (p.fixed[r]) continue;
      const tiles = found.flatMap((w) => [...m.ws[w]].map((x, i) => ({ w, i, x })).filter((k) => k.x === c)), used = slots.filter((x) => x.c === c && p.fixed[x.r]).length;
      if (tiles.length <= used) continue;
      const had = p.val[r] === c; p.val[r] = c; p.fixed[r] = true; if (had) continue; // already typed in
      const from = tiles.filter((k) => fresh.includes(k.w)).slice(-1)[0]; if (from) out.push({ w: from.w, i: from.i, j });
    }
    return out;
  }
  share(m, p) { // the bonus word is solved: all its letters are set on the board too. Returns the squares that changed, grouped by letter thread
    const has = new Set(m.ws[m.n]), out = {}; if (!this.ok(m, p, m.n)) return [];
    m.L.w.forEach((t, w) => [...t].forEach((c, i) => { if (!has.has(c)) return; const r = m.root(w, i); if (p.val[r] !== c) out[r] = []; p.val[r] = c; p.fixed[r] = true; }));
    m.L.w.forEach((t, w) => [...t].forEach((_, i) => { const r = m.root(w, i); if (out[r]) out[r].push([w, i]); }));
    return Object.entries(out).map(([r, cells]) => ({ r: +r, cells })).sort((a, b) => a.cells[0][0] - b.cells[0][0] || a.cells[0][1] - b.cells[0][1]);
  }
  blanks(m, p) { return new Set([...m.ws[m.n]].map((_, j) => m.root(m.n, j)).filter((r) => !p.fixed[r])).size; } // bonus letters still to drop in
  spent(m, p) { // letters with every square solved. Goes by found words and set squares only, so it never tells whether a guess is right
    const open = new Set(), done = new Set(); m.ws.forEach((t, w) => [...t].forEach((c, i) => (this.lock(m, p, w, i) ? done : open).add(c)));
    return new Set([...done].filter((c) => !open.has(c)));
  }
  say(msg) { Sound.play('no'); this.up({ p: { ...this.g().p, msg } }); }
  put(ch) { // typing
    const s = this.g(), m = this.model(s), p = s.p; if (!p || p.won) return;
    const [w, i] = p.sel; if (this.lock(m, p, w, i)) return;
    if (this.spent(m, p).has(ch)) return this.say('No more ' + ch + ' in this puzzle');
    if (m.cog[m.root(w, i)]) return this.say('Only cogs left to turn');
    if (m.mate[w * 10 + i] !== undefined) return this.say('Pick a pair of candies');
    if (m.k === 'moon' && w !== m.n && !this.rocks(m).includes(ch)) return this.say('No ' + ch + ' floating here');
    this.set(w, i, ch);
  }
  rocks(m) { // Moonrock Mile: one rock for every letter that is not on the board from the start
    const out = new Set(m.L.g.map(([w, i]) => m.ws[w][i])), a = [...new Set(m.L.w.join(''))].filter((c) => !out.has(c)).sort();
    return a.map((c, i) => [(i * 7 + m.L.t.length) % 11, i, c]).sort((x, y) => x[0] - y[0] || x[1] - y[1]).map((x) => x[2]);
  }
  sweets(m) { return (m.L.j || []).map(([w, i]) => ({ w, i, t: m.ws[w].slice(i, i + 2) })).sort((a, b) => (a.t < b.t ? -1 : 1)); }
  stick(t) { // Sugar Cliffs: a pair of candies goes into two stuck squares
    const s = this.g(), m = this.model(s), p = s.p, [w, i] = p.sel, j = m.mate[w * 10 + i]; if (p.won || j === undefined) return;
    const a = Math.min(i, j), x = this.sweets(m).find((q) => q.t === t); if (this.lock(m, p, w, a) && this.lock(m, p, w, a + 1)) return;
    if (this.lock(m, p, x.w, x.i) && this.lock(m, p, x.w, x.i + 1)) return this.say('That pair is used up');
    if ([0, 1].some((q) => this.lock(m, p, w, a + q) && p.val[m.root(w, a + q)] !== t[q])) return this.say('That pair doesn’t fit there');
    this.set(w, i, t[i - a], false, [[w, j, t[j - a]]]);
  }
  turn(w, i) { // a cog steps on to its next letter, and every cog joined to it turns too
    const s = this.g(), m = this.model(s), o = m.cog[m.root(w, i)]; if (!o || s.p.won || this.lock(m, s.p, w, i)) return;
    this.set(w, i, o[(o.indexOf(s.p.val[m.root(w, i)]) + 1) % o.length]);
  }
  set(w, i, ch, free, more = []) { // more: other squares filled in the same move
    const s = this.g(), m = this.model(s), o = s.p, r = m.root(w, i), cog = m.cog[r], p = { ...o, val: { ...o.val, [r]: ch }, fixed: { ...o.fixed }, bad: {}, msg: '', cog: cog && !free ? [w, i] : null, hist: [...o.hist.slice(-40), { val: o.val, fixed: o.fixed, sel: o.sel, early: o.early }] };
    more.forEach(([v, j, c]) => { p.val[m.root(v, j)] = c; if (free) p.fixed[m.root(v, j)] = true; });
    if (free) { p.fixed[r] = true; p.used++; }
    if (m.k === 'moon' && w !== m.n) m.L.w.forEach((t, v) => [...t].forEach((_, j) => { const z = m.root(v, j); if (z !== r && !p.fixed[z] && p.val[z] === ch) delete p.val[z]; })); // its rock leaves the square it was in
    const n = (o.fx ? o.fx.n : 0) + 1, cells = { [w * 10 + i]: 0 }, links = {}, q = [w * 10 + i], open = {};
    more.forEach(([v, j]) => { cells[v * 10 + j] = 0; q.push(v * 10 + j); });
    if (cog) { m.ws.forEach((t, v) => [...t].forEach((_, j) => { if (m.root(v, j) === r) cells[v * 10 + j] = 0; })); m.links.forEach((k, x) => { if (m.root(k.w, k.i) === r) links[x] = { d: 0, belt: true }; }); }
    else while (q.length) { const c = q.shift(); m.links.forEach((k, x) => { const d = k.a === c ? k.b : k.b === c ? k.a : null; if (d === null || links[x]) return; links[x] = { d: cells[c] * HOP, back: k.b === c }; if (cells[d] === undefined) { cells[d] = cells[c] + 1; q.push(d); } }); }
    const thaw = () => this.melt(m, p).forEach(([v, j]) => { const c = v * 10 + j; open[c] = 0.4 + HOP * Math.max(cells[c - 1] || 0, cells[c + 1] || 0); cells[c] = (open[c] + 0.12) / HOP; Sound.play('good', 0, open[c]); });
    thaw();
    const at = {}, fresh = m.ws.map((_, v) => v).filter((v) => !this.ok(m, o, v) && this.ok(m, p, v));
    let up = this.grown(m, o); // words above this one have sprouted
    const land = (list, from, gap) => { // when each solved word lights up, and when the seeds below it open
      const go = (v) => { at[v] = gap + Math.max(from, ...[...m.ws[v]].map((_, j) => (cells[v * 10 + j] || 0) * HOP)); }, g = this.grown(m, p); list.filter((v) => v === m.n || v < up).forEach(go);
      for (; up < g; up++) { const t0 = 0.6 + Math.max(from, ...Object.entries(at).filter(([v]) => +v !== m.n).map(([, t]) => t)); [...m.ws[up]].forEach((_, j) => { const c = up * 10 + j; open[c] = t0 + j * 0.08; if (p.val[m.root(up, j)]) cells[c] = (open[c] + 0.22) / HOP; }); Sound.play('hop', 0, t0); if (list.includes(up)) go(up); }
    };
    land(fresh, 0, 0.35);
    Sound.play(cog ? 'cog' : free ? 'hint' : 'put', i); if (!cog) Object.values(cells).forEach((d, x) => { if (d && Number.isInteger(d)) Sound.play('put', i + d, d * HOP); });
    const early = w === m.n && !free && at[m.n] !== undefined; if (early) p.early = this.blanks(m, o);
    const fly = this.stars(m, p, fresh).map((f, i) => ({ ...f, at: at[f.w] + 0.7 + i * 0.22 }));
    if (at[m.n] === undefined && fly.length && this.ok(m, p, m.n)) at[m.n] = 0.9 + Math.max(...fly.map((f) => f.at));
    if (at[m.n] !== undefined) { // the solved bonus word fills in the squares with a star, one thread after another
      const before = m.L.w.map((_, v) => this.ok(m, p, v));
      this.share(m, p).forEach(({ r: z, cells: cs }, k) => {
        const t0 = at[m.n] + 0.75 + k * 0.32, top = cs[0][0];
        cs.forEach(([v, j]) => { cells[v * 10 + j] = (t0 + (v - top) * HOP) / HOP; Sound.play('drop', k + v - top, t0 + (v - top) * HOP); });
        m.links.forEach((l, x) => { if (m.root(l.w, l.i) === z) links[x] = { d: t0 + (l.w - top) * HOP }; });
      });
      thaw(); land(m.L.w.map((_, v) => v).filter((v) => !before[v] && this.ok(m, p, v)), at[m.n], 0.4);
    }
    if (m.k === 'moon') { // a letter that has just been set for good leaves any square it was wrongly in
      const at0 = {}; m.L.w.forEach((c, v) => [...c].forEach((x, j) => { const z = m.root(v, j); if (p.fixed[z]) at0[x] = z; }));
      m.L.w.forEach((c, v) => [...c].forEach((_, j) => { const z = m.root(v, j), x = p.val[z]; if (x && !p.fixed[z] && at0[x] !== undefined) delete p.val[z]; }));
    }
    p.fx = { n, cells, links, at, fly, open, cog: !!cog }; Object.entries(at).forEach(([v, d]) => Sound.play(+v === m.n ? 'bonus' : 'word', 0, d)); fly.forEach((f, x) => Sound.play('drop', x, f.at + 0.75));
    const t = m.ws[w], done = this.ok(m, p, w);
    if (cog) { if (this.lock(m, p, ...p.sel)) p.sel = this.free(m, p, p.sel[0]); if (!done && !free) p.msg = 'Cog letters: ' + [...cog].join(' '); }
    else {
      let nx = null; for (let k = 1; k < t.length && !nx; k++) { const j = (i + k) % t.length; if (!p.val[m.root(w, j)] && !this.shut(m, p, w, j)) nx = [w, j]; }
      p.sel = nx || (done ? this.free(m, p, w) : [w, i]);
      if (!nx && !done) Sound.play('no', 0, 0.18);
      if (!nx && !done) p.msg = [...t].some((_, j) => m.cog[m.root(w, j)] && !this.lock(m, p, w, j)) ? 'Not yet. Try a cog?' : 'Not quite that word';
    }
    if (early) p.msg = this.first(s) ? 'Early guess! +' + p.early * EARLY_PAY + ' buttons' : 'Early guess!';
    if (this.main(m, p) && this.ok(m, p, m.n)) this.later(() => this.finish(false, m.L.t), 1000 * (1.4 + Math.max(0, ...Object.values(at))));
    this.up({ p, hints: s.hints - (free ? 1 : 0) });
  }
  first(s) { return !!s.dp || s.lv >= s.prog[s.w]; } // full pay the first time only
  finish(skipped, title) {
    const s = this.g(); if (!s.p || s.p.won || s.screen !== 'play' || (title && this.model(s).L.t !== title)) return;
    Sound.play('win'); this.up(this.award(s, { ...s.p, won: true, skipped: !!skipped, fx: null }));
  }
  award(s, p) { // progress and prizes count the moment a level is finished
    if (s.dp) { // the daily puzzle: one more day in a row, and a gift on some of them
      const n = s.dp.n, streak = s.sday === n - 1 ? s.streak + 1 : 1, gifts = GIFTS.filter(([d, c]) => streak >= d && !s.owned.includes(c)).map(([, c]) => c), earn = DAILY_PAY + (p.early || 0) * EARLY_PAY;
      return { streak, best: Math.max(s.best, streak), sday: n, solved: [...s.solved.slice(-20), n], owned: [...s.owned, ...gifts], coins: s.coins + earn, dheld: null, p: { ...p, earn, got: gifts.length ? gifts[gifts.length - 1] : false } };
    }
    const first = s.lv >= s.prog[s.w], c = s.w * 2 + (s.lv < 5 ? 0 : 1), got = first && (s.lv + 1) % 5 === 0 && !s.owned.includes(c), earn = !first ? 5 : 35 + (p.early || 0) * EARLY_PAY;
    return { prog: s.prog.map((x, i) => (i === s.w ? Math.max(x, s.lv + 1) : x)), owned: got ? [...s.owned, c] : s.owned, coins: s.coins + earn, held: null, p: { ...p, earn, got } };
  }
  hint() {
    const s = this.g(), m = this.model(s), p = s.p; if (!s.hints) return this.setState({ shop: 'hint' });
    const good = ([w, i]) => p.val[m.root(w, i)] === m.ws[w][i], c = p.cog && !good(p.cog) ? p.cog : !good(p.sel) ? p.sel : this.wrong(m, p, p.sel[0]);
    if (c) this.fill(m, c, true);
  }
  fill(m, [w, i], free) { const j = m.mate[w * 10 + i]; this.set(w, i, m.ws[w][i], free, j === undefined ? [] : [[w, j, m.ws[w][j]]]); } // the right letter, and its stuck twin's
  buy(kind, n, cost) {
    const s = this.g(), k = kind + 's'; if (s.coins < cost || s.screen !== 'play' || !s.p) return;
    Sound.play('coin'); this.setState({ shop: null }); this.up({ coins: s.coins - cost, [k]: s[k] + n, p: { ...s.p, msg: n > 1 ? n + ' ' + k + ' added' : (kind === 'hint' ? 'Hint' : 'Check') + ' added, tap to use it' } });
  }
  undo() {
    const s = this.g(), h = s.p.hist; if (!h.length) return this.say('Nothing to undo');
    Sound.play('undo');
    this.up({ p: { ...s.p, ...h[h.length - 1], hist: h.slice(0, -1), bad: {}, msg: '', cog: null, fx: { n: (s.p.fx ? s.p.fx.n : 0) + 1, cells: {}, links: {}, at: {}, fly: [], open: {} } } });
  }
  check() {
    const s = this.g(), m = this.model(s); if (!s.checks) return this.setState({ shop: 'check' });
    const bad = {}; m.ws.forEach((t, w) => [...t].forEach((c, i) => { const r = m.root(w, i); if (s.p.val[r] && s.p.val[r] !== c) bad[r] = true; }));
    const k = Object.keys(bad).length; Sound.play(k ? 'no' : 'good');
    this.up({ checks: s.checks - 1, p: { ...s.p, bad, msg: k ? (k > 1 ? k + ' letters are wrong' : '1 letter is wrong') : 'All good so far', fx: { n: (s.p.fx ? s.p.fx.n : 0) + 1, cells: {}, links: {}, at: {}, fly: [], open: {} } } });
  }
  back() {
    const s = this.g(), m = this.model(s); let [w, i] = s.p.sel;
    const stuck = (j) => this.lock(m, s.p, w, j) || this.shut(m, s.p, w, j) || !!m.cog[m.root(w, j)];
    if (!s.p.val[m.root(w, i)] || stuck(i)) { let j = i - 1; while (j >= 0 && stuck(j)) j--; if (j < 0) return; i = j; }
    Sound.play('undo'); const val = { ...s.p.val }; delete val[m.root(w, i)]; const twin = m.mate[w * 10 + i]; if (twin !== undefined && !stuck(twin)) delete val[m.root(w, twin)];
    this.up({ p: { ...s.p, val, bad: {}, msg: '', sel: [w, i], fx: null, hist: [...s.p.hist, { val: s.p.val, fixed: s.p.fixed, sel: s.p.sel, early: s.p.early }] } });
  }
  // ---- moving on
  play() {
    const s = this.g(), m = this.model(s), h = s.held, on = h && h.w === s.w && h.lv === s.lv && h.t === this.tag(s) && s.lv <= s.prog[s.w];
    const p = this.begin(s, m, on ? h.p : null);
    this.up({ screen: 'play', p, held: null });
    if (this.main(m, p) && this.ok(m, p, m.n)) this.later(() => this.finish(false, m.L.t), 700);
  }
  begin(s, m, h) { // a new board, or the one that was left half finished
    if (!h) return this.deal(s, 'fresh');
    const p = { ...this.deal(s, 'fresh'), val: h.val, fixed: h.fixed, used: h.used || 0, early: Number.isInteger(h.early) ? Math.max(0, Math.min(5, h.early)) : 0, hist: [] };
    this.melt(m, p); this.stars(m, p, []); this.share(m, p); this.melt(m, p);
    p.sel = this.free(m, p, this.main(m, p) ? m.n : 0); return p;
  }
  startDaily() {
    const s = this.g(), n = dayNo(); if (s.sday >= n || s.dp) return;
    const x = { dp: { n, w: s.w, lv: s.lv }, w: this.dayW(n, s), lv: 0, go: null }, s2 = { ...s, ...x }, m = this.model(s2), h = s.dheld, p = this.begin(s2, m, h && h.n === n && h.t === this.tag(s2) ? h.p : null);
    this.up({ ...x, open: this.opened(s), screen: 'play', p });
    if (this.main(m, p) && this.ok(m, p, m.n)) this.later(() => this.finish(false, m.L.t), 700);
  }
  purchase(c, cost) {
    const s = this.g(); if (s.owned.includes(c)) return;
    if (s.coins < cost) { Sound.play('no'); return this.setState({ store: 'You need ' + (cost - s.coins) + ' more buttons' }); }
    Sound.play('coin'); this.setState({ store: COL[c][1] + ' is waiting on the floor' }); this.up({ coins: s.coins - cost, owned: [...s.owned, c] });
  }
  arrive() { const g = this.g(); if (!g.go) return; const n = { ...g, open: this.opened(g), go: null }; this.setState({ g: n }); this.save(n); }
  next() {
    const s = this.g(), quick = still(); if (s.dp) return this.up({ ...this.leave(s), screen: 'daily' });
    this.trip = (this.trip || 0) + 1; const x = { p: null, held: null }, go = (from, to) => (quick ? null : { from, to, n: this.trip });
    if (s.lv < 9) { this.up({ ...x, screen: 'path', lv: s.lv + 1, go: go(s.lv, s.lv + 1) }); if (!quick) [0.3, 1.12].forEach((d, i) => Sound.play('hop', i, d)); this.later(() => this.arrive(), 2300); }
    else if (s.w < 6) { this.up({ ...x, screen: 'map', w: s.w + 1, lv: Math.min(s.prog[s.w + 1], 9), open: s.open.map((o, i) => o || (quick && i === s.w + 1)), go: go(s.w, s.w + 1) }); this.later(() => this.arrive(), 3500); }
    else this.up({ ...x, screen: 'map' });
  }
  claim() {
    const s = this.g(), x = DAYS[s.day - 1][2], o = { claimed: true, dayOn: today() }; ['coins', 'hints', 'checks'].forEach((k) => { if (x[k]) o[k] = s[k] + x[k]; });
    if (s.day === 7) { const c = [...STORE.map((x) => x[0]), ...Array(14).keys()].find((i) => !s.owned.includes(i)); if (c === undefined) o.coins = s.coins + 100; else o.owned = [...s.owned, c]; this.gift = c === undefined ? '100 buttons, as your home is full' : COL[c][1] + '. Give it a place at home'; }
    Sound.play('coin'); this.up(o);
  }
  renderVals() {
    const s = this.g(), w = W[s.w], k = w.k, img = (n) => A[n], nav = (screen) => () => { this.setState({ menu: null, shop: null, store: null }); this.up({ ...this.newDay(s), screen, go: null, pick: null, open: this.opened(s), ...this.leave(s) }); };
    const room = this.state.room ? 1 : 0, dn = dayNo(), dw = this.dayW(dn, s), dk = W[dw].k, solved = s.sday >= dn, a = { world: img('map'), room: img(room ? 'attic' : 'home') }; ['hint', 'undo', 'check', 'button', 'gift', 'star', 'lock', 'cloud', 'map', 'home', 'balloon'].forEach((n) => { a[n] = img('i-' + n); });
    const who = s.screen === 'home' ? 'wool' : s.screen === 'daily' ? dk : k, idle = { brass: 'tick 2.8s ease-in-out infinite', candy: 'wobble 2.4s ease-in-out infinite', moon: 'hover 3.4s ease-in-out infinite', ice: 'breathe 3.4s ease-in-out infinite' }[who] || 'breathe 2.6s ease-in-out infinite'; a.mascot = img('m-' + who);
    const v = { a, idle, mate: MATES[who], base: s.screen === 'map' ? '#3E97D0' : s.screen === 'home' ? (room ? '#7C64AE' : '#4A857C') : s.screen === 'play' ? `linear-gradient(${w.ec} 126px, ${w.pc} 126px 578px, ${w.ec} 578px)` : s.screen === 'daily' ? W[dw].ec : w.ec, coins: s.coins, world: w.n, isMap: s.screen === 'map', isPath: s.screen === 'path', isPlay: s.screen === 'play', isHome: s.screen === 'home', isDaily: s.screen === 'daily',
      goMap: nav('map'), goHome: nav('home'), goDaily: nav('daily'), goPath: nav(s.dp ? 'daily' : 'path'), dot: !solved || !s.claimed, trail: img('w-' + (s.screen === 'daily' ? dk : k)), empty: img('t-' + k + '-empty'), full: img('t-' + k + '-full'), done: img('t-' + k + '-done'), type: () => {}, poke: () => { this.touched = true; this.auto = false; } };
    const ab = (n) => (n % 2 ? 'a' : 'b'), sec = (x) => x.toFixed(2) + 's';
    if (v.isMap) this.lines = IP.map((d, x) => { const n = d.match(/-?[\d.]+/g).map(Number), f = W[x].f[0]; return { x, on: s.open[x + 1], c: f, pts: [...Array(25)].map((_, q) => curve(n.slice(0, 2), n.slice(2, 4), n.slice(4, 6), n.slice(6, 8), 0.08 + (0.84 * q) / 24)) }; }); // from island to island
    if (v.isMap || v.isPath) {
      const go = s.go, map = v.isMap, at = map ? ISLES[s.w] : NODES[s.lv], T = map ? '3.3s' : '2.2s', n = go ? ab(go.n) : 'a';
      Object.assign(v, { px: go ? 0 : at[0] - (map ? 55 : 37), py: go ? 0 : at[1] - (map ? 101 : 69), rideAn: go ? `${map ? 'ride' : 'walk'}${go.from}${n} ${T} linear both` : 'none', shadeAn: go ? `shade${n} ${T} linear both` : 'none', hopAn: go ? `leap${n} ${T} linear both` : idle, fly: !!go, walk: !go });
      if (map && go) Object.assign(v, { old: img('m-' + W[go.from].k), ox: ISLES[go.from][0] - 32, oy: ISLES[go.from][1] - 61, byeAn: `bye${n} ${T} linear both` }); // the last mascot waves goodbye, the next one flies you to its own world
      if (map) Object.assign(v, { routes: IP.flatMap((d, i) => (this.opened(s)[i + 1] ? strand(cut(d, ...GAP[i]), road(W[i].k), true, W[i].f[0]) : [])), mapNote: 'World ' + (s.w + 1) + ' of 7',
        isles: ISLES.map(([x, y], i) => { const fog = !s.open[i]; return { x: x - 75, y: y - 62, fog, fogO: 1, lift: go && go.to === i ? `lift${n} 1.1s 2s ease-in both` : 'none', name: fog ? 'World ' + (i + 1) : W[i].n + (s.prog[i] < 10 ? '  ' + s.prog[i] + '/10' : ''), label: fog ? 'World ' + (i + 1) + ', locked' : 'Open ' + W[i].n, go: () => { if (fog) Sound.play('no'); else this.up({ w: i, lv: s.held && s.held.w === i ? s.held.lv : Math.min(s.prog[i], 9), screen: 'path', open: this.opened(s), go: null }); } }; }) });
      else {
        const till = go ? go.from : s.lv, reach = s.prog[s.w];
        Object.assign(v, { road: NP.flatMap((d, i) => strand(d, road(k), i < till, i < till ? w.f[0] : w.e)), step: go ? strand(NP[go.from], road(k), true, w.f[0]) : [], seg: go ? NP[go.from] : 'M108 676', s0: w.f[0][0], s1: w.f[0][1],
          trailFlow: go ? `spool${n} ${T} linear both` : 'none', trailFade: go ? `show${n} .25s ${sec(parseFloat(T) - 0.25)} linear both` : 'none', ready: !go, playText: s.held && s.held.w === s.w && s.held.lv === s.lv && s.held.t === this.tag(s) ? 'Carry on' : 'Play level ' + (s.lv + 1), bx: spot(at)[0], by: spot(at)[1], pathNote: reach + ' of 10 levels',
          play: () => this.play(),
          nodes: NODES.map(([x, y], i) => { const st = i < reach ? 'done' : i === reach ? 'full' : 'empty', c = s.w * 2 + (i === 4 ? 0 : 1), prize = i === 4 || i === 9;
            return { x: x - 24, y: y - 24, t: i + 1, img: v[st], ink: st === 'done' ? w.on : st === 'full' ? w.ink : '#FFFFFF', sh: st === 'full' || w.on !== '#FFFFFF' ? 'rgba(255,255,255,.7)' : 'rgba(0,0,0,.65)', an: go && go.to === i ? `land${n} ${T} linear both` : st === 'full' && i !== s.lv ? 'bob 1.8s ease-in-out infinite' : 'none', label: 'Level ' + (i + 1) + (st === 'empty' ? ', locked' : ''), prize: prize ? img('c-' + COL[c][0]) : '', look: s.owned.includes(c) ? SKY : DARK, px: i === 4 ? -7 : 46, py: i === 4 ? 46 : -48,
              go: () => { if (i > reach) return; if (i === s.lv) return v.play(); this.up({ lv: i, open: this.opened(s), go: null }); } }; }) });
      }
    }
    if (v.isPlay && s.p) this.playVals(v, s, w, ab, sec);
    if (v.isHome) {
      const sale = this.state.store, base = room * 14;
      Object.assign(v, { store: !!sale, openStore: () => this.setState({ store: 'open' }), shutStore: () => this.setState({ store: null }), storeNote: sale && sale !== 'open' ? sale : 'You have ' + s.coins + ' buttons', next2: !room, back2: !!room, swap: () => { if (!this.justDragged()) { Sound.play('tap'); this.setState({ room: room ? 0 : 1 }); } },
        goods: STORE.map(([c, cost]) => { const has = s.owned.includes(c); return { img: img('c-' + COL[c][0]), cost: has ? '' : cost, sale: !has, has, dim: has ? 0.35 : s.coins < cost ? 0.6 : 1, label: COL[c][1] + (has ? ', already yours' : ', ' + cost + ' buttons'), buy: () => this.purchase(c, cost) }; }) });
      const put = Object.values(s.placed), tray = s.owned.filter((c) => !put.includes(c)), lit = (c) => (s.pick === c ? 'drop-shadow(0 0 7px #FFE27A) drop-shadow(0 0 3px #FFFFFF)' : '');
      const rows = tray.length > 5 ? 2 : 1, per = Math.ceil(tray.length / rows), z = Math.min(88, Math.floor(350 / Math.max(1, per)) + 6), gap = Math.min(96, 356 / Math.max(1, per));
      Object.assign(v, { homeCount: s.owned.length + ' of ' + COL.length + ' found', homeNote: s.owned.length ? '' : 'Find collectibles at levels 5 and 10',
        // what has no place yet waits on the floor; anything can be dragged, and a tap then a tap on a cubby does the same without dragging
        tray: tray.map((c, n) => { const r = Math.floor(n / per), k = r ? tray.length - per : per, q = n - r * per; return { c, z, x: 195 + (q - (k - 1) / 2) * gap - z / 2, y: rows === 1 ? 648 : 618 + r * 64, img: img('c-' + COL[c][0]), glow: lit(c), label: COL[c][1] + ', not placed yet', grab: (e) => this.grab(e, c), tap: () => { if (!this.justDragged()) this.touch(c); } }; }),
        slots: SLOTS.map(([x, y], j) => { const i = j + base, c = s.placed[i], has = c !== undefined; return { i, x: x - 40, y: y - 86, img: has ? img('c-' + COL[c][0]) : '', glow: has ? lit(c) : '', cur: has ? 'grab' : 'default', touch: has ? 'none' : 'auto', label: 'Space ' + (i + 1) + ': ' + (has ? COL[c][1] : 'empty'),
          grab: (e) => { if (has) this.grab(e, c); }, tap: () => { if (!this.justDragged()) this.touch(c, i); } }; }) });
    }
    const menu = v.isMap && this.state.menu, ask = menu === 'sure';
    Object.assign(v, { sets: !!menu && !ask, music: Sound.on.music ? 'On' : 'Off', effects: Sound.on.fx ? 'On' : 'Off', musicBg: Sound.on.music ? '#FFD56B' : '#EADBC2', fxBg: Sound.on.fx ? '#FFD56B' : '#EADBC2', musicOn: String(Sound.on.music), fxOn: String(Sound.on.fx), flipMusic: () => { Sound.flip('music'); this.setState({}); }, flipFx: () => { Sound.flip('fx'); this.setState({}); } });
    Object.assign(v, { menu: !!menu, openMenu: () => this.setState({ menu: 'open' }), closeMenu: () => this.setState({ menu: null }), menuTitle: ask ? 'Start over?' : 'Settings', againText: ask ? 'Yes, erase everything' : 'Start over', closeText: ask ? 'No, keep playing' : 'Done',
      menuNote: ask ? 'This erases every level, button and collectible in this browser. It can’t be undone.' : !this.real() ? 'This board only shows one moment of the game, so it doesn’t save.' : this.kept === false ? 'This browser isn’t letting the game save. Your progress lasts until you close it.' : 'Saved in this browser, on this device. The puzzle you’re in the middle of is saved too.',
      again: () => { if (!ask) return this.setState({ menu: 'sure' }); this.jobs.forEach(clearTimeout); this.gift = null; const g = this.real() ? this.blank() : this.init(); this.setState({ menu: null, g }); this.save(g); } });
    if (v.isDaily) {
      const run = s.sday >= dn - 1 ? s.streak : 0, g = GIFTS.find(([d, c]) => d > run && !s.owned.includes(c)), mon = dn - dayWorld(dn), part = s.dheld && s.dheld.n === dn;
      Object.assign(v, { run, runText: run === 1 ? 'day in a row' : 'days in a row', dq: solved ? 'Solved! See you tomorrow' : part ? 'Carry on' : 'Play today’s puzzle', dqGo: !solved, dqDone: solved, dqPlay: () => this.startDaily(), dqWorld: W[this.dayW(dn, s)].n, aim: !!g, aimPic: g ? img('c-' + COL[g[1]][0]) : '', aimLook: DARK, aimText: g ? 'Day ' + g[0] : '',
        week: [...'MTWTFSS'].map((l, i) => { const d = mon + i, ok = s.solved.includes(d), at = W[this.dayW(d, s)].k; return { l, ok, img: ok ? img('t-' + at + '-done') : img('t-' + at + '-empty'), dim: d > dn || (!ok && d < dn) ? 0.45 : 1, ring: d === dn ? '0 0 0 3px #FFF6E4, 0 0 0 6px #F2901E' : 'none', label: ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'][i] + (ok ? ', solved' : d === dn ? ', today' : '') }; }) });
    }
    if (v.isDaily) Object.assign(v, { day: s.day, dayTop: s.claimed ? 'Claimed' : 'Bonus ready', dayNote: s.claimed && this.gift ? this.gift : 'Day ' + s.day + ' of 7', claimText: s.claimed ? 'Back to the map' : 'Claim', claimBg: s.claimed ? '#EADBC2' : '#FFD56B', claim: s.claimed ? v.goMap : () => this.claim(),
      days: DAYS.map(([ic, t], i) => { const got = i + 1 < s.day || (i + 1 === s.day && s.claimed), now = i + 1 === s.day && !s.claimed; return { day: 'Day ' + (i + 1), t, img: a[ic], got, span: i === 6 ? 2 : 1, dim: got ? 0.45 : 1, bg: now ? '#FFD56B' : i === 6 ? '#D9CCFF' : '#F6E2C0', ring: now ? 'inset 0 2px 0 #FFF1C4, 0 4px 0 #C98A1E, 0 0 0 4px #FFFFFF, 0 0 20px 6px rgba(255,200,80,.8)' : 'inset 0 -3px 0 rgba(120,70,20,.18)', an: now ? 'bob 1.8s ease-in-out infinite' : 'none', tick: i + 1 === s.day ? 'popa .5s both' : 'none' }; }) });
    return v;
  }
  playVals(v, s, w, ab, sec) {
    const m = this.model(s), p = s.p, fx = p.fx || { n: 0, cells: {}, links: {}, at: {}, fly: [], open: {} }, z = ab(fx.n), hey = this.state.nudge;
    const B = m.n, [y0, dy, T, dx] = GEO[B], size = (r) => (r === B ? 40 : T), X = (r, i) => (r === B ? 197 - m.ws[B].length * 22 + i * 44 : 195 - (m.ws[r].length * dx - (dx - T)) / 2 + i * dx), Y = (r) => (r === B ? 523 : y0 + r * dy), good = m.ws.map((_, r) => this.ok(m, p, r));
    const cells = [], beads = [], hueOf = (r) => w.f[(m.hue[r] || 0) % w.f.length], main = good.slice(0, B).every(Boolean), landed = {};
    fx.fly.forEach((f) => { landed[B * 10 + f.j] = f.at + 0.75; });
    m.ws.forEach((t, r) => [...t].forEach((_, i) => {
      const id = r * 10 + i, root = m.root(r, i), lid = this.shut(m, p, r, i) && !p.won, val = lid ? '' : p.val[root] || '', cog = m.cog[root], shut = !!cog && this.lock(m, p, r, i), on = !p.won && !cog && p.sel[0] === r && (p.sel[1] === i || (m.mate[r * 10 + p.sel[1]] === i && !this.lock(m, p, r, i))), last = cog && p.cog && p.cog[0] === r && p.cog[1] === i;
      const idle = hey && hey.id === id && !on ? `rock${hey.n % 2 ? 'a' : 'b'} 1s ease-in-out both` : 'none', pop = fx.cells[id] !== undefined ? fx.cells[id] * HOP : landed[id], at = fx.at[r];
      const win = at !== undefined ? `win-${w.k}${z} .85s ${sec(at + i * 0.07)} ease-in-out both` : p.bad[root] && !lid ? `shake${z} .5s both` : 'none';
      cells.push({ z: hey && hey.id === id ? 3 : 1, x: X(r, i), y: Y(r), s: size(r), br: cog ? '50%' : '13px', star: r !== B && m.ws[B].includes(m.ws[r][i]), ly: cog ? -1 : -3, fs: cog ? (r === B ? 21 : 24) : r === B ? 24 : T < 46 ? 27 : 28, base: cog ? A['cog-ring'] : v.empty, face: cog ? A['cog-face'] : v.full, gold: cog ? A['cog-done'] : v.done, tw: cog && i % 2 ? 'rotate(15deg)' : 'none', cover: lid || fx.open[id] !== undefined ? 'img/' + (w.k === 'ice' ? 'frost' : 'seed') + '.webp' : '', lift: !lid && fx.open[id] !== undefined ? `${w.k === 'ice' ? 'melt' : 'sprout'}${z} .5s ${sec(fx.open[id])} ease-in both` : 'none', v: val, ink: p.bad[root] ? '#B3140A' : w.ink, ok: good[r], ring: on ? '0 0 0 3px #FFFFFF, 0 0 0 6px #F2901E, 0 0 16px 5px rgba(255,190,70,.85)' : p.bad[root] && !lid ? '0 0 0 3px #FFFFFF, 0 0 0 6px #C4261A' : last && !shut ? '0 0 0 2.5px #FFFFFF, 0 0 14px 5px rgba(255,235,180,.7)' : 'none',
        idle0: cog ? (at !== undefined ? win : pop !== undefined ? `${r % 2 ? 'cogl' : 'cogr'}${z} .45s cubic-bezier(.3,1.5,.5,1) both` : 'none') : 'none', spin: idle, pop: pop !== undefined ? `${w.k === 'moon' && r !== B ? 'rise' : 'pop'}${z} ${w.k === 'moon' && r !== B ? 0.55 : 0.42}s ${sec(pop)} both` : 'none', done: at !== undefined ? `show${z} .16s ${sec(at + i * 0.07 + 0.12)} both` : 'none',
        win,
        label: (r === B ? 'Bonus word' : 'Word ' + (r + 1)) + ', letter ' + (i + 1) + ', ' + (lid ? (w.k === 'ice' ? 'frozen' : 'still a seed') : val || 'empty') + (m.mate[id] === undefined || r === B ? '' : ', stuck to letter ' + (m.mate[id] + 1)) + (m.hue[root] === undefined ? '' : ', joined to a matching square') + (cog && !shut ? ', a cog, tap to turn it' : '') + (r !== B && m.ws[B].includes(m.ws[r][i]) ? ', also in the bonus word' : ''), pick: () => (lid ? this.say(w.k === 'ice' ? 'Still frozen' : 'Still a seed') : cog && !shut && !p.won ? this.turn(r, i) : this.up({ p: { ...p, msg: '', sel: this.lock(m, p, r, i) ? (good[r] ? p.sel : this.free(m, p, r)) : [r, i], cog: null } })) });
    }));
    const threads = m.links.map((k, x) => {
      const r = m.root(k.w, k.i); let d, pts = [];
      if (k.side) { // a short loop between two neighbours, on whichever side has fewer threads
        const z = size(k.w), up = k.w !== B && ((B > 4 && k.w === B - 1) || m.links.filter((l) => !l.side && (l.b === k.a || l.b === k.b)).length <= m.links.filter((l) => !l.side && (l.a === k.a || l.a === k.b)).length), x1 = X(k.w, k.i) + z - 11, x2 = X(k.w, k.j) + 11, y = up ? Y(k.w) + 5 : Y(k.w) + z - 6, y2 = y + (up ? -1 : 1) * (B > 4 ? 17 : 23);
        d = `M${x1} ${y}C${x1 - 3} ${y2} ${x2 + 3} ${y2} ${x2} ${y}`;
      } else { const x1 = X(k.w, k.i) + T / 2, x2 = X(k.w + 1, k.j) + T / 2, y1 = Y(k.w) + T - 5, y2 = Y(k.w + 1) + 3, h = (y2 - y1) * 0.62; d = `M${x1} ${y1}C${x1} ${y1 + h} ${x2} ${y2 - h} ${x2} ${y2}`; pts = [...Array(25)].map((_, q) => curve([x1, y1], [x1, y1 + h], [x2, y2 - h], [x2, y2], q / 24)); }
      const f = fx.links[x], c = hueOf(r), solid = w.dash === '1 0', knot = !k.side && (m.L.k || []).includes(k.w);
      return { d, pts, knot, plain: knot ? [] : strand(d, w.k, false, w.e), art: p.val[r] ? strand(d, w.k, true, c) : [], fw: { brass: 9, moon: 8 }[w.k] || 12.5, fi: { brass: 6, moon: 5 }[w.k] || 9.5, side: !!k.side, on: p.val[r] ? 1 : 0, c0: c[0], c1: c[1], c2: c[2], sw: solid ? 2.6 : w.k === 'clay' ? 3.4 : 8.6, sx: solid || w.k === 'clay' ? -1.6 : 0, flow: f ? `${f.back ? 'wolf' : 'flow'}${z} ${f.belt ? 0.35 : HOP}s ${sec(f.d)} ease-in-out both` : 'none', fade: f ? `show${z} .3s ${sec(f.d + (f.belt ? 0.3 : HOP))} both` : 'none' };
    });
    (m.L.k || []).forEach((g) => { // a knothole: every branch here that has no letter yet goes in at the top and comes out at the bottom
      const ls = m.links.filter((k) => k.w === g && !k.side && !p.val[m.root(k.w, k.i)]); if (!ls.length) return;
      const all = m.links.filter((k) => k.w === g && !k.side && !m.L.g.some(([a, b]) => m.root(a, b) === m.root(k.w, k.i))), mid = (r, i) => X(r, i) + T / 2, xs = all.flatMap((k) => [mid(g, k.i), mid(g + 1, k.j)]), avg = xs.reduce((a, b) => a + b, 0) / xs.length;
      const y1 = Y(g) + T - 5, y2 = Y(g + 1) + 3, ky = (y1 + y2) / 2, ry = Math.min(15, (y2 - y1) * 0.29), rx = ry * 1.45;
      const past = m.links.filter((k) => k.w === g && !k.side && !all.includes(k)).map((k) => (mid(g, k.i) + mid(g + 1, k.j)) / 2), room = (x) => Math.min(rx + 9, ...past.map((q) => Math.abs(q - x)));
      const kx = [...Array(41)].map((_, q) => avg + (q % 2 ? 1 : -1) * Math.ceil(q / 2) * 6).filter((x) => x > 45 && x < 345).reduce((a, x) => (room(x) > room(a) + 0.5 ? x : a), avg), // beside the branches that are already out, not on top of them
         n = (x) => x.toFixed(1);
      const stub = (x, y, s) => { const e = kx + Math.max(-rx * 0.62, Math.min(rx * 0.62, (x - kx) * 0.22)), h = (ky - y) * 0.75; return strand(`M${n(x)} ${n(y)}C${n(x)} ${n(y + h)} ${n(e + (x - e) * 0.55)} ${n(ky - s * ry * 0.5)} ${n(e)} ${n(ky - s * ry * 0.3)}`, 'wood', false, w.e); };
      const ring = (a, b, fill, stroke, sw, o = 1, dx = 0, dy = 0) => ({ d: `M${n(kx - a + dx)} ${n(ky + dy)}a${n(a)} ${n(b)} 0 1 0 ${n(2 * a)} 0a${n(a)} ${n(b)} 0 1 0 ${n(-2 * a)} 0Z`, fill, stroke, w: sw, o, low: 0 });
      threads.push({ d: '', pts: [], side: true, hole: g, on: 0, art: [], flow: 'none', fade: 'none', c0: 'none', c1: 'none', fw: 0, fi: 0, plain: [
        ...[...new Set(ls.map((k) => k.i))].flatMap((i) => stub(mid(g, i), y1, 1)), ...[...new Set(ls.map((k) => k.j))].flatMap((j) => stub(mid(g + 1, j), y2, -1)),
        ring(rx, ry, '#2A1408', 'none', 0, 0.28, 0, 3), ring(rx, ry, '#9A6233', '#4F2E14', 1.6), ring(rx * 0.86, ry * 0.84, 'none', '#D9A266', 1.4, 0.9, -0.5, -0.6), ring(rx * 0.74, ry * 0.7, '#6B4020', '#4F2E14', 1.2), ring(rx * 0.58, ry * 0.52, '#1E0E06', '#2F190B', 1.2),
        ring(rx * 0.1, rx * 0.1, '#FFE07A', 'none', 0, 1, -rx * 0.2, 0.4), ring(rx * 0.1, rx * 0.1, '#FFE07A', 'none', 0, 1, rx * 0.2, 0.4), ring(rx * 0.045, rx * 0.07, '#1E0E06', 'none', 0, 1, -rx * 0.18, 0.4), ring(rx * 0.045, rx * 0.07, '#1E0E06', 'none', 0, 1, rx * 0.18, 0.4)] });
    });
    fx.fly.forEach((f) => { const x1 = X(f.w, f.i) + T / 2, y1 = Y(f.w) + 20, x2 = X(B, f.j) + 20, y2 = 542; beads.push({ v: m.ws[B][f.j], c: '#D98A0B', hi: '#FFE07A', pts: [0, 0.2, 0.4, 0.6, 0.8, 1].map((q, n) => { const [x, y] = curve([x1, y1], [x1 + 40, y1 - 50], [x2 + 30, y2 - 120], [x2, y2], q ** 1.6); return `--p${n}: ${(x - 15).toFixed(1)}px, ${(y - 15).toFixed(1)}px`; }).join('; '), an: `bead${z} .8s ${sec(f.at)} linear both` }); });
    const spent = this.spent(m, p), key = (c) => { const off = spent.has(c); return { k: c, press: () => this.put(c), off: off ? 'true' : 'false', look: off ? 'grayscale(1)' : 'none', dim: off ? 0.38 : 1, ink: off ? '#4A4A4A' : w.ink, label: off ? c + ', no more in this puzzle' : c }; }, c = s.w * 2 + (s.lv < 5 ? 0 : 1), left = (s.lv < 5 ? 5 : 10) - s.lv - 1, tip = s.lv === 0 && OWN[w.k] && !s.seen.includes(s.w) && !p.won && !this.auto && (!s.dp || !s.w || dayWorld(s.dp.n) === s.w) && TIPS[w.k], mute = m.ws.every((t, r) => [...t].every((_, i) => m.cog[m.root(r, i)] || m.L.g.some(([a, b]) => m.root(a, b) === m.root(r, i)) || r === B)) && p.sel[0] !== B;
    const sel = p.sel[0] * 10 + p.sel[1], tray = !p.won && p.sel[0] !== B && m.mate[sel] !== undefined, fly = !p.won && m.k === 'moon' && p.sel[0] !== B, held = {}; m.L.w.forEach((t, r) => [...t].forEach((_, i) => { const c = p.val[m.root(r, i)]; if (c) held[c] = true; }));
    const row = (n, per) => (i) => { const r = Math.floor(i / per), k = Math.min(per, n - r * per); return [i - r * per - (k - 1) / 2, r]; };
    v.bars = (m.L.j || []).map(([r, i]) => ({ x: X(r, i) - 4, y: Y(r) - 4, w: X(r, i + 1) - X(r, i) + T + 8, h: T + 7 }));
    v.sweets = !tray ? [] : this.sweets(m).map((q, i, all) => { const per = all.length > 4 ? 3 : 2, [a, b] = row(all.length, per)(i), off = this.lock(m, p, q.w, q.i) && this.lock(m, p, q.w, q.i + 1), on = !off && m.L.j.some(([w2, i2]) => p.val[m.root(w2, i2)] === q.t[0] && p.val[m.root(w2, i2 + 1)] === q.t[1]); return { a: q.t[0], b: q.t[1], x: 195 + a * 118 - 53, y: 592 + b * 68, dim: off ? 0.3 : on ? 0.55 : 1, off: off ? 'true' : 'false', label: 'Pair ' + q.t.split('').join(' ') + (off ? ', used up' : ''), press: () => this.stick(q.t) }; });
    v.rocks = !fly ? [] : this.rocks(m).map((c, i, all) => { const per = Math.ceil(all.length / 2), gap = Math.min(58, 372 / per), z = Math.min(52, gap - 3), [a, b] = row(all.length, per)(i), off = spent.has(c); return { k: c, x: 195 + a * gap - z / 2, y: 592 + b * 66 + (52 - z) / 2, z, fs: z < 44 ? 24 : 27, an: `hover 3.6s ${(-(i * 1.37) % 3.6).toFixed(2)}s ease-in-out infinite`, dim: off ? 0 : held[c] ? 0.28 : 1, off: off ? 'true' : 'false', label: off ? c + ', used up' : held[c] ? c + ', on the board' : c, press: () => this.put(c) }; });
    v.labInk = { brass: '#FFE3A8', moon: '#FFFFFF' }[w.k] || w.ink;
    this.lines = threads.filter((t) => !t.side).map((t, x) => ({ x, on: !!t.on, pts: t.pts, c: [t.c0, t.c1, t.c2] })); // for the bubble
    const worth = good[B] || p.won || !this.first(s) ? 0 : this.blanks(m, p) * EARLY_PAY;
    Object.assign(v, { worth: !!worth, extra: worth ? letters('+' + worth, w.k, 349, 558.5, 23, 46) : [], bonusDone: !!good[B], bonusLabel: good[B] ? 'Bonus word solved' : 'Bonus word' + (worth ? '. Guess it now for ' + worth + ' extra buttons' : ''), guess: () => { if (!good[B] && !p.won) this.up({ p: { ...p, msg: '', cog: null, sel: [B, Math.max(0, [...m.ws[B]].findIndex((_, i) => !p.val[m.root(B, i)]))] } }); } });
    const shop = this.state.shop, K = shop && SHOP[shop];
    Object.assign(v, { shop: !!K && !p.won, shopH: '', shopPic: '', shopNote: '', offers: [], shut: () => {} });
    if (v.shop) Object.assign(v, { shopH: 'Out of ' + K.many, shopPic: v.a[shop], shopNote: s.coins < K.offers[0][1] ? 'You need ' + (K.offers[0][1] - s.coins) + ' more buttons. Finish a level or claim your daily bonus to earn some.' : K.note + ' You have ' + s.coins + ' buttons.', shut: () => this.setState({ shop: null }),
      offers: K.offers.map(([n, cost]) => ({ t: n + ' ' + (n > 1 ? K.many : K.one), cost, dim: s.coins < cost ? 0.5 : 1, label: 'Buy ' + n + ' ' + (n > 1 ? K.many : K.one) + ' for ' + cost + ' buttons' + (s.coins < cost ? ', not enough buttons' : ''), buy: () => this.buy(shop, n, cost) })) });
    const gift = s.dp && GIFTS.find(([d]) => d > s.streak), won = s.dp && p.got;
    Object.assign(v, { board: A['b-' + w.k], title: m.L.t, yarn: letters(m.L.t, w.k, 195, 116.5, 37, 344), btn: 'img/btn-' + w.k + '.webp', btnInk: v.labInk, ink: w.ink, on: w.on, os: w.on === '#FFFFFF' ? 'rgba(0,0,0,.45)' : 'rgba(255,255,255,.5)', e0: w.e[0], e1: w.e[1], e2: w.e[2], dash: w.dash, cells, threads, beads,
      status: p.msg || (s.dp ? 'Daily puzzle' : 'Level ' + (s.lv + 1)),  tip: !!tip, tipH: tip ? tip.h : '', tipA: tip ? tip.a : '', tipB: tip ? tip.b : '', tipC: tip ? tip.c : '', tipGo: tip ? tip.go : '', shutTip: () => this.up({ seen: [...s.seen, s.w] }), keys: !mute && !tray && !fly, mute, typing: !p.won, won: p.won, sheet: p.fx || this.touched ? 'upa .5s ease-out both' : 'none',
      k1: [...'QWERTYUIOP'].map(key), k2: [...'ASDFGHJKL'].map(key), k3: [...'ZXCVBNM'].map(key), hint: () => this.hint(), undo: () => this.undo(), check: () => this.check(), hints: s.hints || '+', checks: s.checks || '+',
      theme: m.L.h, result: 'Bonus word ' + m.ws[B] + (p.early ? ' guessed early' : '') + (p.used ? ', ' + p.used + (p.used > 1 ? ' hints' : ' hint') : ', no hints'), earn: p.earn || 0, prize: s.dp ? (won || gift ? A['c-' + COL[won || gift[1]][0]] : A['m-' + w.k]) : A['c-' + COL[c][0]], prizeLook: s.dp ? (won || !gift || s.owned.includes(gift[1]) ? SKY : DARK) : left && !s.owned.includes(c) ? DARK : SKY, prizeText: s.dp ? (won ? 'You found it: ' + COL[won][1] : s.streak + (s.streak > 1 ? ' days' : ' day') + ' in a row' + (gift ? ', ' + (gift[0] - s.streak) + ' more to a new collectible' : '')) : s.owned.includes(c) && !p.got ? COL[c][1] + ' is home' : left ? left + (left > 1 ? ' levels' : ' level') + ' to a new collectible' : 'You found it: ' + COL[c][1], next: () => this.next(), nextText: s.dp ? 'Done' : 'Next level',
      type: (e) => { if (e.key === 'Escape') return this.setState({ shop: null }); if (e.metaKey || e.ctrlKey || e.altKey || p.won || this.state.shop) return; if (/^[a-z]$/i.test(e.key)) this.put(e.key.toUpperCase()); else if (e.key === 'Backspace') { e.preventDefault(); this.back(); } } });
  }
}

const get = (scope, path) => { path = path.trim(); if (path === 'true') return true; if (path === 'false') return false; let o = scope; for (const k of path.split('.')) o = o == null ? o : o[k]; return o; };
const fill = (s, scope) => s.replace(/\{\{([^}]*)\}\}/g, (_, p) => { const v = get(scope, p); return v == null ? '' : v; });
const bare = (s) => s.replace(/[{}]/g, '');
function make(node, parent, before) { // returns { update, remove }
  if (node.nodeType === 3) {
    const n = document.createTextNode(''), live = node.data.includes('{{'); n.data = live ? '' : node.data; parent.insertBefore(n, before);
    return { update(sc) { if (live) { const s = fill(node.data, sc); if (n.data !== s) n.data = s; } }, remove() { n.remove(); } };
  }
  const tag = node.localName;
  if (tag === 'sc-if' || tag === 'sc-for') {
    const mark = document.createComment(''), path = bare(node.getAttribute(tag === 'sc-if' ? 'value' : 'list')), as = node.getAttribute('as'); parent.insertBefore(mark, before);
    let items = [];
    return {
      update(sc) {
        const v = get(sc, path), list = as ? v || [] : v ? [0] : [];
        while (items.length > list.length) items.pop().forEach((k) => k.remove());
        while (items.length < list.length) items.push(kids(node, parent, mark));
        list.forEach((x, i) => { const s = as ? { ...sc, [as]: x } : sc; items[i].forEach((k) => k.update(s)); });
      },
      remove() { items.flat().forEach((k) => k.remove()); mark.remove(); } };
  }
  const el = node.cloneNode(false), live = [], on = {};
  for (const a of [...node.attributes]) {
    if (/^on/i.test(a.name)) { const ev = a.name.toLowerCase().slice(2), p = bare(a.value); el.removeAttribute(a.name); (ev === 'keydown' ? document : el).addEventListener(ev, (e) => on[p] && on[p](e)); on[p] = null; }
    else if (a.value.includes('{{')) { el.removeAttribute(a.name); live.push([a.name, a.value, null]); }
  }
  const inner = kids(node, el, null); parent.insertBefore(el, before);
  return {
    update(sc) {
      for (const p in on) on[p] = get(sc, p);
      for (const l of live) { const s = fill(l[1], sc); if (s !== l[2]) { l[2] = s; if (l[0] === 'src' && !s) el.removeAttribute('src'); else el.setAttribute(l[0], s); } }
      inner.forEach((k) => k.update(sc));
    },
    remove() { el.remove(); } };
}
const kids = (node, parent, before) => [...node.childNodes].filter((n) => n.nodeType === 1 || (n.nodeType === 3 && n.data.trim())).map((n) => make(n, parent, before));

const stage = document.getElementById('stage'), back = document.getElementById('back');
const game = new Component({}), view = kids(document.getElementById('screen').content, stage, null);
const ready = (u) => { const i = new Image(); i.src = u; if (i.decode) i.decode().catch(() => {}); return i; };
const need = () => { const s = game.g(); [s.w, ...(s.screen === 'daily' ? [game.dayW(dayNo(), s)] : [])].forEach((i) => { const k = W[i].k; if (!worlds[k]) worlds[k] = ['img/letters-' + k + '.webp', 'img/btn-' + k + '.webp'].map(ready); }); }; // a world's letters and buttons are fetched on the way to it
let queued = false, shown = '';
function paint() {
  queued = false; if (typeof started !== 'undefined' && started) need(); const v = game.renderVals(); view.forEach((k) => k.update(v));
  const pic = v.isMap ? A.map : v.isHome ? v.a.room : v.isPlay ? v.board : v.trail;
  if (pic !== shown) { shown = pic; back.style.backgroundImage = `url(${pic})`; }
}
function draw() { if (!queued) { queued = true; queueMicrotask(paint); } }
// The screens are 390 x 844 with a little spare edge at top and bottom, which goes first on a short window.
function fit() { // on a phone the clock, the camera and the home bar keep their own space
  const w = innerWidth, h = innerHeight, q = getComputedStyle(document.getElementById('safe')), t = parseFloat(q.paddingTop) || 0, b = parseFloat(q.paddingBottom) || 0;
  const top = Math.max(0, t - 4), low = Math.max(0, b - 14), k = Math.min(w / 390, (h - top - low) / (t || b ? 782 : 790), 1.6), H = 844 * k;
  let y = (h - H) / 2 - (h < H ? 3 * k : 0); if (t || b) y = Math.max(top - 36 * k, Math.min(y, h - low - 818 * k));
  stage.style.transform = `translate(-50%, 0) scale(${k})`; stage.style.transformOrigin = '50% 0'; stage.style.top = y + 'px'; stage.style.borderRadius = w > 390 * k + 60 && h > H ? '36px' : '0';
  document.getElementById('lip').style.height = t > 24 ? t + 10 + 'px' : '0';
}
var started = false; addEventListener('resize', fit); fit(); paint(); game.componentDidMount();
document.getElementById('wait').remove();
// Every picture is fetched, unpacked and held ready, so none of them blinks the first time it is needed.
const held = [...Object.values(A), 'img/seed.webp', 'img/frost.webp'].map(ready), worlds = {};
started = true; need();

// Keeps the whole game on this device, so it opens without a connection.
if ('serviceWorker' in navigator) navigator.serviceWorker.register('sw.js').catch(() => {});
if (navigator.storage && navigator.storage.persist) navigator.storage.persist().catch(() => {});
