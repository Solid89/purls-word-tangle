// Draws the <template> from the values the game returns, changing only what differs, so animations keep running.
class DCLogic {
  constructor(props) { this.props = props || {}; this.state = {}; }
  setState(x) { this.state = { ...this.state, ...x }; draw(); }
}
const A = {"t-wool-empty":"img/t-wool-empty.webp","t-wool-full":"img/t-wool-full.webp","t-wool-done":"img/t-wool-done.webp","t-wood-empty":"img/t-wood-empty.webp","t-wood-full":"img/t-wood-full.webp","t-wood-done":"img/t-wood-done.webp","t-candy-empty":"img/t-candy-empty.webp","t-candy-full":"img/t-candy-full.webp","t-candy-done":"img/t-candy-done.webp","t-clay-empty":"img/t-clay-empty.webp","t-clay-full":"img/t-clay-full.webp","t-clay-done":"img/t-clay-done.webp","t-ice-empty":"img/t-ice-empty.webp","t-ice-full":"img/t-ice-full.webp","t-ice-done":"img/t-ice-done.webp","t-brass-empty":"img/t-brass-empty.webp","t-brass-full":"img/t-brass-full.webp","t-brass-done":"img/t-brass-done.webp","t-moon-empty":"img/t-moon-empty.webp","t-moon-full":"img/t-moon-full.webp","t-moon-done":"img/t-moon-done.webp","b-wool":"img/b-wool.webp","b-wood":"img/b-wood.webp","b-candy":"img/b-candy.webp","b-clay":"img/b-clay.webp","b-ice":"img/b-ice.webp","b-brass":"img/b-brass.webp","b-moon":"img/b-moon.webp","w-wool":"img/w-wool.webp","w-wood":"img/w-wood.webp","w-candy":"img/w-candy.webp","w-clay":"img/w-clay.webp","w-ice":"img/w-ice.webp","w-brass":"img/w-brass.webp","w-moon":"img/w-moon.webp","map":"img/map.webp","home":"img/home.webp","cog-ring":"img/cog-ring.webp","cog-face":"img/cog-face.webp","cog-done":"img/cog-done.webp","c-spool":"img/c-spool.webp","c-teacosy":"img/c-teacosy.webp","c-birdhouse":"img/c-birdhouse.webp","c-boat":"img/c-boat.webp","c-cupcake":"img/c-cupcake.webp","c-lolly":"img/c-lolly.webp","c-cactus":"img/c-cactus.webp","c-can":"img/c-can.webp","c-globe":"img/c-globe.webp","c-penguin":"img/c-penguin.webp","c-clock":"img/c-clock.webp","c-lantern":"img/c-lantern.webp","c-rocket":"img/c-rocket.webp","c-saturn":"img/c-saturn.webp","c-cocoa":"img/c-cocoa.webp","c-candle":"img/c-candle.webp","c-books":"img/c-books.webp","c-teddy":"img/c-teddy.webp","c-gramo":"img/c-gramo.webp","c-golden":"img/c-golden.webp","c-shroom":"img/c-shroom.webp","c-duck":"img/c-duck.webp","c-sunny":"img/c-sunny.webp","c-fish":"img/c-fish.webp","c-radio":"img/c-radio.webp","c-gnome":"img/c-gnome.webp","c-snail":"img/c-snail.webp","c-robot":"img/c-robot.webp","c-mitten":"img/c-mitten.webp","c-drum":"img/c-drum.webp","c-gumball":"img/c-gumball.webp","c-beehive":"img/c-beehive.webp","c-igloo":"img/c-igloo.webp","c-bell":"img/c-bell.webp","c-ufo":"img/c-ufo.webp","c-snowman":"img/c-snowman.webp","c-heart":"img/c-heart.webp","c-egg":"img/c-egg.webp","c-castle":"img/c-castle.webp","c-pumpkin":"img/c-pumpkin.webp","c-pie":"img/c-pie.webp","c-trophy":"img/c-trophy.webp","i-hint":"img/i-hint.webp","i-undo":"img/i-undo.webp","i-check":"img/i-check.webp","i-button":"img/i-button.webp","i-gift":"img/i-gift.webp","i-star":"img/i-star.webp","i-lock":"img/i-lock.webp","i-map":"img/i-map.webp","i-home":"img/i-home.webp","i-balloon":"img/i-balloon.webp","attic":"img/attic.webp","loft":"img/loft.webp","i-ball":"img/i-ball.webp","m-wool":"img/m-wool.webp","m-wool2":"img/m-wool2.webp","m-wood":"img/m-wood.webp","m-wood2":"img/m-wood2.webp","m-candy":"img/m-candy.webp","m-candy2":"img/m-candy2.webp","m-clay":"img/m-clay.webp","m-clay2":"img/m-clay2.webp","m-ice":"img/m-ice.webp","m-ice2":"img/m-ice2.webp","m-brass":"img/m-brass.webp","m-brass2":"img/m-brass2.webp","m-moon":"img/m-moon.webp","m-moon2":"img/m-moon2.webp","map1":"img/map1.webp","map2":"img/map2.webp","map3":"img/map3.webp","map4":"img/map4.webp","map5":"img/map5.webp","map6":"img/map6.webp","h-wool":"img/h-wool.webp","h-wood":"img/h-wood.webp","h-candy":"img/h-candy.webp","h-clay":"img/h-clay.webp","h-ice":"img/h-ice.webp","h-brass":"img/h-brass.webp","h-moon":"img/h-moon.webp","v-wool":"img/v-wool.webp","v-wood":"img/v-wood.webp","v-candy":"img/v-candy.webp","v-clay":"img/v-clay.webp","v-ice":"img/v-ice.webp","v-brass":"img/v-brass.webp","v-moon":"img/v-moon.webp","z-wool":"img/z-wool.webp","z-wood":"img/z-wood.webp","z-candy":"img/z-candy.webp","z-clay":"img/z-clay.webp","z-ice":"img/z-ice.webp","z-brass":"img/z-brass.webp","z-moon":"img/z-moon.webp","z-star":"img/z-star.webp","u-title":"img/u-title.webp","u-coin":"img/u-coin.webp","u-nav":"img/u-nav.webp","u-navon":"img/u-navon.webp","u-chip":"img/u-chip.webp","u-knob":"img/u-knob.webp","u-badge":"img/u-badge.webp","q-wood":"img/q-wood.webp","q-candy":"img/q-candy.webp","q-clay":"img/q-clay.webp","q-ice":"img/q-ice.webp","q-brass":"img/q-brass.webp","q-moon":"img/q-moon.webp","back":"img/back.webp","under":"img/under.webp","wall":"img/wall.webp","fold":"img/fold.webp","n-frame":"img/n-frame.webp","n-hoop":"img/n-hoop.webp","wall2":"img/wall2.webp","k-plank":"img/k-plank.webp","k-slice":"img/k-slice.webp","k-worn":"img/k-worn.webp","n-button":"img/n-button.webp","n-leaf":"img/n-leaf.webp","n-heart":"img/n-heart.webp","n-moon":"img/n-moon.webp","n-flower":"img/n-flower.webp","n-drop":"img/n-drop.webp","n-mushroom":"img/n-mushroom.webp","n-key":"img/n-key.webp","n-sun":"img/n-sun.webp","n-flake":"img/n-flake.webp","n-diamond":"img/n-diamond.webp","n-bell":"img/n-bell.webp","n-cloud":"img/n-cloud.webp","n-fish":"img/n-fish.webp","n-clover":"img/n-clover.webp","n-house":"img/n-house.webp","n-cherry":"img/n-cherry.webp","n-spool":"img/n-spool.webp","n-bird":"img/n-bird.webp","k-button":"img/k-button.webp","k-leaf":"img/k-leaf.webp","k-heart":"img/k-heart.webp","k-moon":"img/k-moon.webp","k-flower":"img/k-flower.webp","k-drop":"img/k-drop.webp","k-mushroom":"img/k-mushroom.webp","k-key":"img/k-key.webp","k-sun":"img/k-sun.webp","k-flake":"img/k-flake.webp","k-diamond":"img/k-diamond.webp","k-bell":"img/k-bell.webp","k-cloud":"img/k-cloud.webp","k-fish":"img/k-fish.webp","k-clover":"img/k-clover.webp","k-house":"img/k-house.webp","k-cherry":"img/k-cherry.webp","k-spool":"img/k-spool.webp","k-bird":"img/k-bird.webp"};
const DAILY = {"wool":[{"t":"Rise and shine","h":"Things at breakfast","w":["COFFEE","PLATE","SAUSAGE","BERRIES"],"b":"BAGEL","g":[[0,4],[1,3],[2,3],[3,2]]},{"t":"Got your back","h":"Things you find on a chair or sofa","w":["THROW","PATTERN","SPRINGS","CRUMBS"],"b":"COINS","g":[[0,0],[0,4],[1,0],[3,4]]},{"t":"Warm hugs","h":"Cosy things","w":["PAJAMAS","SWEATER","CANDLE","HOODIE"],"b":"LAMPS","g":[[0,5],[1,4],[1,5],[2,3]]},{"t":"Pull yourself together","h":"Things that hold things together","w":["BUTTON","MAGNET","STAPLE","STITCH"],"b":"CLAMP","g":[[0,0],[0,2],[0,5],[2,3]]},{"t":"In a flap","h":"Things that flap","w":["LAUNDRY","SPARROW","SKIRT","SHEETS"],"b":"SAIL","g":[[0,4],[0,5],[1,5],[2,4]]},{"t":"Counting sheep","h":"Things that help you sleep","w":["HAMMOCK","COTTON","SILENCE","CUDDLE"],"b":"MILK","g":[[0,0],[0,5],[1,2],[3,2]]},{"t":"Rise and shine","h":"Things at breakfast","w":["BUTTER","OATMEAL","WAFFLE","PANCAKE"],"b":"BACON","g":[[0,2],[1,5],[2,2],[3,5]]},{"t":"Got your back","h":"Things you find on a chair or sofa","w":["JACKET","TEDDY","BUTTONS","SPRINGS"],"b":"GUEST","g":[[0,3],[0,5],[1,2],[2,6]]},{"t":"Warm hugs","h":"Cosy things","w":["FIRE","SLIPPER","CUDDLE","BLANKET"],"b":"SCARF","g":[[0,1],[0,3],[1,1],[3,6]]},{"t":"Pull yourself together","h":"Things that hold things together","w":["BUCKLE","VELCRO","THREAD","STRING"],"b":"RIVET","g":[[0,0],[0,2],[1,4],[2,0]]},{"t":"In a flap","h":"Things that flap","w":["CURTAIN","CHICKEN","PIGEON","WINGS"],"b":"CAPE","g":[[0,5],[0,6],[1,4],[2,2]]},{"t":"Counting sheep","h":"Things that help you sleep","w":["TEDDY","BLANKET","CURTAIN","MUSIC"],"b":"DARK","g":[[0,0],[1,3],[2,0],[3,2]]}],"wood":[{"t":"Into the woods","h":"Things in a forest","w":["RACCOON","BRANCH","BADGER","BEAR","BERRIES"],"b":"ACORN","g":[[0,0],[0,2],[1,0],[2,2],[4,4]],"k":[0,2]},{"t":"Build it up","h":"Things a carpenter uses","w":["STAIN","VARNISH","SANDER","LADDER"],"b":"NAILS","g":[[0,1],[0,4],[1,0],[2,3]],"k":[0,1]},{"t":"Row, row, row","h":"Things you see on a river","w":["ANCHOR","SALMON","ISLAND","PADDLE"],"b":"CANOE","g":[[0,1],[0,3],[1,0],[1,2]],"k":[0,2]},{"t":"Top of the morning","h":"Things you see at sunrise","w":["HORIZON","ROBIN","ORANGE","JOGGER"],"b":"HAZE","g":[[0,3],[0,5],[1,2],[2,4]],"k":[0,1]},{"t":"Going in circles","h":"Round things","w":["WREATH","TARGET","BARREL","DOLLAR"],"b":"GLOBE","g":[[0,0],[0,3],[0,4],[2,5]],"k":[0,1]},{"t":"Make some noise","h":"Things that make noise","w":["ROOSTER","TRUMPET","THUNDER","BLENDER"],"b":"DRUM","g":[[0,1],[0,4],[0,5],[2,4]],"k":[1,2]},{"t":"Into the woods","h":"Things in a forest","w":["TRAIL","STREAM","CEDAR","BADGER","RANGER"],"b":"CABIN","g":[[0,0],[0,1],[0,4],[1,5],[2,2]],"k":[1,3]},{"t":"Build it up","h":"Things a carpenter uses","w":["GLOVES","PLIERS","PENCIL","PLANE"],"b":"APRON","g":[[0,1],[0,3],[1,0],[1,2]],"k":[0,2]},{"t":"Row, row, row","h":"Things you see on a river","w":["BRIDGE","ANGLER","CURRENT","TROUT"],"b":"BARGE","g":[[0,4],[2,0],[2,1],[2,6]],"k":[0,1]},{"t":"Top of the morning","h":"Things you see at sunrise","w":["FARMER","PAPER","SPARROW","STARS"],"b":"FROST","g":[[0,3],[0,5],[1,2],[3,1]],"k":[0,2]},{"t":"Going in circles","h":"Round things","w":["ORANGE","MARBLE","PEARL","PLATE"],"b":"BAGEL","g":[[0,0],[0,1],[0,3],[1,4]],"k":[0,2]},{"t":"Make some noise","h":"Things that make noise","w":["WHISTLE","TOASTER","SNORER","MONKEY"],"b":"SIREN","g":[[0,1],[0,4],[1,1],[2,1]],"k":[0,1]}],"candy":[{"t":"Birthday wishes","h":"Things at a birthday party","w":["BALLOON","COUSIN","FRIENDS","GIFTS"],"b":"CARDS","g":[[0,4],[0,6],[1,2],[2,0]],"j":[[0,1],[1,3],[2,2],[2,5],[3,0],[3,3]]},{"t":"Stick with me","h":"Sticky things","w":["CANDY","CARAMEL","STICKER","TOFFEE"],"b":"RESIN","g":[[0,0],[0,1],[2,1],[3,1]],"j":[[0,2],[1,5],[2,5],[3,3]]},{"t":"Shake it up","h":"Things you shake","w":["BOTTLE","KETCHUP","PRESENT","PAINT"],"b":"SALT","g":[[0,0],[0,2],[1,6],[3,1]],"j":[[0,4],[1,0],[1,4],[2,1],[2,4],[3,2]]},{"t":"Hot and cold","h":"Things you drink","w":["COFFEE","CIDER","SELTZER","SHAKE"],"b":"SODA","g":[[0,0],[0,4],[2,4],[3,3]],"j":[[0,1],[1,1],[2,2],[3,0]]},{"t":"Bubbling over","h":"Things that bubble","w":["GRAVY","BATTER","SAUCE","SHAMPOO"],"b":"YEAST","g":[[0,3],[1,2],[2,3],[3,5]],"j":[[0,0],[1,0],[1,4],[2,1],[3,0],[3,3]]},{"t":"Bite size","h":"Tiny things","w":["BUTTON","LADYBUG","MARBLE","SCREW"],"b":"CRUMB","g":[[0,0],[0,1],[2,5],[3,4]],"j":[[0,3],[1,0],[2,0],[3,1]]},{"t":"Birthday wishes","h":"Things at a birthday party","w":["PLATES","FAMILY","DANCING","RIBBON"],"b":"GAMES","g":[[0,1],[1,3],[2,0],[3,2]],"j":[[0,2],[1,0],[2,2],[2,5],[3,4]]},{"t":"Stick with me","h":"Sticky things","w":["VELCRO","FINGERS","BANDAGE","TAPE"],"b":"PASTE","g":[[0,3],[0,4],[1,3],[3,0]],"j":[[0,0],[1,1],[2,0],[2,3],[3,2]]},{"t":"Shake it up","h":"Things you shake","w":["JUICE","CARPET","BLANKET","HANDS"],"b":"DICE","g":[[0,3],[0,4],[1,5],[2,3]],"j":[[0,0],[1,1],[2,1],[3,0],[3,3]]},{"t":"Hot and cold","h":"Things you drink","w":["LATTE","COFFEE","JUICE","PUNCH"],"b":"TONIC","g":[[0,4],[2,0],[2,1],[3,0]],"j":[[0,1],[1,0],[2,2],[3,2]]},{"t":"Bubbling over","h":"Things that bubble","w":["CHEESE","STREAM","SPRING","SOUP"],"b":"TONIC","g":[[0,4],[0,5],[1,5],[2,5]],"j":[[0,0],[1,1],[2,1],[3,2]]},{"t":"Bite size","h":"Tiny things","w":["MOUSE","PEBBLE","KITTEN","EARRING"],"b":"GRAIN","g":[[0,2],[0,4],[2,0],[2,5]],"j":[[0,0],[1,3],[2,1],[3,3]]}],"clay":[{"t":"Soup of the day","h":"Things in a soup","w":["SPOON","PUMPKIN","CHICKEN","GARLIC"],"b":"CREAM","g":[[0,1],[0,4],[2,3],[3,0]]},{"t":"Down on the farm","h":"Things on a farm","w":["DONKEY","CHICKEN","BUCKET","PASTURE"],"b":"HORSE","g":[[0,3],[2,1],[2,5],[3,1]]},{"t":"Pick of the bunch","h":"Fruits","w":["CHERRY","QUINCE","TANGELO","APPLE"],"b":"GRAPE","g":[[0,2],[1,0],[2,5],[2,6]]},{"t":"Picnic time","h":"Things at a picnic","w":["CHEESE","MELON","BLANKET","GUITAR"],"b":"ANTS","g":[[0,5],[1,2],[1,3],[2,6]]},{"t":"Small and slow","h":"Things that take their time","w":["TODDLER","STEAMER","TRAFFIC","BAKING"],"b":"SNAIL","g":[[0,2],[0,6],[2,6],[3,2]]},{"t":"Dig this","h":"Things a dog loves","w":["SMELLS","FRIENDS","CHICKEN","BACON"],"b":"BEACH","g":[[0,1],[0,5],[1,4],[2,3]]},{"t":"Soup of the day","h":"Things in a soup","w":["CABBAGE","PARSLEY","SHRIMP","TURNIP"],"b":"BEANS","g":[[0,2],[0,6],[1,0],[1,2]]},{"t":"Down on the farm","h":"Things on a farm","w":["TROUGH","TURKEY","FARMER","APPLES"],"b":"GOAT","g":[[0,0],[0,1],[0,3],[3,1]]},{"t":"Pick of the bunch","h":"Fruits","w":["OLIVE","AVOCADO","CURRANT","KUMQUAT"],"b":"LEMON","g":[[0,3],[1,4],[2,1],[2,2]]},{"t":"Picnic time","h":"Things at a picnic","w":["GRAPES","SHADE","BASKET","COOKIES"],"b":"CHIPS","g":[[0,3],[0,4],[0,5],[2,3]]},{"t":"Small and slow","h":"Things that take their time","w":["MONDAY","GARDEN","GLACIER","KETCHUP"],"b":"PAINT","g":[[0,3],[1,0],[2,3],[3,5]]},{"t":"Dig this","h":"Things a dog loves","w":["POSTMAN","SCRATCH","CUDDLES","BELLY"],"b":"LEASH","g":[[0,3],[0,4],[1,5],[2,4]]}],"ice":[{"t":"On thin ice","h":"Things on a frozen lake","w":["MITTENS","BUCKET","HOCKEY","PLAYER"],"b":"STICK","g":[[0,0],[0,4],[1,2],[2,5]],"z":[[0,5],[1,1],[2,1],[3,1]]},{"t":"Winter coats","h":"Animals with fur or feathers","w":["WOMBAT","RACCOON","PENGUIN","SHEEP"],"b":"BISON","g":[[0,4],[1,2],[1,6],[2,0]],"z":[[0,0],[0,2],[2,4],[3,1]]},{"t":"Blown away","h":"Things the wind moves","w":["CLOUDS","LEAVES","BANNER","FEATHER"],"b":"SCARF","g":[[0,1],[1,4],[2,2],[3,0]],"z":[[0,2],[0,4],[1,3],[2,0],[3,4]]},{"t":"Light as a feather","h":"Things that weigh next to nothing","w":["GLITTER","FLAKE","BALLOON","SHADOW"],"b":"STRAW","g":[[0,1],[1,3],[2,4],[3,3]],"z":[[0,2],[2,0],[3,1]]},{"t":"Pack your bags","h":"Things for a trip","w":["CHARGER","TRUNKS","BOOTS","PILLOW"],"b":"SHIRT","g":[[0,4],[0,6],[1,2],[2,1]],"z":[[0,0],[0,2],[1,3],[3,0]]},{"t":"Peaks and valleys","h":"Things on a mountain","w":["SUMMIT","CLIMBER","VALLEY","LODGE"],"b":"TRAIL","g":[[0,2],[1,1],[2,0],[3,2]],"z":[[0,1],[1,4],[2,5],[3,3]]},{"t":"On thin ice","h":"Things on a frozen lake","w":["TRACKS","SHELTER","NET","PENGUIN"],"b":"CHAIR","g":[[0,0],[0,5],[1,5],[2,0]],"z":[[0,4],[3,4]]},{"t":"Winter coats","h":"Animals with fur or feathers","w":["KOALA","SPANIEL","HAMSTER","BADGER"],"b":"BEAR","g":[[0,3],[0,4],[2,6],[3,2]],"z":[[0,1],[1,1],[1,3],[2,2],[2,4],[3,3]]},{"t":"Blown away","h":"Things the wind moves","w":["TREES","SKIRT","CURTAIN","BALLOON"],"b":"KITE","g":[[0,0],[0,1],[3,2],[3,4]],"z":[[2,1],[3,0]]},{"t":"Light as a feather","h":"Things that weigh next to nothing","w":["POLLEN","SMOKE","TISSUE","FEATHER"],"b":"PETAL","g":[[0,4],[1,0],[1,1],[3,0]],"z":[[1,3],[2,1],[3,4]]},{"t":"Pack your bags","h":"Things for a trip","w":["PHONE","SWEATER","BELT","TICKET"],"b":"TOWEL","g":[[0,0],[0,1],[1,4],[3,1]],"z":[[0,3],[1,0],[1,3],[2,0],[3,2]]},{"t":"Peaks and valleys","h":"Things on a mountain","w":["ROPE","BOULDER","GLACIER","STREAM"],"b":"CABLE","g":[[0,0],[1,3],[2,4],[3,5]],"z":[[0,2],[1,2],[1,4],[3,1]]}],"brass":[{"t":"Off the rails","h":"Things at a train station","w":["COFFEE","TROLLEY","VENDOR","BRIDGE","GUARD"],"b":"TRAIN","g":[[0,4],[2,3]],"c":[[1,1,"PRW"],[0,1,"UOE"],[1,3,"SLP"],[0,0,"RPC"],[0,2,"DWF"],[4,1,"IAU"]]},{"t":"All in good time","h":"Things with a timer or clock","w":["ALARM","PARKING","TRAFFIC","SOCCER"],"b":"PAGER","g":[[0,1],[2,6]],"c":[[0,2,"OAE"],[0,3,"YKR"],[2,3,"PYF"],[3,4,"UAE"],[1,4,"OAI"],[1,0,"NPC"]]},{"t":"Fix it","h":"Things in a toolbox","w":["HAMMER","BATTERY","SCREWS","GLOVES"],"b":"BOLTS","g":[[0,2],[0,4]],"c":[[0,5,"LSR"],[2,5,"KNS"],[1,2,"WGT"],[1,0,"FCB"],[3,1,"MLD"],[0,1,"UIA"]]},{"t":"Shiny happy things","h":"Things that shine","w":["CANDLE","CUTLERY","SILVER","POLISH"],"b":"PEARL","g":[[0,4],[2,0]],"c":[[0,5,"UOE"],[0,0,"SCG"],[2,1,"EIA"],[1,5,"GSR"],[3,0,"NFP"],[3,5,"PHD"]]},{"t":"Turn it on","h":"Things with a switch","w":["BLENDER","COOLER","SPEAKER","GUITAR"],"b":"RADIO","g":[[0,1],[0,6]],"c":[[0,5,"IUE"],[1,1,"EAO"],[2,3,"EAU"],[2,0,"HGS"],[3,3,"SLT"],[2,4,"LBK"]]},{"t":"Press here","h":"Things you push","w":["PIANO","BUTTON","BOULDER","SHOVEL"],"b":"PEDAL","g":[[0,4],[1,2]],"c":[[2,5,"IOE"],[2,3,"SLT"],[1,1,"OAU"],[2,4,"FDW"],[3,1,"WDH"],[3,0,"CSP"]]},{"t":"Off the rails","h":"Things at a train station","w":["TUNNEL","WHISTLE","STEAM","TRACKS","DOORS"],"b":"CROWD","g":[[0,0],[2,3]],"c":[[1,3,"PSW"],[0,4,"UEI"],[0,5,"SLP"],[0,1,"EUA"],[3,1,"CWR"],[1,2,"OAI"]]},{"t":"All in good time","h":"Things with a timer or clock","w":["TABLET","WATCH","STATION","PARKING"],"b":"PHONE","g":[[0,5],[3,6]],"c":[[0,1,"OEA"],[2,4,"AIU"],[2,6,"MLN"],[0,2,"FBY"],[3,2,"YRD"],[0,3,"WGL"]]},{"t":"Fix it","h":"Things in a toolbox","w":["WASHER","BATTERY","CABLE","PENCIL"],"b":"NAILS","g":[[0,4],[1,0]],"c":[[0,1,"IUA"],[0,5,"WGR"],[1,2,"YRT"],[1,6,"CYL"],[2,0,"BSC"],[0,2,"KMS"]]},{"t":"Shiny happy things","h":"Things that shine","w":["BUTTON","TROPHY","GLITTER","EMERALD"],"b":"MEDAL","g":[[0,2],[1,1]],"c":[[2,5,"UOE"],[0,4,"EOI"],[2,1,"DLT"],[1,3,"GSP"],[3,6,"NPD"],[0,1,"IUO"]]},{"t":"Turn it on","h":"Things with a switch","w":["VACUUM","SCANNER","BOILER","LIGHT"],"b":"TORCH","g":[[0,3],[2,3]],"c":[[1,3,"GPN"],[0,2,"PHC"],[2,2,"AOI"],[3,4,"NTM"],[1,6,"HGR"],[1,5,"AOE"]]},{"t":"Press here","h":"Things you push","w":["TROLLEY","BARROW","CHAIR","VACUUM"],"b":"MOWER","g":[[0,1],[3,3]],"c":[[1,1,"IOA"],[0,2,"EOA"],[2,0,"DTC"],[1,0,"MBG"],[0,6,"GLY"],[0,0,"CTP"]]}],"moon":[{"t":"Night owls","h":"Things awake at night","w":["BURGLAR","RACCOON","PARENT","HAMSTER","DRIVER"],"b":"NURSE","g":[[0,5],[0,6],[1,6],[3,2]]},{"t":"Look up","h":"Things in the sky","w":["THUNDER","ROCKET","SPARROW","GALAXY"],"b":"CLOUD","g":[[0,6],[1,3],[3,4]]},{"t":"Take me to your leader","h":"Things that need a pilot or driver","w":["DIGGER","CAMPER","ROCKET","SHUTTLE"],"b":"MOPED","g":[[0,5],[1,0],[2,5]]},{"t":"Make a wish","h":"Things you wish on","w":["BRIDGE","CLOVER","TUNNEL","EYELASH"],"b":"ACORN","g":[[0,2],[0,5],[1,1]]},{"t":"Zero gravity","h":"Things that float","w":["ICEBERG","OTTER","FERRY","SEAWEED"],"b":"BARGE","g":[[0,0],[0,4],[1,1]]},{"t":"Space to think","h":"Things for doing puzzles","w":["FRIENDS","PICTURE","CHAIR","LOGIC"],"b":"CLUES","g":[[0,1],[0,5],[1,2]]},{"t":"Night owls","h":"Things awake at night","w":["BAKER","VAMPIRE","CLEANER","STUDENT","GHOST"],"b":"GUARD","g":[[0,3],[0,4],[1,2],[3,6]]},{"t":"Look up","h":"Things in the sky","w":["THUNDER","ANGEL","ECLIPSE","SMOKE"],"b":"PLANE","g":[[0,3],[0,5],[3,1]]},{"t":"Take me to your leader","h":"Things that need a pilot or driver","w":["TRUCK","CHARIOT","GONDOLA","PLANE"],"b":"TRAIN","g":[[0,3],[1,2],[1,5]]},{"t":"Make a wish","h":"Things you wish on","w":["SANTA","CANDLE","RAINBOW","FAIRY"],"b":"STAR","g":[[0,2],[0,4],[2,0]]},{"t":"Zero gravity","h":"Things that float","w":["CANOE","FEATHER","DEBRIS","BUBBLE"],"b":"CLOUD","g":[[0,3],[0,4],[2,2]]},{"t":"Space to think","h":"Things for doing puzzles","w":["PIECES","NUMBERS","LETTERS","WORDS"],"b":"TIMER","g":[[0,4],[1,0],[3,3]]}]}, EVENTS = {"eva":[{"t":"Sleigh ride","h":"Things you see in the snow","w":["HUSKY","TRACKS","FROST","MITTENS"],"b":"SCARF","g":[[0,0],[0,1],[0,3],[1,0],[1,2],[2,2],[3,0]]},{"t":"Under the tree","h":"Winter presents","w":["DOLL","CANDLE","PAINTS","GUITAR"],"b":"TRAIN","g":[[0,2],[1,1],[2,0],[2,2],[3,1]]},{"t":"Warm the cockles","h":"Winter treats","w":["ROAST","TURKEY","NUTMEG","PUDDING"],"b":"SOUP","g":[[0,0],[0,4],[1,1],[2,3],[3,2]]},{"t":"Let it glow","h":"Lights in winter","w":["MOON","BEACON","LANTERN","SPARKLE"],"b":"STAR","g":[[0,3],[1,2],[2,0]]},{"t":"Snug as a bug","h":"Things that keep you warm","w":["FIRE","THERMAL","GLOVES","SOCKS","SUN"],"b":"SCARF","g":[[0,3],[1,4],[1,6],[2,2],[2,5]]}],"evb":[{"t":"Sweet nothings","h":"Things people call each other","w":["LOVE","FLOWER","DARLING","SUGAR"],"b":"ANGEL","g":[[0,0],[0,2],[1,3],[1,5],[2,6],[3,1]]},{"t":"Heart to heart","h":"Things friends share","w":["PIZZA","GOSSIP","POPCORN","LUNCH"],"b":"HUGS","g":[[0,0],[0,1],[2,3],[3,0]]},{"t":"Date night","h":"Things on a date","w":["MOVIE","FLOWERS","SUNSET","DANCE"],"b":"MUSIC","g":[[0,2],[0,4],[1,0],[1,3],[1,6],[3,0]]},{"t":"Be mine","h":"Things that come in pairs","w":["BOOKEND","EARRING","WINGS","LUNGS"],"b":"EARS","g":[[0,1],[0,4],[1,6]]},{"t":"Love is blind","h":"Things people love","w":["SLEEP","MOVIES","SUMMER","GARDENS","BEACH"],"b":"MUSIC","g":[[0,0],[0,2],[1,0],[3,5],[4,0]]}],"evc":[{"t":"Spring in your step","h":"Things that bounce","w":["CHECK","CURLS","SIGNAL","BALL"],"b":"HARE","g":[[0,3],[1,1],[1,3],[2,2],[2,3]]},{"t":"No bunny else","h":"Animals in spring","w":["BUNNY","LADYBUG","PIGLET","OTTER"],"b":"ROBIN","g":[[0,1],[0,2],[1,6],[2,0],[2,5]]},{"t":"Egg hunt","h":"Things that are hidden","w":["TUNNEL","SNIPER","COOKIES","MESSAGE"],"b":"CLUE","g":[[0,0],[0,2],[0,4],[1,0],[2,3]]},{"t":"April showers","h":"Things on a rainy day","w":["CLOUD","BOOK","RAINBOW","BOOTS"],"b":"COAT","g":[[0,2],[0,4],[1,0]]},{"t":"Fresh start","h":"Things you spring clean","w":["CAR","CURTAIN","CARPET","CLOSET","SHELF"],"b":"PATIO","g":[[0,0],[1,3],[2,4],[4,4]]}],"evd":[{"t":"Life's a beach","h":"Things at the seaside","w":["LOTION","SHORTS","WAVES","SPADE"],"b":"TOWEL","g":[[0,2],[0,4],[1,3],[2,2],[3,1],[3,3]]},{"t":"Fun in the sun","h":"Things you do in summer","w":["TRAVEL","CYCLE","PICNIC","SWIM"],"b":"CAMP","g":[[0,3],[0,5],[1,2],[2,3],[3,1]]},{"t":"Chill pill","h":"Things that cool you down","w":["CURTAIN","WATER","SHADE","HOSE"],"b":"CONE","g":[[0,3],[0,4],[2,1]]},{"t":"Pack it in","h":"Things in a suitcase","w":["CHARGER","BRUSH","SHORTS","LOTION"],"b":"SHIRT","g":[[0,6],[2,2],[3,0]]},{"t":"Hot stuff coming","h":"Things on a barbecue","w":["FLAMES","STEAK","KEBAB","BURGER","CORN"],"b":"TONGS","g":[[0,2],[0,3],[2,4],[3,5]]}],"eve":[{"t":"Fright night","h":"Spooky things","w":["COFFIN","GOBLIN","MONSTER","SHADOW"],"b":"GHOST","g":[[0,0],[0,2],[0,5],[1,0],[1,3],[2,3],[2,5],[3,2],[3,5]]},{"t":"Trick or treat","h":"Things on a doorstep","w":["MILK","PUMPKIN","PIRATE","WITCH"],"b":"PLANT","g":[[0,0],[0,3],[2,2],[2,4],[3,0]]},{"t":"Which witch","h":"Things a witch has","w":["SPELL","SPIDER","CURSE","RAVEN"],"b":"CAPE","g":[[0,0],[0,1],[1,5]]},{"t":"Bare bones","h":"Things with bones","w":["SKULL","FOSSIL","CORSET","BROTH"],"b":"FISH","g":[[0,0],[0,3],[2,5]]},{"t":"Creature comforts","h":"Monsters and creatures","w":["SPHINX","GIANT","MERMAID","ZOMBIE","MUMMY"],"b":"OGRE","g":[[0,3],[0,4],[0,5],[1,4],[2,1],[2,3]]}],"evf":[{"t":"Fall for it","h":"Things that fall","w":["PRICES","SKATER","ANGELS","SNOW"],"b":"RAIN","g":[[0,0],[0,1],[0,5],[1,1],[2,1],[2,4]]},{"t":"Harvest moon","h":"Things you harvest","w":["SQUASH","CARROTS","APPLES","BEANS"],"b":"CORN","g":[[0,3],[0,4],[1,2],[1,5],[2,1]]},{"t":"Pie in the sky","h":"Things in a pie","w":["APPLE","LEMON","BERRIES","CRUST"],"b":"PECAN","g":[[0,1],[0,4],[1,2],[2,2]]},{"t":"Thanks a bunch","h":"Things to be thankful for","w":["HOME","PEACE","NATURE","FRIENDS"],"b":"MUSIC","g":[[0,3],[1,0],[2,0],[2,4]]},{"t":"Rake it in","h":"Things in autumn","w":["BONFIRE","CONKERS","HARVEST","APPLES","GEESE"],"b":"ACORN","g":[[0,2],[0,6],[1,3],[2,3],[3,1]]}],"wkd":[{"t":"The big tangle","h":"Things in a kitchen","w":["WHISK","KNIFE","FRIDGE","TIMER","CUTLERY","TEAPOT"],"b":"PLATE","g":[[0,2],[1,3],[1,4],[3,0],[5,4]]},{"t":"Saturday night","h":"Things at a show","w":["USHER","DRUMS","SCRIPT","ACTOR","BALCONY","CLOWN"],"b":"MUSIC","g":[[0,0],[0,4],[2,1],[3,3],[4,2]]},{"t":"Long weekend","h":"Things in a city","w":["PARK","BAKERY","SQUARE","CINEMA","OFFICE","HOTEL"],"b":"SIREN","g":[[0,1],[0,3],[1,3],[3,0],[5,4]]},{"t":"Wild at heart","h":"Animals on safari","w":["PYTHON","OSTRICH","STORK","MEERKAT","ZEBRA","GAZELLE"],"b":"LION","g":[[0,1],[0,2],[1,3],[3,1],[4,0]]},{"t":"Under the sea","h":"Things in the ocean","w":["SQUID","SHRIMP","MARLIN","CORAL","CRAB","WRECK"],"b":"SHARK","g":[[0,1],[1,2],[1,4],[3,0],[5,2]]},{"t":"Good sports","h":"Sports","w":["POLO","BOXING","ROWING","SURFING","DARTS","ARCHERY"],"b":"GOLF","g":[[0,3],[1,2],[1,5],[2,0],[4,1]]},{"t":"Strike a chord","h":"Musical instruments","w":["FLUTE","FIDDLE","VIOLIN","PIANO","BANJO","MARACAS"],"b":"DRUM","g":[[0,0],[0,1],[2,0],[2,2],[3,2]]},{"t":"Eat your greens","h":"Vegetables","w":["LEEK","OLIVE","ONION","SPINACH","RADISH","SQUASH"],"b":"PEAS","g":[[0,0],[0,1],[1,0],[3,0],[3,6]]},{"t":"Bon voyage","h":"Things at an airport","w":["PILOT","SHOPS","SNACKS","RUNWAY","RADAR","BADGE"],"b":"PLANE","g":[[0,3],[1,4],[2,2],[3,3],[5,0]]},{"t":"Back to class","h":"Things at school","w":["LUNCH","SCIENCE","EXAMS","DESK","BOOKS","SPORTS"],"b":"CHALK","g":[[0,1],[0,3],[1,0],[2,1],[4,1]]},{"t":"Breakfast in bed","h":"Lazy morning things","w":["JUICE","CUDDLE","COFFEE","CARTOON","TRAY","BATH"],"b":"ROBE","g":[[0,0],[0,3],[0,4],[3,3],[4,3]]},{"t":"Whatever the weather","h":"Weather","w":["WINDY","SUNNY","TYPHOON","HEAT","GALE","BREEZE"],"b":"RAIN","g":[[0,0],[0,2],[2,3],[3,1],[5,0]]},{"t":"Taste the world","h":"Food from around the world","w":["SUSHI","GOULASH","WAFFLE","TAMALE","RAMEN","CREPE"],"b":"TACO","g":[[0,1],[0,3],[2,0],[2,5],[3,2]]},{"t":"Dress to impress","h":"Clothes","w":["HOODIE","GLOVES","BLOUSE","SWEATER","SCARF","PAJAMAS"],"b":"SHIRT","g":[[0,1],[1,3],[3,1],[3,3],[4,4]]}]}; // twelve daily puzzles for each world
const OWN = {"wool":[{"t":"Bundle up","h":"Things to wear in the cold","w":["HAT","CLOAK","WOOL"],"b":"COAT","g":[[0,0],[1,1],[1,4]]},{"t":"Hot stuff","h":"Things that warm you up","w":["COFFEE","VEST","BLANKET"],"b":"STOVE","g":[[0,0],[0,2],[1,0],[1,3],[2,3],[2,4]]},{"t":"Tails, you win","h":"Things with a tail","w":["COMET","MERMAID","PLANE"],"b":"COIN","g":[[0,2],[0,3],[0,4],[1,4],[2,0]]},{"t":"All legs, no walking","h":"Things with legs that stay put","w":["BENCH","JEANS","LADDER","TRIPOD"],"b":"TABLE","g":[[0,3],[0,4],[1,0],[1,2],[2,2],[2,5],[3,3]]},{"t":"Stick it out","h":"Things with a neck","w":["HUMAN","CAMEL","GIRAFFE","SWEATER"],"b":"SWAN","g":[[0,0],[0,2],[0,3],[1,0],[2,0],[2,1],[3,1]]},{"t":"Cracking up","h":"Things you can crack","w":["MIRROR","SCREEN","KNUCKLE","BACK"],"b":"SMILE","g":[[0,5],[1,1],[1,5],[3,1]]},{"t":"Tough on the outside","h":"Things with a shell","w":["CRAB","PRAWN","SHRIMP","OYSTER","TURTLE"],"b":"CLAM","g":[[0,1],[0,3],[1,0],[1,3],[3,1],[3,3],[4,1]]},{"t":"Join the dots","h":"Things with spots","w":["JAGUAR","CARDS","LEOPARD","DOMINO","MOTH"],"b":"TOAD","g":[[0,2],[0,4],[1,0],[1,3],[2,2],[2,3],[3,2]]},{"t":"Up without wings","h":"Things that fly without wings","w":["BALLOON","ARROW","SPARK","FEATHER","TIME"],"b":"KITE","g":[[0,2],[0,4],[1,1],[3,5],[4,2]]},{"t":"What a mess","h":"Things in a tangle","w":["WEB","CABLE","BRAID","HAIR","STRING","ROOTS"],"b":"LACES","g":[[0,2],[1,3],[2,1],[2,3],[4,1]]},{"t":"Second skin","h":"Things you wear every day","w":["PERFUME","BRACES","SHOES","LOTION"],"b":"SHIRT","g":[[0,5],[0,6],[1,0],[1,2],[1,3],[2,2],[3,3]]},{"t":"Off the hook","h":"Things you hang up","w":["BANNER","CALLER","PICTURE","SHIRT"],"b":"LEASH","g":[[0,2],[0,5],[1,0]]},{"t":"Spin a yarn","h":"Things in a fairy tale","w":["DRAGON","CROWN","FOREST","SLIPPER"],"b":"GIANT","g":[[0,0],[0,1],[0,4],[1,0],[2,4]]},{"t":"Cut it out","h":"Things you cut","w":["GLASS","STEAK","THREAD","FABRIC","PIZZA"],"b":"CAKE","g":[[0,2],[0,3],[1,1],[3,5],[4,2]]},{"t":"Loose ends","h":"Things that come undone","w":["BANDAGE","PARCEL","SCREW","CORSET","STITCH"],"b":"BELT","g":[[0,5],[1,2],[1,3],[2,4],[3,5]]},{"t":"Patch things up","h":"Things you mend","w":["HEART","BRIDGE","FRIEND","SLEEVE","SOCKS"],"b":"TIRE","g":[[0,1],[0,3],[0,4],[1,3],[4,2]]},{"t":"A stitch in time","h":"Things that need patience","w":["BAKING","SAVING","TRAFFIC","TODDLER","PUZZLE"],"b":"PAINT","g":[[0,2],[0,4],[1,2],[2,1],[2,3],[3,2],[4,2]]},{"t":"Warp speed","h":"Things that move fast","w":["LIGHT","CHEETAH","ROCKET","STORM","SOUND"],"b":"TRAIN","g":[[0,3],[0,4],[2,1],[3,4]]},{"t":"Hanging by a thread","h":"Things that dangle","w":["SWING","CHAIN","PENDANT","MONKEY","BELL"],"b":"KEYS","g":[[0,1],[0,2],[0,3],[1,1],[4,2]]},{"t":"All tied up","h":"Things with a knot","w":["TREE","TIE","SCOUT","STOMACH","BALLOON","PLANK"],"b":"ROPE","g":[[0,0],[2,1],[2,2],[4,6],[5,4]]},{"t":"Hold on tight","h":"Things you grip","w":["SPOON","SWORD","TROLLEY","RACKET","HAMMER"],"b":"ROPE","g":[[0,2],[0,4],[1,3],[2,0],[4,0]]},{"t":"Tangled up","h":"Things that get in a tangle","w":["ROPE","SPIDER","WIRES","TRAFFIC","BRANCH","YARN"],"b":"HOSE","g":[[0,0],[0,2],[2,0],[3,6],[5,0]]}],"wood":[{"t":"Branching out","h":"Things with branches","w":["FAMILY","MAPLE","ANTLER"],"b":"PINE","g":[[0,0],[0,2],[0,4],[2,2]],"k":[1]},{"t":"Stays on top","h":"Things that float","w":["LEMON","CANOE","ICEBERG"],"b":"BARGE","g":[[0,3],[1,0],[2,0]],"k":[0]},{"t":"Knock on it","h":"Things made of wood","w":["CHAIR","CABIN","PENCIL"],"b":"BENCH","g":[[0,0],[1,4]],"k":[0]},{"t":"Shore thing","h":"Things at the beach","w":["SANDAL","SEAGULL","BUCKET","KITE"],"b":"DUNE","g":[[0,4],[0,5],[2,3]],"k":[1,2]},{"t":"Happy campers","h":"Things to take camping","w":["PILLOW","WHISTLE","LIGHTER","BLANKET"],"b":"TARP","g":[[0,2],[0,5],[1,1],[3,0],[3,4]],"k":[1,2]},{"t":"Out on a limb","h":"Things you find in a tree","w":["MONKEY","ORANGE","LEOPARD","PEACH"],"b":"ACORN","g":[[0,1],[1,2],[2,3],[3,4]],"k":[0,1]},{"t":"Night shift","h":"Things that come out at night","w":["GECKO","BADGER","DREAMS","PLANETS","TEETH"],"b":"MOTH","g":[[0,2],[1,1],[1,2],[1,5],[3,5]],"k":[0,2]},{"t":"Tied up","h":"Things with a knot","w":["BALLOON","APRON","CARPET","THREAD","HAIR"],"b":"ROPE","g":[[0,4],[1,1],[1,2],[2,5]],"k":[0,2]},{"t":"All hands on deck","h":"Things on a ship","w":["HAMMOCK","ANCHOR","CARGO","SAILOR","PIRATE"],"b":"MAST","g":[[0,0],[0,4],[1,5],[3,2]],"k":[0,1]},{"t":"Gone fishing","h":"Things on a fishing trip","w":["SINKER","WADERS","STREAM","THERMOS","STOOL"],"b":"LAKE","g":[[0,0],[0,5],[1,0],[2,5]],"k":[1,2,3]},{"t":"Log in","h":"Things made of wood","w":["PENCIL","PADDLE","PALLET","BARREL"],"b":"TABLE","g":[[0,0],[0,5],[3,2]],"k":[1,2]},{"t":"Bark orders","h":"Dogs","w":["BULLDOG","POODLE","POINTER","WHIPPET"],"b":"HOUND","g":[[0,5],[0,6],[1,0],[2,4]],"k":[0,2]},{"t":"Turn over a new leaf","h":"Things with leaves","w":["GARDEN","PARSLEY","TEAPOT","TOBACCO"],"b":"TABLE","g":[[0,2],[1,0],[2,4]],"k":[0,1]},{"t":"Dam good work","h":"Builders in nature","w":["ROBIN","HORNET","OSPREY","SPARROW","CORAL"],"b":"WASP","g":[[0,0],[0,1],[0,4],[4,0]],"k":[2]},{"t":"Against the current","h":"Things in a fast river","w":["SALMON","SPRAY","RAPIDS","BRIDGE","GUIDE"],"b":"BEAR","g":[[0,1],[1,1],[2,4],[3,4]],"k":[1,2]},{"t":"Out of the woods","h":"Things a hiker carries","w":["POLES","STOVE","MATCHES","JACKET","WATER"],"b":"TORCH","g":[[0,2],[0,3],[1,1],[4,0]],"k":[0,2]},{"t":"Lumber along","h":"Slow movers","w":["TRAFFIC","TANKER","TODDLER","SLOTH","SLUG"],"b":"SNAIL","g":[[0,0],[0,6],[2,4],[4,3]],"k":[0,1]},{"t":"Nest egg","h":"Things a bird does or has","w":["GLIDE","PLUMAGE","FEATHER","CREST","ROOST"],"b":"CHIRP","g":[[0,0],[0,1],[0,4],[3,3]],"k":[2,3]},{"t":"Rough around the edges","h":"Things with a rough surface","w":["TONGUE","STUBBLE","LEATHER","CARPET","WICKER"],"b":"BARK","g":[[0,0],[0,4],[1,5],[3,0]],"k":[2,3]},{"t":"The whole tree","h":"Parts of a tree","w":["TWIGS","RINGS","BRANCH","CANOPY","CONE"],"b":"CROWN","g":[[0,3],[2,0],[2,4],[3,4]],"k":[0,1,2,3]},{"t":"Sleep like a log","h":"Things in a bedroom","w":["MIRROR","SLIPPER","CRADLE","CANDLE","TEDDY"],"b":"LAMP","g":[[0,5],[2,0],[2,3],[4,0]],"k":[1,2]},{"t":"Whittle by whittle","h":"Things that get smaller","w":["SNOWMAN","CRAYON","BATTERY","BUDGET","PUDDLE"],"b":"SOAP","g":[[0,6],[1,3],[2,2],[3,2]],"k":[0,1,2,3]}],"candy":[{"t":"Sweet tooth","h":"Things for dessert","w":["CUSTARD","CRUMBLE","BROWNIE"],"b":"CREAM","g":[[0,0],[0,1],[0,4],[0,6],[1,4],[2,2],[2,4]],"j":[[0,2],[1,5],[2,5]]},{"t":"Crunch time","h":"Crunchy things","w":["NACHOS","BISCUIT","PICKLE"],"b":"CHIPS","g":[[0,2],[0,4],[0,5],[1,0],[2,3],[2,5]],"j":[[0,0],[1,5],[2,0]]},{"t":"Pop quiz","h":"Things that pop","w":["ROCKS","BALLOON","BUTTON"],"b":"CORK","g":[[0,1],[1,0]],"j":[[0,3],[1,1],[2,1]]},{"t":"On a stick","h":"Things on a stick","w":["CARROT","CANDY","CHICKEN","SIGN"],"b":"CORN","g":[[0,0],[0,5],[1,2],[3,2]],"j":[[0,1],[1,3],[2,1],[2,4],[3,0]]},{"t":"Piece of cake","h":"Things that come in slices","w":["APPLE","BREAD","ORANGE","CHEESE"],"b":"PEACH","g":[[0,0],[0,4],[2,0]],"j":[[0,2],[1,0],[2,3],[3,0]]},{"t":"Can't let go","h":"Things that stick","w":["HONEY","BANDAGE","PLASTER","STICKER"],"b":"TAPE","g":[[0,0],[0,2],[1,5],[2,1],[2,4],[3,2]],"j":[[0,3],[1,0],[1,3],[2,2],[2,5],[3,4]]},{"t":"All bite, no bark","h":"Things with teeth","w":["ZIPPER","BEAVER","SHARK","WALRUS"],"b":"RAKE","g":[[0,0],[0,5],[3,0]],"j":[[0,1],[1,0],[1,3],[2,1],[3,1],[3,4]]},{"t":"Holes on purpose","h":"Things with holes","w":["SOCKET","SHOWER","SPONGE","FUNNEL"],"b":"FLUTE","g":[[0,0],[0,1],[2,3]],"j":[[0,3],[1,4],[2,4],[3,0],[3,4]]},{"t":"Take a bow","h":"Things with a bow","w":["ARCHER","SLIPPER","FIDDLE","TUXEDO","BONNET"],"b":"SHIP","g":[[0,5],[2,2],[3,0],[3,5]],"j":[[0,3],[1,0],[1,4],[2,4],[3,2],[4,3]]},{"t":"Layer upon layer","h":"Things with layers","w":["CABBAGE","MAKEUP","PAINT","PASTRY","PLYWOOD"],"b":"OGRE","g":[[0,2],[0,5],[1,5],[2,4],[4,3]],"k":[0],"j":[[0,0],[1,1],[2,1],[3,4],[4,1],[4,5]]},{"t":"Sugar rush","h":"Things a child asks for","w":["PARTY","PRESENT","CUDDLE","COOKIE"],"b":"STORY","g":[[0,0],[1,4],[2,0],[2,1]],"j":[[0,3],[1,5],[2,3],[3,2]]},{"t":"Icing on top","h":"Things that go on top","w":["GLAZE","SAUCE","CHIMNEY","CROWN"],"b":"ANGEL","g":[[0,3],[1,3],[2,3],[2,4],[3,3]],"j":[[0,1],[1,1],[2,1],[2,5],[3,1]]},{"t":"Soft centre","h":"Things that are soft","w":["BREAD","BUTTER","FLEECE","PILLOW"],"b":"TOFU","g":[[0,2],[3,0],[3,5]],"j":[[0,0],[0,3],[1,1],[2,0],[3,3]]},{"t":"In a jam","h":"Things that get stuck","w":["STAMP","TRAFFIC","FINGER","BONE"],"b":"SONG","g":[[0,1],[1,3],[2,2]],"j":[[0,2],[1,1],[1,5],[2,4],[3,0]]},{"t":"Tough cookie","h":"Things that are hard","w":["BRICK","WINTER","ENAMEL","PUZZLE","SHELL"],"b":"TILES","g":[[0,4],[1,0],[1,4],[2,5]],"k":[0],"j":[[0,1],[1,1],[2,1],[3,1],[4,0]]},{"t":"Cherry pick","h":"Red things","w":["LAVA","LADYBUG","BLOOD","LOBSTER","BRICK"],"b":"ROSE","g":[[0,0],[1,3],[1,4],[4,4]],"j":[[0,1],[1,1],[1,5],[2,3],[3,5],[4,1]]},{"t":"Sour grapes","h":"Things that make you pull a face","w":["COUGH","CAMERA","BABY","BILLS","STINK"],"b":"LEMON","g":[[0,0],[1,5],[3,2],[4,4]],"j":[[0,3],[1,2],[2,2],[3,0],[4,1]]},{"t":"Melting point","h":"Things that drip","w":["GUTTER","SHOWER","COFFEE","CANDLE","CAVE"],"b":"NOSE","g":[[0,2],[0,4],[1,3],[3,3]],"k":[3],"j":[[0,0],[1,1],[2,1],[3,1],[4,1]]},{"t":"Life is sweet","h":"Lucky things","w":["LADYBUG","BAMBOO","CHARM","CRICKET","SEVEN"],"b":"STAR","g":[[0,4],[0,6],[2,0],[4,2]],"j":[[0,0],[1,1],[2,2],[3,1],[3,4],[4,0]]},{"t":"Mixed bag","h":"Things in a purse","w":["GUM","PERFUME","WALLET","TICKET","COINS"],"b":"MINTS","g":[[0,2],[1,6],[2,0],[2,5]],"k":[3],"j":[[0,0],[1,3],[2,1],[3,2],[4,0],[4,3]]},{"t":"Wrapped with care","h":"Things you unwrap","w":["TURBAN","STRAW","SCARF","PARCEL","LOLLY"],"b":"TOWEL","g":[[0,4],[1,4],[2,1],[4,4]],"k":[0],"j":[[0,1],[1,1],[2,3],[3,4],[4,1]]},{"t":"Pick and mix","h":"Things you choose","w":["DRESS","WINNER","NUMBER","PARTNER","FLAVOR"],"b":"MENU","g":[[0,1],[1,0],[3,1],[4,4]],"k":[1],"j":[[0,2],[1,1],[2,0],[2,3],[3,4],[4,0]]}],"clay":[{"t":"In full bloom","h":"Flowers","w":["PETUNIA","THISTLE","CLOVER"],"b":"TULIP","g":[[0,1],[0,2],[0,4],[2,0],[2,2],[2,3]]},{"t":"Buzz off","h":"Things that buzz","w":["PHONE","SHAVER","FRIDGE"],"b":"DRONE","g":[[0,0],[0,1],[1,3],[2,4]]},{"t":"Watch it grow","h":"Things that grow","w":["FLOWER","CRYSTAL","CHILD"],"b":"HAIR","g":[[0,1],[0,3],[1,2],[2,4]]},{"t":"Dirty work","h":"Things a gardener uses","w":["GLOVES","LADDER","PLANTER","BUCKET"],"b":"SPADE","g":[[0,1],[0,3],[1,5],[2,4],[3,1],[3,3]]},{"t":"Down to earth","h":"Things you find underground","w":["SUBWAY","RABBIT","DIAMOND","GOLD"],"b":"WORM","g":[[0,2],[0,4],[0,5],[2,6]]},{"t":"Handle with care","h":"Things with handles","w":["BRUSH","PITCHER","TROLLEY","DRAWER"],"b":"CRATE","g":[[0,0],[0,1],[0,4],[2,3],[3,3]]},{"t":"Nobody sweeps these up","h":"Things you can break","w":["GLASS","SILENCE","PROMISE","WORDS"],"b":"NEWS","g":[[0,3],[1,6],[2,1]]},{"t":"Heads, no brains","h":"Things with a head","w":["LETTUCE","CABBAGE","HAMMER","SHOWER"],"b":"MATCH","g":[[0,6],[1,2],[2,0]]},{"t":"Never opens a door","h":"Things with keys or a key","w":["CHART","ORGAN","OPERA","FLORIDA","ALASKA"],"b":"PIANO","g":[[0,2],[0,3],[1,2],[2,2]]},{"t":"Fill it up","h":"Things you fill","w":["CRACK","CUSHION","PILLOW","BOTTLE","BELLY"],"b":"BATH","g":[[0,1],[0,3],[1,5],[2,2]],"j":[[1,3],[2,0],[4,0]]},{"t":"Mud on the tires","h":"Things in a garden shed","w":["BUCKET","TWINE","TROWEL","SPRAYER"],"b":"RAKE","g":[[0,0],[0,5],[1,1],[3,0],[3,4]]},{"t":"Going to seed","h":"Things that start small","w":["RUMOR","STORM","TADPOLE","KITTEN"],"b":"SPARK","g":[[0,2],[0,3],[1,1]]},{"t":"Pot luck","h":"Things made in a pot","w":["RISOTTO","CHOWDER","CURRY","GRAVY"],"b":"STEW","g":[[0,0],[0,6],[3,3]]},{"t":"Break new ground","h":"Things that dig","w":["MINER","BADGER","GOPHER","SHOVEL"],"b":"MOLE","g":[[0,4],[1,3],[2,3]]},{"t":"Rooted to the spot","h":"Things that never move","w":["PYRAMID","GRAVE","TOWER","HOUSE","BENCH"],"b":"POST","g":[[0,1],[0,2],[1,3],[3,0],[3,2],[4,2]],"k":[2]},{"t":"Bed of roses","h":"Things with thorns or spikes","w":["CACTUS","COLLAR","DRAGON","FORK","BERRY"],"b":"ROSE","g":[[0,2],[1,1],[1,5],[2,0]]},{"t":"Fresh as a daisy","h":"Things that smell good","w":["LAUNDRY","RAIN","ORANGE","BACON","SHAMPOO"],"b":"BREAD","g":[[0,0],[0,3],[0,5],[2,0]]},{"t":"Shape up","h":"Shapes","w":["OVAL","HEXAGON","SQUARE","STAR","PYRAMID"],"b":"HEART","g":[[0,0],[0,2],[2,4],[4,1]],"j":[[1,0],[2,0],[3,0],[4,5]]},{"t":"Worm your way in","h":"Things that crawl","w":["ROACH","EARWIG","SPIDER","VINE","BEETLE"],"b":"SNAIL","g":[[0,0],[0,2],[1,0],[2,1]]},{"t":"Cracked pots","h":"Things that crack","w":["VOICE","JOKES","SHELL","PLATE","WALNUT"],"b":"WHIP","g":[[0,0],[0,1],[2,3],[3,3]],"k":[1],"j":[[0,3],[1,2],[2,1],[4,0],[4,3]]},{"t":"Green fingers","h":"Green things","w":["MONEY","LETTUCE","PICKLE","LIZARD","GRASS"],"b":"LIME","g":[[0,4],[1,0],[1,4],[1,5],[3,3],[4,3]],"j":[[0,2],[1,1],[2,0],[3,1],[3,4],[4,0]]},{"t":"Hidden treasure","h":"Things found underground","w":["BUNKER","WATER","POTATO","COAL","FOSSIL"],"b":"BONES","g":[[0,1],[1,0],[1,2],[3,3]],"k":[0],"j":[[0,3],[1,3],[2,0],[3,0],[4,0],[4,3]]}],"ice":[{"t":"Snow day","h":"Things for a snowy day","w":["SCARF","SNOWMAN","BLANKET"],"b":"COAT","g":[[0,0],[0,4],[1,6],[2,0],[2,4]],"z":[[0,3],[1,3],[2,1],[2,5]]},{"t":"Chill out","h":"Things in the freezer","w":["WAFFLES","SPINACH","PASTRY"],"b":"FISH","g":[[0,1],[0,2],[1,1],[1,3]],"z":[[0,4],[1,5],[2,3],[2,5]]},{"t":"White out","h":"White things","w":["WEDDING","UNICORN","POLAR"],"b":"CLOUD","g":[[0,0],[0,5],[1,5]],"z":[[0,1],[2,3]]},{"t":"Slippery when wet","h":"Slippery things","w":["OCTOPUS","SALMON","MARBLE","JELLY"],"b":"SOAP","g":[[0,2],[0,4],[1,2],[1,3]],"z":[[0,1],[0,5],[1,5],[2,2],[3,0]]},{"t":"Let it slide","h":"Things that slide","w":["PENGUIN","SNAKE","HOCKEY","TODDLER"],"b":"SLED","g":[[0,5],[0,6],[1,3],[2,0],[3,0],[3,2]],"z":[[0,0],[0,3],[2,2],[2,5],[3,6]]},{"t":"Not sun-proof","h":"Things that melt","w":["CRAYON","PLASTIC","CHEESE","FUDGE"],"b":"FROST","g":[[0,0],[0,3],[1,3],[3,0],[3,3]],"z":[[0,5],[1,1],[1,5],[2,1],[3,2]]},{"t":"Up, down, repeat","h":"Things that go up and down","w":["STOCKS","PRICES","PLANES","WAVES"],"b":"KITE","g":[[0,5],[1,0],[3,2]],"z":[[0,2],[1,1],[2,1],[2,3],[3,0]]},{"t":"Always waving","h":"Things that wave","w":["QUEEN","PRINCE","SAILOR","MAYOR"],"b":"OCEAN","g":[[0,0],[1,2],[2,4]],"z":[[0,1],[1,0],[2,0],[3,2]]},{"t":"No legs, still running","h":"Things that run without legs","w":["SHOP","PROGRAM","BATTERY","RIVER","FENCE"],"b":"MOVIE","g":[[0,0],[0,3],[1,4],[4,3]],"z":[[0,1],[1,3],[2,0],[4,2]]},{"t":"To the point","h":"Things with a point","w":["ARROW","STORY","TRIDENT","PENCIL","KNIFE"],"b":"SPEAR","g":[[1,1],[2,2],[3,5],[4,0]],"z":[[0,4],[1,4],[2,3],[3,3],[4,3]],"s":1},{"t":"Frosty reception","h":"Things at a hotel","w":["TERRACE","GUEST","TOWEL","LOBBY"],"b":"ROBE","g":[[0,0],[0,6],[2,4]],"z":[[0,4],[1,1],[2,2],[3,4]]},{"t":"Break the ice","h":"Things you say or do at a party","w":["SHOUT","CHEERS","GAMES","SELFIE"],"b":"SMILE","g":[[0,1],[1,2],[2,0]],"z":[[0,3],[1,4],[2,1],[3,3]]},{"t":"Snowed under","h":"Things on an office desk","w":["MOUSE","FOLDER","PRINTER","TAPE"],"b":"LAMP","g":[[0,3],[1,5],[2,0]],"z":[[0,2],[1,0],[1,3],[2,3]]},{"t":"Cold feet","h":"Things on your feet","w":["SNEAKER","BLISTER","POLISH","PUMPS"],"b":"TOES","g":[[0,6],[1,2],[2,0]],"z":[[0,1],[0,4],[1,0],[2,5],[3,1]]},{"t":"Skating by","h":"Things that glide","w":["PENGUIN","PLANE","DRAWER","SKATER","YACHT"],"b":"SWAN","g":[[0,1],[0,6],[3,3],[4,2]],"j":[[0,4],[1,1],[2,2],[3,1],[4,0]],"z":[[0,3],[2,0]]},{"t":"Crystal clear","h":"See-through things","w":["GLASS","CRYSTAL","TEARS","WATER","WINDOW"],"b":"LENS","g":[[0,3],[1,2],[1,4],[3,0]],"z":[[0,0],[1,0],[4,1],[4,3]]},{"t":"Freeze frame","h":"Things that stand still","w":["GUARD","LIZARD","SOLDIER","STONE","PHOTO"],"b":"HERON","g":[[0,3],[0,4],[1,0],[3,1]],"z":[[0,1],[1,2],[4,0]]},{"t":"Tip of the iceberg","h":"Things you see only part of","w":["SUNRISE","ISLAND","VOLCANO","PLOT","TOOTH"],"b":"DIVER","g":[[0,2],[0,5],[1,5],[2,6]],"k":[1],"z":[[2,3],[3,0],[4,4]]},{"t":"Winter is coming","h":"Things you do before winter","w":["CLEAN","BAKE","GATHER","STORE","SWEEP"],"b":"RAKE","g":[[0,1],[0,2],[1,2],[2,2]],"z":[[0,4],[1,0],[2,0],[3,2],[4,1]]},{"t":"Chill factor","h":"Things that send shivers","w":["FEVER","SCREAM","SHOWER","THUNDER","BREEZE"],"b":"STORM","g":[[0,3],[1,4],[2,1],[3,4]],"k":[1],"z":[[1,1],[2,3],[3,3],[4,0]],"s":1},{"t":"Snowball effect","h":"Things that grow and grow","w":["FAMILY","LAUNDRY","CROWD","WEEDS","DEBT"],"b":"CITY","g":[[0,0],[0,1],[1,4],[2,3]],"z":[[0,2],[1,2],[2,2],[4,2]],"s":1},{"t":"Pure as snow","h":"White things","w":["COTTON","GHOST","TEETH","BRIDE","PEARL"],"b":"SALT","g":[[0,0],[0,2],[3,3],[4,4]],"k":[3],"j":[[0,4],[1,1],[3,1],[4,2]],"z":[[1,0],[3,0],[4,0]]}],"brass":[{"t":"All wound up","h":"Things that wind","w":["TRACK","RIVER","SPRING"],"b":"VINE","g":[[0,1],[0,3],[2,1]],"c":[[1,1,"EAI"],[1,2,"FKV"],[0,0,"STY"]]},{"t":"Give us a ring","h":"Things with a bell","w":["SLEIGH","PHONE","TOWER"],"b":"HOTEL","g":[[0,5],[2,2]],"c":[[0,2,"AOE"],[1,2,"UIO"],[1,3,"SNL"],[1,0,"HPG"]]},{"t":"Under pressure","h":"Things that steam","w":["TRAIN","RICE","SHOWER"],"b":"STEW","g":[[0,1],[2,3]],"c":[[1,3,"UIE"],[0,3,"EUI"],[1,2,"GCK"],[0,4,"BWN"]]},{"t":"Here they come","h":"Things that charge","w":["CAVALRY","BUFFALO","TABLET","KNIGHT"],"b":"RHINO","g":[[0,2],[0,3],[0,4],[2,5],[3,1],[3,3]],"c":[[1,0,"GYB"],[1,2,"LDF"],[3,2,"EOI"],[1,1,"IUA"],[3,4,"LHP"]]},{"t":"The missing link","h":"Things with a chain","w":["MAYOR","ANCHOR","GHOST","TOILET"],"b":"GATE","g":[[0,3],[2,4]],"c":[[1,3,"RPH"],[0,4,"GYR"],[0,1,"EAU"],[3,2,"EIO"],[1,2,"PCY"],[2,3,"WRS"]]},{"t":"Go on, press it","h":"Things with buttons","w":["JACKET","PANEL","SNOWMAN","RADIO"],"b":"COAT","g":[[0,0],[0,1],[1,2]],"c":[[2,2,"EAOI"],[0,4,"AUIE"],[3,2,"BTDH"],[0,2,"KDCL"],[2,3,"KNWL"],[2,0,"CRSG"],[0,5,"PNTS"]]},{"t":"Ready to bounce","h":"Things with springs","w":["PINBALL","HINGE","SWITCH","COUCH","DOOR"],"b":"SCALE","g":[[0,1],[0,3],[1,0]],"c":[[3,1,"EUAO"],[2,4,"GCTD"],[0,2,"HFDN"],[0,5,"FHDL"],[0,4,"OEIA"],[4,3,"GSRF"],[0,0,"WDPL"],[2,1,"YWBM"]]},{"t":"On a roll","h":"Things with wheels","w":["MOPED","TROLLEY","CHARIOT","CASINO","WAGON"],"b":"PLANE","g":[[0,1],[1,0],[4,2]],"c":[[2,2,"EAIU"],[1,1,"PRTS"],[3,4,"MLNF"],[2,0,"KGCP"],[0,3,"IEAU"],[0,4,"FLHD"],[1,6,"WPMY"],[4,0,"RWGL"]]},{"t":"Your turn","h":"Things you turn","w":["SCREW","PANCAKE","HANDLE","TABLE","VALVE","VOLUME"],"b":"LOCK","g":[[0,1],[0,3],[1,4]],"c":[[2,4,"KLGS"],[4,3,"HYMV"],[1,2,"BYWN"],[5,3,"OEAU"],[2,3,"LDHY"],[3,2,"KBSY"],[5,4,"SMHD"],[3,0,"LTWS"],[1,5,"NHKC"]]},{"t":"What makes them go","h":"Things with gears","w":["WATCH","TRUCK","SCOOTER","PRINTER","DIGGER","DRILL"],"b":"CRANE","g":[[0,2],[1,1]],"z":[[0,4],[1,2],[2,0]],"c":[[2,5,"UIEO"],[0,3,"YTCP"],[3,2,"UIOE"],[4,2,"PHGK"],[5,3,"BYWL"],[3,3,"CWNL"],[4,0,"MFYD"],[1,4,"PWHK"],[0,0,"PLHW"],[2,2,"IOEA"]]},{"t":"Well oiled","h":"Things you oil","w":["PISTON","ENGINE","BEARD","DECK"],"b":"BIKE","g":[[1,5],[2,4]],"c":[[0,5,"GNW"],[0,1,"UIO"],[0,3,"GTB"],[1,2,"DGR"],[2,3,"BRN"],[2,0,"GHB"]]},{"t":"Let off steam","h":"Things that let off steam","w":["SAUNA","VOLCANO","BOILER","KETTLE"],"b":"IRON","g":[[0,4],[1,2]],"c":[[2,4,"AIE"],[1,6,"UIO"],[3,2,"RTF"],[1,0,"TKV"],[0,0,"MSN"],[0,3,"DLN"],[2,2,"OEI"]]},{"t":"Wound tight","h":"Things on a wrist or ankle","w":["PULSE","BEADS","CORSAGE","CHARMS","WATCH"],"b":"BRACE","g":[[0,3],[1,2],[2,0]],"c":[[0,4,"OEUI"],[2,2,"BMFR"],[3,1,"BHDL"],[4,2,"CSTW"],[2,5,"PRCG"],[1,0,"PLBC"],[2,1,"UAEO"],[3,4,"HMTW"]]},{"t":"In the works","h":"Jobs","w":["SINGER","EDITOR","TEACHER","LAWYER","PLUMBER"],"b":"NURSE","g":[[0,5],[1,1],[2,2],[2,3],[3,0]],"c":[[0,4,"AIEO"],[1,3,"DTNP"],[0,1,"OIUE"],[0,2,"FLPN"],[4,2,"OUAE"],[4,3,"CWMG"],[4,4,"PBGD"],[1,4,"EOUA"]]},{"t":"Pull the lever","h":"Things you pull","w":["PRANK","TRIGGER","LEVER","MUSCLE","WEEDS"],"b":"CART","g":[[0,1],[1,3],[3,2]],"k":[2],"c":[[1,5,"OUEA"],[2,0,"FMSL"],[1,0,"FTBK"],[3,0,"BCWM"],[4,3,"TMDF"],[3,3,"RCDF"],[0,3,"FWDN"],[0,4,"PDKL"]]},{"t":"Under the hood","h":"Parts of a car","w":["BUMPER","BRAKE","GEARS","FILTER","WHEEL"],"b":"SEAT","g":[[0,4],[3,2]],"c":[[0,5,"NYRD"],[0,0,"WMBT"],[1,2,"EUAI"],[0,1,"OUAE"],[3,3,"STMW"],[1,3,"WFYK"],[4,0,"RGFW"],[2,0,"CSYG"],[3,1,"OUIE"]]},{"t":"Loud and clear","h":"Things that ring","w":["BIKE","WEDDING","CHIMES","SCHOOL","CRYSTAL"],"b":"EARS","g":[[1,2],[2,0]],"c":[[2,5,"LGCS"],[0,3,"IUEA"],[0,1,"OUEI"],[3,5,"YSLN"],[1,0,"LGWS"],[0,0,"FBSG"],[2,3,"BMGT"],[0,2,"PKWH"],[4,4,"GHTW"]]},{"t":"Bright spark","h":"Inventions","w":["ZIPPER","ROCKET","LASER","LENS","WHEEL"],"b":"PLOW","g":[[0,4],[2,0]],"z":[[0,1],[1,3],[2,1],[3,2],[4,1]],"c":[[0,5,"PSR"],[2,2,"YTS"],[0,2,"YPD"],[1,5,"CBT"],[0,0,"WZL"],[1,2,"RCF"],[4,0,"NDW"],[1,1,"IEO"]]},{"t":"Nuts and bolts","h":"Things in a toolbox","w":["LEVEL","FILE","PLIERS","HAMMER","WRENCH","TORCH"],"b":"NAILS","g":[[0,4],[3,0]],"c":[[0,3,"IAUE"],[2,4,"CRYP"],[4,4,"FBHC"],[1,1,"EIOU"],[3,2,"WYMB"],[0,2,"PRMV"],[2,5,"KNST"],[4,3,"YKNB"],[3,1,"UEIA"],[1,0,"KWFG"]]},{"t":"Machine age","h":"Machines at home","w":["BLENDER","FRIDGE","JUICER","MIXER","STEREO","SHAVER"],"b":"OVEN","g":[[0,5],[1,2]],"k":[0],"z":[[0,1],[1,4],[2,1],[4,1],[5,1]],"c":[[0,6,"BFR"],[0,4,"PDR"],[4,0,"GMS"],[1,0,"HGF"],[3,0,"YGM"],[5,3,"SVW"],[0,0,"RGB"],[2,3,"DFC"],[2,0,"YPJ"],[4,5,"IAO"],[3,2,"TWX"],[0,3,"GNF"],[5,2,"UOA"]]},{"t":"Full steam ahead","h":"Things on a railway","w":["BRIDGE","FREIGHT","STATION","COAL","CLOCK"],"b":"CARGO","g":[[1,6],[3,3]],"z":[[0,3],[1,5],[2,6],[4,4]],"c":[[0,2,"EIOA"],[3,0,"BCYL"],[2,5,"AUEO"],[2,2,"UEOA"],[1,0,"MCWF"],[0,1,"NFHR"],[0,4,"NGKS"],[2,0,"HPFS"]]},{"t":"Clockwork orange","h":"Things that keep time","w":["BELLS","SEASONS","DANCER","HEART","TIMER"],"b":"TIDES","g":[[0,1],[0,4]],"k":[1],"z":[[1,4],[2,3],[4,2]],"c":[[2,5,"HWR"],[1,2,"UAI"],[3,4,"NTL"],[1,5,"CGN"],[0,2,"GLF"],[2,0,"WDH"],[4,1,"UIE"],[3,0,"WHM"],[0,0,"NRB"]]}],"moon":[{"t":"Out of this world","h":"Things in space","w":["ORBIT","JUPITER","PLANET"],"b":"ALIEN","g":[[0,4],[1,2]]},{"t":"Bright ideas","h":"Things that glow","w":["PUMPKIN","PHONE","CANDLE"],"b":"HALO","g":[[0,3],[0,6]]},{"t":"Round and round","h":"Things that spin","w":["WHEELS","GLOBE","TORNADO"],"b":"BLADE","g":[[0,2],[1,2]]},{"t":"By the numbers","h":"Things with numbers on them","w":["MAILBOX","LOCKER","ROUTE","JERSEY"],"b":"TAXI","g":[[0,3],[0,4],[1,2],[1,5]]},{"t":"Blast off","h":"Things that take off","w":["THIEF","ROCKET","RUNNER","SEAGULL"],"b":"KITE","g":[[0,4],[1,0],[3,5]]},{"t":"No finger needed","h":"Things with a ring","w":["STUMP","TARGET","BINDER","COFFEE"],"b":"NOSE","g":[[0,1],[0,3],[1,4]]},{"t":"Wings, no beak","h":"Things with wings but no beak","w":["DRAGON","FAIRY","CHAIR","CASTLE"],"b":"HOTEL","g":[[0,1],[0,2],[0,3]]},{"t":"Eyes that can't see","h":"Things with an eye that can't see","w":["DICE","PEACOCK","SNOWMAN","BUTTON"],"b":"MASK","g":[[0,2],[1,4],[2,6]]},{"t":"Gone in a flash","h":"Things that come and go quickly","w":["SPLASH","SHIVER","SUMMER","COMET","WEEKEND"],"b":"DREAM","g":[[0,2],[0,4],[1,4],[2,2]]},{"t":"Over your head","h":"Things above your head","w":["ROOF","SHOWER","RAINBOW","CANOPY","CLOUD"],"b":"BIRDS","g":[[0,1],[1,3],[3,0],[3,4]],"z":[[1,4],[4,3]]},{"t":"Lost in space","h":"Things you lose","w":["MARBLES","EARRING","WEIGHT","VOICE"],"b":"GLOVE","g":[[0,2],[0,5],[1,4],[3,0]]},{"t":"Once in a blue moon","h":"Rare things","w":["ORCHID","MIRACLE","QUIET","GENIUS"],"b":"RELIC","g":[[0,0],[0,4],[1,6],[2,1]]},{"t":"Star power","h":"Famous people's things","w":["GOWN","MANSION","SHADES","CARPET"],"b":"AGENT","g":[[0,3],[1,3],[3,3]]},{"t":"Shoot for the stars","h":"Things you dream about","w":["TRAVEL","HOLIDAY","FLYING","MUSIC"],"b":"LOVE","g":[[0,2],[0,5],[1,3],[2,5],[3,2]]},{"t":"Dark side","h":"Things that come out at night","w":["BURGLAR","RACCOON","STARS","DREAMS","VAMPIRE"],"b":"LAMPS","g":[[0,5],[0,6],[1,4],[4,0]],"k":[3]},{"t":"Ground control","h":"Things with buttons","w":["PIANO","PANTS","KEYPAD","CAMERA","BLAZER"],"b":"COAT","g":[[0,0],[0,2],[0,3],[4,3]]},{"t":"One small step","h":"Things with steps","w":["SUBWAY","STADIUM","ROUTINE","PORCH","POOL"],"b":"DANCE","g":[[0,1],[1,1],[2,0],[3,0]]},{"t":"Light years","h":"Things that shine","w":["BEACON","DIAMOND","GOLD","FLOOR","TROPHY"],"b":"TORCH","g":[[0,2],[0,4],[1,6],[4,4]],"z":[[0,1],[3,0]]},{"t":"Over the moon","h":"Things that make you happy","w":["SUN","PRESENT","BEACH","HOLIDAY","FAMILY"],"b":"DANCE","g":[[0,0],[1,4],[2,4],[4,2]]},{"t":"Spaced out","h":"Things with gaps","w":["LADDER","GRATE","TRACKS","CRIB","COMB"],"b":"RAKE","g":[[0,2],[1,3],[2,3],[3,3]],"k":[0],"z":[[0,0],[1,0],[2,5],[3,2],[4,2]]},{"t":"Phone home","h":"Things you miss when you travel","w":["PILLOW","COOKING","KITCHEN","FRIENDS","BREAD"],"b":"PETS","g":[[0,2],[1,0],[1,3],[3,1],[3,5]],"z":[[0,5],[1,6],[2,4],[4,3]]},{"t":"To infinity","h":"Things that seem endless","w":["NUMBERS","CHORES","DESERT","STAIRS","SKY"],"b":"OCEAN","g":[[0,3],[0,5],[0,6],[2,5]],"z":[[0,2],[1,1],[2,0],[3,3],[4,1]],"s":1}]}; // worlds with their own ten puzzles
const W = [{"k":"wool","pc":"#D6C8B4","ec":"#617E7C","n":"Woolly Hollow","ink":"#5A2414","on":"#FFFFFF","tt":"#FFFFFF","ts":"#17474A","e":["#D6A561","#A8743C","#C99550"],"f":[["#8E2015","#E8503F","#FF9A86"],["#17474A","#2F8E90","#86D3CF"],["#5C2D7C","#9A5BC4","#D7A8F2"],["#9A5E0E","#EFA52B","#FFE09A"],["#234A7C","#3F7CC4","#A5CBF5"]],"dash":"3 4"},{"k":"wood","pc":"#D4BDA4","ec":"#A77C50","n":"Timber Bay","ink":"#4A2A12","on":"#FFFFFF","tt":"#FFFFFF","ts":"#4A2A12","e":["#C08E52","#7E5129","#5F3A1E"],"f":[["#174A35","#3F9A73","#8FD8B6"]],"dash":"1 0"},{"k":"candy","pc":"#D9CEC9","ec":"#BF9099","n":"Sugar Cliffs","ink":"#8A1846","on":"#FFFFFF","tt":"#8A1846","ts":"#D9F6FF","e":["#F2B3CB","#D987A8","#F7C9DA"],"f":[["#A81445","#F0406F","#FFFFFF"],["#1B6E8E","#35B2DA","#FFFFFF"],["#5530B0","#8A5BE8","#FFFFFF"]],"dash":"6 7"},{"k":"clay","pc":"#CBAC93","ec":"#858D51","n":"Clay Garden","ink":"#4E2114","on":"#FFFFFF","tt":"#20330D","ts":"#A9CC7E","e":["#C98D66","#8E4C2F","#6E3320"],"f":[["#1F5F86","#39A3DA","#BDEBFF"]],"dash":"10 12"},{"k":"ice","pc":"#D0D2D3","ec":"#839FAF","n":"Glimmer Glacier","ink":"#0E4268","on":"#FFFFFF","tt":"#0A3557","ts":"#D9F1FF","e":["#BCD9E8","#86B7D1","#A9D0E3"],"f":[["#0E5E92","#29A8EA","#E3F8FF"]],"dash":"2 9"},{"k":"brass","pc":"#4F6B60","ec":"#5B463A","n":"The Brassworks","ink":"#3A2414","on":"#3A2414","tt":"#FFE3A8","ts":"#1C1310","e":["#1E423D","#8A5A2A","#B97E40"],"f":[["#5A2E08","#FFB02E","#FFF0B8"],["#0F3A44","#7FD6DC","#EBFEFF"],["#4A1606","#E8743C","#FFD9BF"]],"dash":"14 5"},{"k":"moon","pc":"#797299","ec":"#4E4F77","n":"Moonrock Mile","ink":"#2B2160","on":"#FFFFFF","tt":"#FFFFFF","ts":"#1D1540","e":["#5E568C","#2A2350","#9188C8"],"f":[["#4B2FC0","#8FE3FF","#FFFFFF"]],"dash":"1 0"}];
const NODES = [[108,676],[212,664],[302,618],[262,550],[158,520],[84,456],[146,386],[256,362],[308,290],[210,232]], ISLES = [[105,668],[287,612],[105,482],[277,402],[118,312],[276,224],[140,146]], STAND = [[190,706],[222,634],[178,520],[204,436],[176,342],[206,254],[206,178]], COVER = {"wood":{"x":70.0,"y":493.12,"w":320.0,"h":350.62},"candy":{"x":0.0,"y":360.0,"w":280.62,"h":345.0},"clay":{"x":145.0,"y":309.38,"w":245.0,"h":219.38},"ice":{"x":0.0,"y":213.12,"w":243.75,"h":229.38},"brass":{"x":115.0,"y":135.0,"w":275.0,"h":218.75},"moon":{"x":0.0,"y":0.0,"w":390.0,"h":256.88}}, NP = ["M108 676C125.3 674.0 179.7 673.7 212 664","M212 664C244.3 654.3 293.7 637.0 302 618","M302 618C310.3 599.0 286.0 566.3 262 550","M262 550C238.0 533.7 187.7 535.7 158 520","M158 520C128.3 504.3 86.0 478.3 84 456","M84 456C82.0 433.7 117.3 401.7 146 386","M146 386C174.7 370.3 229.0 378.0 256 362","M256 362C283.0 346.0 315.7 311.7 308 290","M308 290C300.3 268.3 226.3 241.7 210 232"], IP = ["M170 702C215 690 275 675 285 652","M244 600C214 548 165 556 118 530","M162 500C220 500 262 485 275 456","M218 418C190 408 145 385 133 358","M150 333C175 310 270 300 277 278","M222 237C200 226 170 214 157 194"];
const COL = [["spool","Thread spool"],["teacosy","Cosy teapot"],["birdhouse","Birdhouse"],["boat","Toy boat"],["cupcake","Cupcake"],["lolly","Lollipop"],["cactus","Cactus"],["can","Watering can"],["globe","Snow globe"],["penguin","Pip the penguin"],["clock","Alarm clock"],["lantern","Lantern"],["rocket","Rocket"],["saturn","Tiny Saturn"],["cocoa","Mug of cocoa"],["candle","Candle"],["books","Stack of books"],["teddy","Teddy bear"],["gramo","Gramophone"],["golden","Golden yarn"],["shroom","Mushroom lamp"],["duck","Rubber duck"],["sunny","Sunflower"],["fish","Goldfish bowl"],["radio","Little radio"],["gnome","Garden gnome"],["snail","Button snail"],["robot","Tin robot"],["mitten","Cosy mitten"],["drum","Toy drum"],["gumball","Gumball machine"],["beehive","Beehive"],["igloo","Igloo"],["bell","Brass bell"],["ufo","Flying saucer"],["snowman","Snowman"],["heart","Box of chocolates"],["egg","Painted egg"],["castle","Sandcastle"],["pumpkin","Jack-o’-lantern"],["pie","Harvest pie"],["trophy","Weekend cup"]], SLOTS = [[65,248],[152,248],[238,248],[325,248],[65,352],[152,352],[238,352],[325,352],[65,456],[152,456],[238,456],[325,456],[58,529],[332,529]];
const HOP = 0.55, SKY = 'drop-shadow(0 4px 4px rgba(30,15,10,.4))', DARK = 'brightness(0) opacity(.38)';
const DAYS = [['button', '20', { coins: 20 }], ['hint', '1 hint', { hints: 1 }], ['button', '40', { coins: 40 }], ['check', '2 checks', { checks: 2 }], ['button', '60', { coins: 60 }], ['hint', '2 hints', { hints: 2 }], ['gift', 'Surprise collectible', {}]];
const GEO = { 3: [168, 118, 46, 50], 4: [146, 101, 46, 50], 5: [139, 81.5, 46, 50], 6: [135, 66, 44, 48] }; // words: first row, row step, tile, tile step
const MATES = { wool: 'Purl', wood: 'Chip', candy: 'Bonbon', clay: 'Fern', ice: 'Flurry', brass: 'Tock', moon: 'Nova' }; // the mascot of each world
const SAVE = 'purl-save-1';
const SHOP = { hint: { one: 'hint', many: 'hints', note: 'A hint fills in one right letter.', offers: [[1, 30], [3, 75]] }, check: { one: 'check', many: 'checks', note: 'A check shows which letters are wrong.', offers: [[1, 15], [3, 35]] } };
const NOTES = [{"w":0,"r":{},"t":"Who did it?","m":["WHO PULLED","THE FIRST","THREAD"],"s":["Who pulled","the first","thread?"],"k":{"A":"flower","D":"button","E":"bell","F":"fish","H":"cloud","I":"sun","L":"key","O":"mushroom","P":"bird","R":"spool","S":"diamond","T":"house","U":"leaf","W":"drop"},"g":"HTDLW","p":["spool","button"]},{"w":0,"r":{},"t":"Last night","m":["SOMEBODY","WAS HERE","LAST NIGHT"],"s":["Somebody","was here","last night."],"k":{"A":"house","B":"drop","D":"clover","E":"key","G":"mushroom","H":"flake","I":"bird","L":"spool","M":"bell","N":"leaf","O":"flower","R":"moon","S":"cloud","T":"fish","W":"heart","Y":"sun"},"g":"SAHY","p":["moon","cloud"]},{"w":0,"r":{},"t":"Crumbs","m":["THEY LEFT","A TRAIL OF","CRUMBS"],"s":["They left","a trail of","crumbs."],"k":{"A":"cloud","B":"clover","C":"mushroom","E":"sun","F":"button","H":"leaf","I":"key","L":"moon","M":"spool","O":"bird","R":"flake","S":"diamond","T":"fish","U":"house","Y":"flower"},"g":"TAFY","p":["cherry","leaf"]},{"w":0,"r":{},"t":"Mitten","m":["MY BEST","RED MITTEN","IS GONE"],"s":["My best","red mitten","is gone."],"k":{"B":"drop","D":"fish","E":"button","G":"spool","I":"diamond","M":"bird","N":"bell","O":"mushroom","R":"cloud","S":"leaf","T":"clover","Y":"flower"},"g":"TIMY","p":["heart","flake"]},{"w":0,"r":{},"t":"Little bows","m":["EVERY KNOT","WAS TIED","WITH A","TINY BOW"],"s":["Every knot","was tied","with a","tiny bow."],"k":{"A":"button","B":"bird","D":"mushroom","E":"flake","H":"bell","I":"clover","K":"fish","N":"sun","O":"key","R":"leaf","S":"drop","T":"house","V":"heart","W":"flower","Y":"cloud"},"g":"TIWV","p":["flower","clover"]},{"w":0,"r":{},"t":"Footprints","m":["SMALL","FOOTPRINTS","LEAD DOWN","TO THE","TREES"],"s":["Small footprints","lead down","to the trees."],"k":{"A":"flower","D":"moon","E":"flake","F":"mushroom","H":"button","I":"heart","L":"spool","M":"house","N":"drop","O":"key","P":"cherry","R":"diamond","S":"sun","T":"cloud","W":"bell"},"g":"TOLW","p":["mushroom","leaf"]},{"w":0,"r":{},"t":"Sawdust","m":["I FOUND","SAWDUST ON","MY WARM","BLANKET"],"s":["I found","sawdust on","my warm","blanket."],"k":{"A":"bird","B":"sun","D":"drop","E":"heart","F":"cherry","I":"leaf","K":"diamond","L":"key","M":"flake","N":"fish","O":"moon","R":"house","S":"button","T":"flower","U":"spool","W":"mushroom","Y":"cloud"},"g":"ANY","p":["sun","flower"]},{"w":0,"r":{},"t":"No saw here","m":["NOBODY IN","THE HOLLOW","OWNS A SAW"],"s":["Nobody in","the Hollow","owns a saw."],"k":{"A":"spool","B":"flake","D":"cloud","E":"button","H":"cherry","I":"drop","L":"bell","N":"heart","O":"clover","S":"bird","T":"house","W":"flower","Y":"leaf"},"g":"ONY","p":["house","bell"]},{"w":0,"r":{},"t":"I know it","m":["THE BOWS","ARE TIED","THE WAY","CHIP TIES","THEM"],"s":["The bows are","tied the way","Chip ties them."],"k":{"A":"cherry","B":"drop","C":"clover","D":"leaf","E":"cloud","H":"flower","I":"house","M":"key","O":"spool","P":"fish","R":"heart","S":"diamond","T":"button","W":"bird","Y":"bell"},"g":"THY","p":["bird","key"]},{"w":0,"r":{},"t":"Ask Chip","m":["TOMORROW","I WILL ASK","CHIP WHAT","HAPPENED"],"s":["Tomorrow I","will ask Chip","what happened."],"k":{"A":"bird","C":"diamond","D":"flake","E":"fish","H":"mushroom","I":"sun","K":"button","L":"house","M":"leaf","N":"heart","O":"key","P":"cloud","R":"cherry","S":"spool","T":"moon","W":"drop"},"g":"AHS","p":["fish","drop"]},{"w":1,"r":{"1":"E","2":"S"},"t":"Not me","m":["IT WAS NOT","ME BUT I","DID H1AR","A NOI2E"],"s":["It was not me","but I did hear","a noise."],"k":{"A":"flake","B":"heart","D":"house","E":"leaf","H":"key","I":"diamond","M":"flower","N":"moon","O":"spool","R":"cherry","S":"button","T":"clover","U":"mushroom","W":"bird","1":"leaf","2":"button"},"g":"IATW","p":["bell","cloud"]},{"w":1,"r":{"1":"D","2":"A"},"t":"Red yarn","m":["I FOUN1","RED Y2RN","ON MY SAW"],"s":["I found","red yarn","on my saw."],"k":{"A":"flower","D":"sun","E":"moon","F":"leaf","I":"mushroom","M":"flake","N":"bird","O":"drop","R":"house","S":"spool","U":"bell","W":"heart","Y":"button","1":"sun","2":"flower"},"g":"NADW","p":["spool","button"]},{"w":1,"r":{"1":"E","2":"S"},"t":"My bows","m":["I T1ACH","MY BOWS TO","ALL OF MY","FRIEND2"],"s":["I teach","my bows to all","of my friends."],"k":{"A":"sun","B":"leaf","C":"drop","D":"key","E":"spool","F":"mushroom","H":"moon","I":"button","L":"bell","M":"bird","N":"diamond","O":"clover","R":"heart","S":"cloud","T":"fish","W":"flake","Y":"cherry","1":"spool","2":"cloud"},"g":"OAFW","p":["flower","heart"]},{"w":1,"r":{"1":"M","2":"O","3":"E"},"t":"My ladder","m":["SO1EONE","BORR2WED","MY LITTL3","LADDER"],"s":["Someone","borrowed my","little ladder."],"k":{"A":"drop","B":"sun","D":"key","E":"leaf","I":"flake","L":"spool","M":"cloud","N":"bird","O":"cherry","R":"bell","S":"moon","T":"diamond","W":"fish","Y":"button","1":"cloud","2":"cherry","3":"leaf"},"g":"ODLY","p":["bird","clover"]},{"w":1,"r":{"1":"I","2":"T","3":"A"},"t":"Wet boots","m":["THE DOCK","WAS WET","W1TH 2INY","BOOT M3RKS"],"s":["The dock was","wet with tiny","boot marks."],"k":{"A":"cherry","B":"bird","C":"bell","D":"heart","E":"mushroom","H":"spool","I":"flower","K":"cloud","M":"clover","N":"fish","O":"key","R":"moon","S":"drop","T":"diamond","W":"sun","Y":"button","1":"flower","2":"diamond","3":"cherry"},"g":"TOWY","p":["drop","leaf"]},{"w":1,"r":{"1":"S","2":"F","3":"E"},"t":"A boat","m":["A 1MALL","BOAT LEFT","BE2ORE","SUNRIS3"],"s":["A small","boat left","before sunrise."],"k":{"A":"button","B":"leaf","E":"heart","F":"fish","I":"flower","L":"bell","M":"sun","N":"cherry","O":"house","R":"clover","S":"flake","T":"drop","U":"cloud","1":"flake","2":"fish","3":"heart"},"g":"ALSU","p":["fish","sun"]},{"w":1,"r":{"1":"I","2":"E","3":"Y"},"t":"Sticky rope","m":["THE ROPE","WAS ST1CKY","LIK2 S3RUP"],"s":["The rope","was sticky","like syrup."],"k":{"A":"heart","C":"drop","E":"key","H":"moon","I":"house","K":"flake","L":"clover","O":"fish","P":"mushroom","R":"flower","S":"cherry","T":"sun","U":"bell","W":"leaf","Y":"cloud","1":"house","2":"key","3":"cloud"},"g":"SIKW","p":["cherry","drop"]},{"w":1,"r":{"1":"R","2":"Y","3":"S","4":"E"},"t":"Pink sugar","m":["PINK SUGA1","ON EVER2","3TEP OF MY","LADD4R"],"s":["Pink sugar","on every step","of my ladder."],"k":{"A":"flake","D":"bird","E":"spool","F":"bell","G":"key","I":"cherry","K":"heart","L":"button","M":"clover","N":"leaf","O":"fish","P":"house","R":"diamond","S":"drop","T":"cloud","U":"sun","V":"moon","Y":"mushroom","1":"diamond","2":"mushroom","3":"drop","4":"spool"},"g":"RADV","p":["diamond","flower"]},{"w":1,"r":{"1":"T","2":"E","3":"A","4":"O"},"t":"A note","m":["IT LEF1 A","NOT2 TH3T","SAID S4RRY","CHIP"],"s":["It left a","note that said","sorry Chip."],"k":{"A":"flake","C":"bird","D":"moon","E":"flower","F":"spool","H":"clover","I":"leaf","L":"heart","N":"key","O":"house","P":"fish","R":"bell","S":"sun","T":"button","Y":"cherry","1":"button","2":"flower","3":"flake","4":"house"},"g":"TAIY","p":["key","heart"]},{"w":1,"r":{"1":"L","2":"A","3":"B","4":"L"},"t":"Ask Bonbon","m":["FOL1OW THE","SUG2R AND","ASK BON3ON","WHO SAI4ED"],"s":["Follow the","sugar and ask","Bonbon who","sailed."],"k":{"A":"key","B":"house","D":"cloud","E":"flake","F":"clover","G":"spool","H":"button","I":"diamond","K":"cherry","L":"moon","N":"drop","O":"mushroom","R":"bird","S":"leaf","T":"fish","U":"bell","W":"flower","1":"moon","2":"key","3":"house","4":"moon"},"g":"OALU","p":["moon","cherry"]}], TURN_AT = 5, NOTE_PAY = 40, NOTE_EXTRA = 15, SIGN = [['n-frame', 'n-hoop', 'n-'], ['k-plank', 'k-slice', 'k-']], REAL = (N, c) => N.r[c] || c, PIC = (i, j) => A[SIGN[NOTES[i].w][2] + NOTES[i].p[j]]; // the secret messages, the level that loosens the corner, and what a message pays
const EARLY_PAY = 10; // buttons for each bonus letter typed in before it has dropped in
const TIPS = {
  wool: { h: 'How to play', a: 'Every row is a word. The title is your clue.', b: 'Yarn joins every pair of matching letters.', c: 'Squares with a star spell the bonus word at the bottom. Solve it first to win a rosette and extra buttons.', go: 'Start' },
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
  track: 0, bufs: [],
  next() { this.track = 1 - this.track; try { localStorage.setItem('purl-tune-1', String(this.track)); } catch (e) { /* not kept */ } if (!this.on.music) this.flip('music'); if (!this.ctx) return; const old = this.loop; this.loop = null; this.asked = false; if (old) { this.band.gain.cancelScheduledValues(this.ctx.currentTime); this.band.gain.setTargetAtTime(0, this.ctx.currentTime, 0.08); setTimeout(() => { try { old.stop(); } catch (e) { /* already over */ } this.tune(); }, 350); } else this.tune(); },
  ready() { // browsers only allow sound after a first tap
    try { const d = JSON.parse(localStorage.getItem('purl-sound-1')); if (d) this.on = { music: d.music !== false, fx: d.fx !== false }; this.track = localStorage.getItem('purl-tune-1') === '1' ? 1 : 0; } catch (e) { /* defaults */ }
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
    if (this.asked) return; this.asked = true; const n = this.track;
    const get = this.bufs[n] ? Promise.resolve(this.bufs[n]) : fetch(TUNES[n][0]).then((r) => { if (!r.ok) throw new Error(r.status); return r.arrayBuffer(); }).then((b) => new Promise((yes, no) => this.ctx.decodeAudioData(b, yes, no)));
    get.then((buf) => {
      if (n !== this.track) return; this.bufs = []; this.bufs[n] = buf; // one tune in memory at a time
      const s = (this.loop = this.ctx.createBufferSource()); s.buffer = buf; s.loop = true; s.loopStart = 0.5; s.loopEnd = 0.5 + TUNES[n][1]; s.connect(this.band); s.start(0, 0.5); this.level();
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
  air(at, v, from, to, long) { // cloth moving through the air
    const c = this.ctx, t = c.currentTime + 0.005 + at; if (!this.hiss) { this.hiss = c.createBuffer(1, c.sampleRate, c.sampleRate); const d = this.hiss.getChannelData(0); for (let i = 0; i < d.length; i++) d[i] = Math.random() * 2 - 1; }
    const n = c.createBufferSource(), f = c.createBiquadFilter(), g = c.createGain(); n.buffer = this.hiss; f.type = 'bandpass'; f.Q.value = 0.9; f.frequency.setValueAtTime(from, t); f.frequency.exponentialRampToValueAtTime(to, t + long);
    g.gain.setValueAtTime(0.0001, t); g.gain.exponentialRampToValueAtTime(v, t + long * 0.4); g.gain.exponentialRampToValueAtTime(0.0001, t + long); n.connect(f); f.connect(g); g.connect(this.out); n.start(t); n.stop(t + long + 0.02);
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
      squeak: () => { this.knock(at, 0.16, 900, 1500, 0.09); this.knock(at + 0.12, 0.14, 1400, 820, 0.13); },
      pop: () => { this.knock(at, 0.26, 260, 700, 0.07); this.note(84, at + 0.05, 0.12, 0.3); },
      pour: () => [0, 1, 2, 3, 4].forEach((k) => this.knock(at + k * 0.09, 0.12, 420 + ((k * 170) % 400), 900 + ((k * 130) % 300), 0.06)),
      chirp: () => [0, 0.13, 0.3].forEach((d) => this.knock(at + d, 0.1, 1700, 2500, 0.07)),
      chime: () => [91, 88, 93, 96].forEach((m, k) => this.note(m, at + k * 0.09, 0.12, 1.1, 2)),
      ring: () => [0, 0.12, 0.24, 0.36].forEach((d, k) => this.note(k % 2 ? 91 : 88, at + d, 0.15, 0.7, 2)),
      whoosh: () => { this.knock(at, 0.22, 120, 700, 0.55); this.knock(at + 0.75, 0.16, 640, 130, 0.45); },
      boing: () => { this.knock(at, 0.26, 150, 420, 0.12); this.knock(at + 0.14, 0.18, 420, 190, 0.16); },
      thud: () => { this.knock(at, 0.4, 170, 70, 0.16); this.knock(at + 0.34, 0.28, 150, 70, 0.12); },
      beep: () => [79, 84, 79, 91].forEach((m, k) => this.note(m, at + k * 0.11, 0.13, 0.12, 1)),
      drum: () => [0, 0.14, 0.28, 0.36, 0.44].forEach((d, k) => this.knock(at + d, k === 4 ? 0.45 : 0.3, 210, 80, 0.14)),
      bees: () => [0, 0.08, 0.16, 0.24, 0.32, 0.4].forEach((d, k) => this.knock(at + d, 0.09, k % 2 ? 240 : 215, k % 2 ? 215 : 240, 0.1)),
      heart: () => [0, 0.2, 0.62, 0.82].forEach((d, k) => this.knock(at + d, k % 2 ? 0.26 : 0.36, 95, 55, 0.14)),
      spook: () => { this.note(67, at, 0.16, 0.7, 1); this.note(63, at + 0.22, 0.16, 0.7, 1); this.note(60, at + 0.44, 0.18, 1.2, 1); },
      quilt: () => { this.air(at, 0.2, 260, 1500, 0.95); this.air(at + 0.7, 0.2, 1700, 300, 1); this.knock(at + 1.6, 0.16, 170, 80, 0.16); },
      swish: () => { this.air(at, 0.2, 500, 2600, 0.42); this.knock(at + 0.36, 0.1, 210, 120, 0.09); },
      swash: () => this.air(at, 0.17, 2400, 420, 0.46),
      rip: () => { [0, 0.09, 0.17, 0.23].forEach((d, k) => this.knock(at + d, 0.2, 700 + k * 160, 260, 0.045)); this.air(at + 0.05, 0.1, 1800, 3400, 0.26); },
      shoot: () => { this.knock(at, 0.3, 180, 1500, 0.4); this.air(at, 0.32, 700, 5200, 0.6); [88, 84, 81, 76, 72].forEach((m, k) => this.note(m, at + 0.22 + k * 0.1, 0.12, 0.5, 2)); },
      rosette: () => { [72, 76, 79, 84].forEach((m, k) => this.note(m, at + k * 0.09, 0.2, 0.7)); [84, 88, 91].forEach((m) => this.note(m, at + 0.42, 0.13, 1.6, 2)); },
      hop: () => { this.knock(at, 0.3, 190, 430, 0.16); this.knock(at + 0.62, 0.3, 240, 110, 0.12); },
    })[name]();
  },
};
const TUNES = [['audio/lofi.mp3', 101.0526], ['audio/lofi2.mp3', 112.9412]]; // each tune and its length in seconds
// what each collectible does when it is tapped: how it moves, what is heard, and the colours it puffs out
const MOVES = {
  hop: [{ transform: 'none' }, { transform: 'scale(1.12,.84)', offset: 0.18 }, { transform: 'translateY(-24px) scale(.94,1.08)', offset: 0.45 }, { transform: 'scale(1.12,.86)', offset: 0.72 }, { transform: 'none' }],
  rock: [{ transform: 'none' }, { transform: 'rotate(-13deg)', offset: 0.2 }, { transform: 'rotate(11deg)', offset: 0.45 }, { transform: 'rotate(-7deg)', offset: 0.7 }, { transform: 'none' }],
  spin: [{ transform: 'none' }, { transform: 'scale(-1,1) translateY(-6px)', offset: 0.33 }, { transform: 'scale(1,1) translateY(-9px)', offset: 0.66 }, { transform: 'none' }],
  fly: [{ transform: 'none' }, { transform: 'translateY(5px) scale(1.06,.92)', offset: 0.15 }, { transform: 'translateY(-70px) rotate(5deg)', offset: 0.5 }, { transform: 'translateY(-58px) rotate(-4deg)', offset: 0.7 }, { transform: 'none' }],
  slide: [{ transform: 'none' }, { transform: 'translateX(-13px) rotate(-4deg)', offset: 0.3 }, { transform: 'translateX(13px) rotate(4deg)', offset: 0.65 }, { transform: 'none' }],
  swell: [{ transform: 'none' }, { transform: 'scale(1.16)', offset: 0.35 }, { transform: 'scale(.95)', offset: 0.65 }, { transform: 'none' }],
  buzz: [{ transform: 'none' }, ...[1, 2, 3, 4, 5, 6, 7].map((i) => ({ transform: `translate(${i % 2 ? 3 : -3}px, 0) rotate(${i % 2 ? 4 : -4}deg)` })), { transform: 'none' }] };
const ACT = {
  spool: ['spin', 'pop', ['#E8503F']], teacosy: ['rock', 'pour', ['#FFFFFF']], birdhouse: ['buzz', 'chirp', ['#FFD84A']], boat: ['rock', 'pour', ['#7CC8EE']], cupcake: ['swell', 'pop', ['#FF9CC2', '#FFE27A']], lolly: ['rock', 'pop', ['#FF6F92', '#6FCBFF']], cactus: ['swell', 'boing', ['#FF8BA8']], can: ['rock', 'pour', ['#7CC8EE', '#BDEBFF']],
  globe: ['rock', 'chime', ['#FFFFFF', '#DDF4FF']], penguin: ['slide', 'squeak', null], clock: ['buzz', 'ring', null], lantern: ['swell', 'dusk', ['#FFC93E']], rocket: ['fly', 'whoosh', ['#FF9A3E', '#FFE27A']], saturn: ['spin', 'chime', ['#B9A4F5']], cocoa: ['hop', 'pour', ['#FFFFFF']], candle: ['swell', 'dusk', ['#FFC93E']], books: ['hop', 'thud', null], teddy: ['hop', 'squeak', ['#FF8BA8']],
  gramo: ['rock', 'tune', ['#F2B632', '#FF8BA8']], golden: ['spin', 'chime', ['#FFD84A', '#FFF3B0']], shroom: ['swell', 'boing', ['#FFFFFF', '#FF8B7A']], duck: ['hop', 'squeak', ['#BDEBFF']], sunny: ['rock', 'chirp', ['#FFD84A']], fish: ['swell', 'pour', ['#BDEBFF']], radio: ['buzz', 'tune', ['#F2B632', '#7CC8EE']], gnome: ['hop', 'boing', null], snail: ['slide', 'pour', null], robot: ['buzz', 'beep', ['#9FF3FF']],
  mitten: ['rock', 'pop', ['#FFFFFF']], drum: ['buzz', 'drum', null], gumball: ['swell', 'pop', ['#FF6FA5', '#FFD23E', '#5BC8F2']], beehive: ['buzz', 'bees', ['#FFCF2E']], igloo: ['swell', 'chime', ['#FFFFFF']], bell: ['rock', 'ring', ['#FFD84A']], ufo: ['fly', 'whoosh', ['#FFE14A', '#FF7BC0', '#6FE8FF']], snowman: ['hop', 'chime', ['#FFFFFF']], heart: ['swell', 'heart', ['#FF6F92', '#FFB3C8']], egg: ['rock', 'chirp', ['#FF8FB4', '#8FD8D2']], castle: ['swell', 'pour', ['#EDC67F']], pumpkin: ['buzz', 'spook', ['#FFC928']], pie: ['swell', 'pop', ['#FFFFFF']], trophy: ['hop', 'win', ['#FFD84A', '#FF6F92', '#6FCBFF']] };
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
const DAILY_PAY = 50, KEPT = (p) => Math.max(1, 3 - (p.used || 0)), STAR_PAY = 60, NEW_STAR = 10, NEED = [20, 40]; // NEED: stars that open each world's two star levels (20 and 21)
const FINDS = [4, 9, 14, 19], find = (w, i) => (i < 2 ? w * 2 + i : 28 + w); // what waits at levels 5, 10 and 15; level 20 dresses up the mascot
const pageOf = (lv) => (lv > 19 ? lv - 20 : Math.floor(lv / 10)), sum = (a) => a.reduce((x, y) => x + y, 0);
const mirror = (d) => { let n = 0; return d.replace(/-?[\d.]+/g, (x) => (n++ % 2 ? x : (390 - x).toFixed(1).replace('.0', ''))); };
const WAY = [NODES, NODES.map(([x, y]) => [390 - x, y])], WAYP = [NP, NP.map(mirror)], BONUS = [[58, 572], [332, 572]]; // the second ten levels run along the same trail, the other way round
// events come round by the player's own calendar, so they need no connection: from and to are [month, day]
const SEASONS = [
  { id: 'a', w: 4, c: 35, from: [12, 20], to: [1, 2], n: 'Winter week' }, { id: 'b', w: 2, c: 36, from: [2, 8], to: [2, 16], n: 'Sweetheart week' }, { id: 'c', w: 3, c: 37, from: [3, 28], to: [4, 12], n: 'Spring week' },
  { id: 'd', w: 1, c: 38, from: [7, 1], to: [7, 14], n: 'Summer week' }, { id: 'e', w: 6, c: 39, from: [10, 22], to: [11, 1], n: 'Spooky week' }, { id: 'f', w: 0, c: 40, from: [11, 15], to: [11, 30], n: 'Harvest week' }];
const SEASON_PAY = 40, WEEKEND_PAY = 100, CUP = 41, CUPS = 4; // the weekend cup comes with the fourth big puzzle
const season = () => { // the season on right now: which, the year it began, and the days left with today
  const d = new Date(), md = (d.getMonth() + 1) * 100 + d.getDate(), x = SEASONS.find(({ from: [a, b], to: [e, f] }) => { const p = a * 100 + b, q = e * 100 + f; return p <= q ? md >= p && md <= q : md >= p || md <= q; });
  if (!x) return null; const over = x.to[0] < x.from[0], y = d.getFullYear() - (over && d.getMonth() + 1 <= x.to[0] ? 1 : 0), end = Math.round(Date.UTC(y + (over ? 1 : 0), x.to[0] - 1, x.to[1]) / 864e5);
  return { ...x, key: x.id + y, left: end - dayNo() + 1 };
};
const weekNo = (n) => Math.floor((n + 3) / 7), weekend = () => (dayWorld(dayNo()) > 4 ? { key: 'w' + weekNo(dayNo()), wk: weekNo(dayNo()), left: 7 - dayWorld(dayNo()) } : null);
const eventPuzzle = (d) => (d.t === 's' ? EVENTS['ev' + d.id[0]][d.i] : EVENTS.wkd[d.i % 14]);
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
const CHIP = [[121, 730], [326, 657], [20, 531], [310, 455], [40, 363], [304, 281], [68, 203]]; // a little tag under each world's name: how many levels are done
const spot = ([x, y], pg) => {
  if (x === BONUS[pg][0]) return [pg ? 246 : 12, y + 32]; // just under the star
  const solid = [...WAY[pg].map(([a, b]) => [a - 26, b - 26, 52, 56]), [BONUS[pg][0] - 34, BONUS[pg][1] - 34, 68, 76], ...[4, 9].map((i) => [WAY[pg][i][0] - 24 + (i === 4 ? -7 : pg ? -60 : 46), WAY[pg][i][1] - 24 + (i === 4 ? 50 : -48), 62, 66]), [x - 38, y - 70, 76, 90], [pg ? 276 : 0, 238, 114, 126], [0, 0, 390, 112], [0, 745, 390, 99]];
  const tries = [[x - 66, y - 122], [x - 176, y - 58], [x + 44, y - 58], [x + 44, y - 20], [x - 176, y - 20], [x - 160, y - 84], [x + 28, y - 84], [x - 66, y + 32], [x - 110, y - 126], [x - 20, y - 126], [x - 66, y + 44], [x - 130, y + 36], [x, y + 36], [x + 60, y - 40], [x - 192, y - 40], [x - 90, y - 138], [x - 40, y - 138], [x - 66, y - 118], [x + 50, y + 20], [x - 182, y + 20]].map(([a, b]) => [Math.max(12, Math.min(246, a)), b]);
  const hits = ([a, b]) => solid.reduce((n, [c, d, w, h]) => n + Math.max(0, Math.min(a + 134, c + w) - Math.max(a - 2, c)) * Math.max(0, Math.min(b + 54, d + h) - Math.max(b - 2, d)), 0);
  return tries.reduce((m, p) => (hits(p) < hits(m) ? p : m));
};
// ---- the quilt turned over: a soft, padded cloth pulled up by its corner and folded back on itself, drawn with the graphics chip.
// Whatever is on the screen (all but the header and the bottom buttons) is printed onto the cloth first, so nothing jumps.
const Quilt = {
  W: 390, H: 844, PAD: 15, D: [0.482, 0.876], NX: 52, NY: 112,
  bend() { // the side view of the fold: it rises softly, rolls over, and sinks under its own weight
    if (this.path) return; const n = 700, top = 14, P = (this.path = []); let x = 0, z = 0; this.per = n / top;
    const e = (a, b, v) => { const t = Math.min(1, Math.max(0, (v - a) / (b - a))); return t * t * (3 - 2 * t); };
    for (let i = 0; i <= n; i++) { const q = (i / n) * top, th = Math.PI * (1.09 * e(0, 4.7, q) - 0.09 * e(5.2, 10, q)); P.push(x, z); x += (Math.cos(th) * top) / n; z += (Math.sin(th) * top) / n; }
    const k = Math.round(5.2 * this.per); this.back = 5.2 + P[k * 2];
  },
  side(q) { if (q <= 0) return [q, 0]; const k = Math.min(699, q * this.per), i = Math.floor(k), f = k - i, P = this.path; if (k >= 699) return [P[1398] - (q - 699 / this.per), P[1399]]; return [P[i * 2] + (P[i * 2 + 2] - P[i * 2]) * f, P[i * 2 + 1] + (P[i * 2 + 3] - P[i * 2 + 1]) * f]; },
  print(sc) { // a picture of what is on the screen now
    const c = document.createElement('canvas'); c.width = 780; c.height = 1688; const g = c.getContext('2d'), o = sc.getBoundingClientRect(), u = o.width / 390; g.scale(2, 2);
    const walk = (n) => {
      if (n.nodeType === 3) { const t = n.data.trim(), p = n.parentElement; if (!t || p.namespaceURI !== 'http://www.w3.org/1999/xhtml') return; const s = getComputedStyle(p), q = document.createRange(); q.selectNode(n); const r = q.getBoundingClientRect(); g.font = `${s.fontWeight} ${s.fontSize} ${s.fontFamily}`; g.fillStyle = s.color; g.textAlign = 'center'; g.textBaseline = 'middle'; g.fillText(t, (r.left + r.width / 2 - o.left) / u, (r.top + r.height / 2 - o.top) / u + 1); return; }
      if (n.nodeType !== 1 || n.localName === 'canvas' || n.dataset.head || n.dataset.bubble) return;
      if (n.localName === 'path') { g.save(); const m = /translate\(\S+ (\S+)\)/.exec(n.getAttribute('transform') || ''); if (m) g.translate(0, +m[1]); g.globalAlpha = +(n.getAttribute('opacity') || 1); g.lineCap = g.lineJoin = 'round'; const p = new Path2D(n.getAttribute('d')), f = n.getAttribute('fill'), k = n.getAttribute('stroke'), w = +n.getAttribute('stroke-width'); if (f && f !== 'none') { g.fillStyle = f; g.fill(p); } if (k && k !== 'none' && w) { g.strokeStyle = k; g.lineWidth = w; g.stroke(p); } g.restore(); return; }
      if (n.localName === 'img') { const r = n.getBoundingClientRect(), s = getComputedStyle(n); if (!n.complete || !n.naturalWidth || !r.width) return; g.save(); g.globalAlpha = +s.opacity; if (s.filter.includes('drop-shadow')) { g.shadowColor = 'rgba(40,20,10,.42)'; g.shadowBlur = 8; g.shadowOffsetY = 7; } g.drawImage(n, (r.left - o.left) / u, (r.top - o.top) / u, r.width / u, r.height / u); g.restore(); return; }
      if (n.localName === 'span') { const y = getComputedStyle(n), w = parseFloat(y.borderTopWidth) || 0, clear = y.backgroundColor === 'rgba(0, 0, 0, 0)'; if (y.borderTopLeftRadius === '50%' && (w || !clear)) { const r = n.getBoundingClientRect(), R = r.width / u / 2; g.beginPath(); g.arc((r.left - o.left) / u + R, (r.top - o.top) / u + R, Math.max(0.1, R - w / 2), 0, 7); if (!clear) { g.fillStyle = y.backgroundColor; g.fill(); } if (w) { g.strokeStyle = y.borderTopColor; g.lineWidth = w; g.setLineDash(y.borderTopStyle === 'dashed' ? [w * 2, w * 2] : []); g.stroke(); g.setLineDash([]); } } }
      n.childNodes.forEach(walk);
    };
    sc.childNodes.forEach(walk); return c;
  },
  start(front) { // a sheet of cloth lying flat; null where the phone cannot draw it
    const c = document.createElement('canvas'); c.width = 780; c.height = 1688; c.dataset.turn = 1; c.style.cssText = 'position:absolute;left:0;top:0;width:390px;height:844px;pointer-events:none';
    const gl = c.getContext('webgl', { alpha: false, antialias: true, depth: true, preserveDrawingBuffer: true }); if (!gl) return null; this.bend();
    const V = `attribute vec3 p;attribute vec3 n;attribute vec2 m;varying vec3 N;varying vec2 M;varying float Z;void main(){N=n;M=m;Z=p.z;float k=1.+p.z/1500.;vec2 q=(p.xy-vec2(195.,422.))*k/vec2(195.,-422.);gl_Position=vec4(q,-p.z/400.,1.);}`;
    const F = `precision highp float;varying vec3 N;varying vec2 M;varying float Z;uniform sampler2D A,B;uniform float T,R0,K;uniform int mode;
const vec2 S=vec2(390.,844.);const float P=15.;const vec2 D=vec2(.482,.876);
float fold(float u){return T-.00022*u*u+7.*sin(u/58.+T/90.);}float ra(float u){return R0*(1.+.2*sin(u/83.+1.3+T/200.));}
float box(vec2 m){vec2 d=abs(m-S*.5)-S*.5-P;return max(d.x,d.y);}
void main(){vec2 q=M-S-P;float s=dot(q,D),u=dot(q,vec2(-D.y,D.x)),t=fold(u),x=s+t,R=ra(u);vec3 c;
if(mode==0){c=texture2D(A,M/S).rgb;float a=max(x-R*.75,0.);c*=1.-.5*exp(-a/(R*.55+4.))*smoothstep(0.,40.,T);gl_FragColor=vec4(c,1.);return;}
float e=-box(M);vec3 n=normalize(N);vec3 L=vec3(-.4,-.5,.768);
if(mode==1)c=texture2D(A,clamp(M/S,.002,.998)).rgb;
else{vec2 w=vec2(1.-M.x/S.x,M.y/S.y);c=texture2D(B,clamp(w,.002,.998)).rgb;c*=1.+.035*sin(M.x*2.1)*sin(M.y*2.1);}
float ed=1.-smoothstep(11.5,13.,e);if(ed>0.){vec3 b=vec3(.70,.30,.23);b*=.94+.06*sin((M.x+M.y)*1.9);float al=(abs(M.x-S.x*.5)-S.x*.5>abs(M.y-S.y*.5)-S.y*.5)?M.y:M.x;float st=smoothstep(.0,.1,.3-abs(fract(al/13.)-.5))*(1.-smoothstep(1.,1.9,abs(e-8.)));b=mix(b,vec3(.96,.90,.78),st);c=mix(c,b,ed);}
float d=dot(n,L)/L.z;float sh=.5+.5*clamp(d,-.3,1.16);sh+=.10*pow(1.-abs(n.z),2.);
if(mode==2)sh*=mix(.72,1.,smoothstep(0.,R*1.1,Z));
if(x<0.&&Z<R*.5&&mode==1){float l=K*R-x;vec2 m=M+(l-x)*D;float o=max(box(m-vec2(7.,10.)),0.);sh*=1.-.5*exp(-o/15.)*smoothstep(0.,60.,T);}
if(x>=0.&&mode==1)sh*=1.-.25*smoothstep(0.,R,x);
gl_FragColor=vec4(c*sh,1.);}`;
    const sh = (t, s) => { const x = gl.createShader(t); gl.shaderSource(x, s); gl.compileShader(x); return x; }, pr = gl.createProgram(); gl.attachShader(pr, sh(gl.VERTEX_SHADER, V)); gl.attachShader(pr, sh(gl.FRAGMENT_SHADER, F)); gl.linkProgram(pr); if (!gl.getProgramParameter(pr, gl.LINK_STATUS)) { console.error(gl.getProgramInfoLog(pr)); return null; } gl.useProgram(pr);
    const tex = (pic, k) => { const t = gl.createTexture(); gl.activeTexture(gl.TEXTURE0 + k); gl.bindTexture(gl.TEXTURE_2D, t); gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, pic); ['MIN_FILTER', 'MAG_FILTER'].forEach((f) => gl.texParameteri(gl.TEXTURE_2D, gl['TEXTURE_' + f], gl.LINEAR)); ['WRAP_S', 'WRAP_T'].forEach((f) => gl.texParameteri(gl.TEXTURE_2D, gl['TEXTURE_' + f], gl.CLAMP_TO_EDGE)); };
    const U = (n) => gl.getUniformLocation(pr, n), { NX, NY, PAD, D, W: w, H: h } = this, vb = gl.createBuffer(), ib = gl.createBuffer(), count = (NX + 1) * (NY + 1), idx = [], loc = ['p', 'n', 'm'].map((n) => gl.getAttribLocation(pr, n));
    for (let j = 0; j < NY; j++) for (let i = 0; i < NX; i++) { const a = j * (NX + 1) + i; idx.push(a, a + 1, a + NX + 1, a + 1, a + NX + 2, a + NX + 1); }
    gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER, ib); gl.bufferData(gl.ELEMENT_ARRAY_BUFFER, new Uint16Array(idx), gl.STATIC_DRAW); gl.bindBuffer(gl.ARRAY_BUFFER, vb); loc.forEach((l, i) => { gl.enableVertexAttribArray(l); gl.vertexAttribPointer(l, i < 2 ? 3 : 2, gl.FLOAT, false, 32, i * 12); });
    const spread = (i, n, s) => { const m = 5; return i < m ? -PAD + (PAD * i) / m : i > n - m ? s + (PAD * (i - n + m)) / m : (s * (i - m)) / (n - 2 * m); }, mx = [...Array(NX + 1)].map((_, i) => spread(i, NX, w)), my = [...Array(NY + 1)].map((_, i) => spread(i, NY, h)), mid = new Float32Array(count * 3), up = new Float32Array(count * 8), lo = new Float32Array(count * 8), flat = new Float32Array([0, 0, -30, 0, 0, 1, 0, 0, w, 0, -30, 0, 0, 1, w, 0, 0, h, -30, 0, 0, 1, 0, h, w, h, -30, 0, 0, 1, w, h]);
    for (let i = 0; i < 4; i++) { const k = 1 - 30 / 1500; flat[i * 8] = 195 + (flat[i * 8 + 6] - 195) / k; flat[i * 8 + 1] = 422 + (flat[i * 8 + 7] - 422) / k; }
    const ease = (a, b, v) => { const t = Math.min(1, Math.max(0, (v - a) / (b - a))); return t * t * (3 - 2 * t); }, me = this;
    const draw = (T) => {
      const R0 = 26 + 30 * ease(0, 330, T);
      for (let j = 0, o = 0; j <= NY; j++) for (let i = 0; i <= NX; i++, o += 3) {
        const X = mx[i], Y = my[j], a = X - w - PAD, b = Y - h - PAD, s = a * D[0] + b * D[1], u = -a * D[1] + b * D[0], l = s + T - 0.00022 * u * u + 7 * Math.sin(u / 58 + T / 90);
        if (l <= 0) { mid[o] = X; mid[o + 1] = Y; mid[o + 2] = 0; continue; }
        const R = R0 * (1 + 0.2 * Math.sin(u / 83 + 1.3 + T / 200)), [x, z] = me.side(l / R), g = R * x - l, far = ease(R * 2.5, R * 6, l), sway = 9 * far * Math.sin(u / 70 + l / 120 + T / 160);
        mid[o] = X + D[0] * g - D[1] * sway; mid[o + 1] = Y + D[1] * g + D[0] * sway; mid[o + 2] = Math.max(l > R * 3.4 ? 17 : 0, R * z * (1 - 0.35 * far)) + 7.5 * far * (1 + Math.sin(u / 31 + l / 85 + T / 210)) + 5 * far * Math.sin(u / 74 - l / 60);
      }
      for (let j = 0, k = 0; j <= NY; j++) for (let i = 0; i <= NX; i++, k++) {
        const at = (p, q) => (Math.min(NY, Math.max(0, q)) * (NX + 1) + Math.min(NX, Math.max(0, p))) * 3, a = at(i - 1, j), b = at(i + 1, j), c0 = at(i, j - 1), d = at(i, j + 1), x1 = mid[b] - mid[a], y1 = mid[b + 1] - mid[a + 1], z1 = mid[b + 2] - mid[a + 2], x2 = mid[d] - mid[c0], y2 = mid[d + 1] - mid[c0 + 1], z2 = mid[d + 2] - mid[c0 + 2];
        let nx = y1 * z2 - z1 * y2, ny = z1 * x2 - x1 * z2, nz = x1 * y2 - y1 * x2; const n = Math.hypot(nx, ny, nz) || 1; nx /= n; ny /= n; nz /= n;
        const X = mx[i], Y = my[j], ex = Math.min(X + PAD, w + PAD - X), ey = Math.min(Y + PAD, h + PAD - Y), e = Math.min(ex, ey), r = Math.min(1, e / 13), t = 7 * Math.sqrt(1 - (1 - r) * (1 - r)), tilt = (1 - r) * 0.8, tx = ex < ey ? (X < 195 ? -tilt : tilt) : 0, ty = ex < ey ? 0 : Y < 422 ? -tilt : tilt, o = k * 3, q = k * 8;
        // the rounded, stuffed edge leans outwards, whichever way the cloth is facing
        const lx = (tx * x1) / (Math.hypot(x1, y1, z1) || 1) + (ty * x2) / (Math.hypot(x2, y2, z2) || 1), ly = (tx * y1) / (Math.hypot(x1, y1, z1) || 1) + (ty * y2) / (Math.hypot(x2, y2, z2) || 1), lz = (tx * z1) / (Math.hypot(x1, y1, z1) || 1) + (ty * z2) / (Math.hypot(x2, y2, z2) || 1);
        up[q] = mid[o] + nx * t; up[q + 1] = mid[o + 1] + ny * t; up[q + 2] = mid[o + 2] + nz * t; up[q + 3] = nx + lx; up[q + 4] = ny + ly; up[q + 5] = nz + lz; lo[q] = mid[o] - nx * t; lo[q + 1] = mid[o + 1] - ny * t; lo[q + 2] = mid[o + 2] - nz * t; lo[q + 3] = lx - nx; lo[q + 4] = ly - ny; lo[q + 5] = lz - nz; up[q + 6] = lo[q + 6] = X; up[q + 7] = lo[q + 7] = Y;
        if (mid[o + 2] === 0 && Math.abs(nz) > 0.9999) { up[q] = X; up[q + 1] = Y; up[q + 2] = 0; lo[q + 2] = -14; } // lying flat it is exactly the picture that was there
      }
      gl.viewport(0, 0, 780, 1688); gl.enable(gl.DEPTH_TEST); gl.clear(gl.DEPTH_BUFFER_BIT | gl.COLOR_BUFFER_BIT); gl.uniform1f(U('T'), T); gl.uniform1f(U('R0'), R0); gl.uniform1f(U('K'), me.back);
      gl.uniform1i(U('mode'), 0); gl.uniform1i(U('A'), 1); gl.uniform1i(U('B'), 1); gl.bufferData(gl.ARRAY_BUFFER, flat, gl.DYNAMIC_DRAW); gl.drawArrays(gl.TRIANGLE_STRIP, 0, 4);
      [[1, up], [2, lo]].forEach(([m, v]) => { gl.uniform1i(U('mode'), m); gl.uniform1i(U('A'), 0); gl.uniform1i(U('B'), 2); gl.bufferData(gl.ARRAY_BUFFER, v, gl.DYNAMIC_DRAW); gl.drawElements(gl.TRIANGLES, idx.length, gl.UNSIGNED_SHORT, 0); });
    };
    tex(front, 0); tex(front, 1); tex(front, 2);
    return { el: c, draw, under: (p) => tex(p, 1), top: (p) => tex(p, 0), wrong: (p) => tex(p, 2), end: () => { c.remove(); const x = gl.getExtension('WEBGL_lose_context'); if (x) x.loseContext(); } };
  },
  LAST: 1090,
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
    const el = document.querySelector('[data-bubble]'), s = this.g(), quiet = this.moving || s.screen === 'map' ? this.moving || s.go || this.state.menu : s.screen !== 'play' || !s.p || s.p.won || this.state.shop;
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
    return SLOTS.map(([a, b], j) => ({ i: j + (this.state.room || 0) * 14, d: Math.hypot(a - x, b - 28 - y) })).filter(({ i }) => home || s.placed[i] === undefined).sort((p, q) => p.d - q.d)[0].i;
  }
  touch(c, i) { // a tap without dragging: picks a thing up, puts it down again, or sets what was picked up in the cubby tapped
    const k = this.g().pick; if (k !== null && k !== c && i !== undefined) this.settle(k, i); else if (c !== undefined && i !== undefined) this.act(c, i); else if (c !== undefined) this.up({ pick: k === c ? null : c });
  }
  act(c, i) { // a tap wakes a collectible: a small move, its own sound, and a puff of something
    const [how, noise, puff] = ACT[COL[c][0]], el = document.querySelector(`[data-slot="${i}"]`), pic = el && el.querySelector('img'), quiet = still();
    if (noise === 'tune') Sound.next(); else if (noise === 'dusk') { const [x, y] = SLOTS[i % 14]; this.setState({ dusk: this.state.dusk ? null : { x, y: y - 44, room: Math.floor(i / 14) } }); Sound.play('tap'); } else Sound.play(noise);
    if (!pic || !pic.animate || quiet) return;
    el.style.zIndex = 5; (this.turnsOn = (this.turnsOn || 0) + 1); const mine = this.turnsOn; pic.animate(MOVES[how], { duration: how === 'fly' ? 1300 : how === 'spin' ? 900 : 700, easing: 'ease-in-out' }).onfinish = () => { if (mine === this.turnsOn) el.style.zIndex = ''; };
    if (puff) puff.forEach((col, q) => [0, 1, 2].forEach((z) => {
      const b = document.createElement('i'), a = (q * 3 + z) * 2.4, far = 26 + ((q * 7 + z * 11) % 22), d = 5 + ((q + z) % 3) * 2; b.style.cssText = `position:absolute;left:${40 - d}px;top:${54 - d}px;width:${d * 2}px;height:${d * 2}px;border-radius:50%;pointer-events:none;background:radial-gradient(circle at 34% 28%,#fff 0 14%,${col} 62%);opacity:0`; el.appendChild(b);
      b.animate([{ transform: 'translate(0,0) scale(.3)', opacity: 0 }, { opacity: 0.95, offset: 0.25 }, { transform: `translate(${(Math.cos(a) * far).toFixed(0)}px, ${(Math.sin(a) * far * 0.6 - 34).toFixed(0)}px) scale(1)`, opacity: 0 }], { duration: 900 + z * 160, delay: z * 90, easing: 'ease-out' }).onfinish = () => b.remove();
    }));
  }
  pet() { Sound.play('squeak'); const el = document.querySelector('[data-pet] img'); if (el && el.animate && !still()) el.animate(MOVES.hop, { duration: 700, easing: 'ease-in-out' }); }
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
      const door = [...document.querySelectorAll('[data-door]')].find((d) => { const q = d.getBoundingClientRect(); return Math.hypot(q.left + q.width / 2 - x, q.top + q.height / 2 - y) < 40 * u; });
      if (v.type === 'pointerup' && door && +door.dataset.door < 3) { // dropped on an arrow: it goes through to that room
        const other = +door.dataset.door * 14, free = [...Array(14)].map((_, i) => i + other).find((i) => this.g().placed[i] === undefined);
        if (free !== undefined) { this.setState({ room: other / 14 }); return this.settle(c, free, null); }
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
    const scr = this.props.screen, w = Math.max(0, Math.min(6, (this.props.world || 3) - 1)), lv = Math.max(0, Math.min(21, (this.props.level || 7) - 1)), full = scr === 'homeFull', un = scr === 'unlock';
    let s = { screen: { travel: 'path', won: 'play', demo: 'play', fresh: 'play', worldMap: 'map', homeFull: 'home', unlock: 'map' }[scr] || scr, w, lv, prog: W.map((_, i) => (i < w || full ? 10 : i === w ? lv : 0)), open: W.map((_, i) => i <= w), notes: NOTES.map(() => 0), nheld: null, np: null, turned: 0, coins: 340, hints: 3, checks: 3,
      owned: COL.map((_, i) => i).filter((i) => (full ? i < 14 : i <= w * 2)), placed: full ? Object.fromEntries([8, 1, 12, 5, 3, 13, 9, 2, 10, 6, 4, 11, 0, 7].map((c, i) => [i, c])) : { 1: 0, 4: 3, 7: 2 }, day: 3, claimed: false, dayOn: '', on: today(), seen: [], held: null, go: null, pick: null, last: null, p: null, dp: null, dheld: null, streak: 0, best: 0, sday: 0, solved: [], rate: W.map(() => Array(22).fill(0)), spare: 1, saved: [], ev: {}, wk: [], eheld: null };
    if (s.screen === 'play') s.p = this.deal(s, scr === 'won' ? 'all' : scr === 'fresh' ? 'fresh' : 'mid');
    if (scr === 'won') s = { ...s, ...this.award(s, s.p) };
    if (scr === 'travel') { s.lv = 7; s.prog[w] = 7; s.go = still() ? null : { from: 6, to: 7, n: 1 }; }
    if (un) { s.prog[w] = 10; s.lv = 0; s.w = w + 1; s.go = still() ? null : { from: w, to: w + 1, n: 1 }; if (still()) s.open[w + 1] = true; }
    return s;
  }
  // ---- progress, kept in this browser. Only the real game saves: the boards that show one moment never do.
  real() { return (this.props.screen || 'map') === 'map'; }
  blank() { return { screen: 'map', w: 0, lv: 0, prog: W.map(() => 0), open: W.map((_, i) => i === 0), coins: 0, hints: 3, checks: 3, owned: [], placed: {}, day: 1, claimed: false, dayOn: '', on: today(), seen: [], held: null, go: null, pick: null, last: null, p: null, dp: null, dheld: null, streak: 0, best: 0, sday: 0, solved: [], rate: W.map(() => Array(22).fill(0)), spare: 1, saved: [], ev: {}, wk: [], eheld: null, notes: NOTES.map(() => 0), nheld: null, np: null, turned: 0 }; }
  load() {
    const s = this.blank(); let d = null;
    try { d = JSON.parse(localStorage.getItem(SAVE)); localStorage.setItem(SAVE + '-test', '1'); localStorage.removeItem(SAVE + '-test'); this.kept = true; } catch (e) { this.kept = false; }
    if (!d || d.v !== 1) return s;
    const int = (x, a, b, z) => (Number.isInteger(x) && x >= a && x <= b ? x : z), arr = (x) => (Array.isArray(x) ? x : []), txt = (x) => (typeof x === 'string' ? x : '');
    s.prog = s.prog.map((z, i) => int(arr(d.prog)[i], 0, 20, z)); s.open = s.open.map((z, i) => z || s.prog[i - 1] >= 10); for (let i = 1; i < 7; i++) s.open[i] = s.open[i] && s.open[i - 1]; // a world opens when the one before it is finished
    s.w = int(d.w, 0, 6, 0); s.rate = s.rate.map((z, w) => z.map((_, j) => { const x = int(arr(arr(d.rate)[w])[j], 0, 4, 0); return Math.max(d.rv === 2 || x < 2 ? x : x + 1, j < s.prog[w] ? 1 : 0); })); // a level finished before there were stars has its first one
    s.lv = int(d.lv, 0, 21, 0); if (!s.open[s.w]) { s.w = s.open.lastIndexOf(true); s.lv = s.prog[s.w]; } if (!this.can(s, s.w, s.lv)) s.lv = Math.min(s.prog[s.w], 19);
    s.spare = int(d.spare, 0, 1, 1); s.saved = arr(d.saved).filter((x) => Number.isInteger(x)).slice(-21); s.wk = [...new Set(arr(d.wk).filter((x) => Number.isInteger(x)))].slice(-200);
    if (d.ev && typeof d.ev === 'object') Object.entries(d.ev).forEach(([k, x]) => { if (/^[a-f]\d{4}$/.test(k) && int(x, 0, 5, -1) >= 0) s.ev[k] = x; });
    s.coins = int(d.coins, 0, 1e9, 0); s.hints = int(d.hints, 0, 999, 3); s.checks = int(d.checks, 0, 999, 3); s.owned = [...new Set(arr(d.owned).filter((c) => int(c, 0, COL.length - 1, -1) >= 0))];
    Object.entries(d.placed || {}).forEach(([k, c]) => { if (+k >= 0 && +k < 42 && SLOTS[k % 14] && s.owned.includes(c) && !Object.values(s.placed).includes(c)) s.placed[k] = c; });
    s.day = int(d.day, 1, 7, 1); s.claimed = d.claimed === true; s.dayOn = txt(d.dayOn); s.on = txt(d.on); s.seen = arr(d.seen).filter((x) => Number.isInteger(x));
    const h = d.held; if (h && int(h.w, 0, 6, -1) >= 0 && int(h.lv, 0, 21, -1) >= 0 && h.p && typeof h.p.val === 'object' && h.p.val && typeof h.p.fixed === 'object' && h.p.fixed) s.held = h;
    s.streak = int(d.streak, 0, 1e5, 0); s.best = Math.max(s.streak, int(d.best, 0, 1e5, 0)); s.sday = int(d.sday, 0, 1e6, 0); s.solved = arr(d.solved).filter((x) => Number.isInteger(x)).slice(-21);
    const q = d.dheld; if (q && Number.isInteger(q.n) && q.p && typeof q.p.val === 'object' && q.p.val && typeof q.p.fixed === 'object' && q.p.fixed) s.dheld = q;
    const e = d.eheld; if (e && typeof e.id === 'string' && Number.isInteger(e.i) && int(e.w, 0, 6, -1) >= 0 && s.open[e.w] !== undefined && e.p && typeof e.p.val === 'object' && e.p.val && typeof e.p.fixed === 'object' && e.p.fixed) s.eheld = e;
    s.turned = int(d.turned, 0, 2, 0); s.notes = s.notes.map((z, i) => int(arr(d.notes)[i], 0, 4, z)); const o = d.nheld; if (o && int(o.i, 0, NOTES.length - 1, -1) >= 0 && !s.notes[o.i] && o.val && typeof o.val === 'object' && o.fixed && typeof o.fixed === 'object') s.nheld = { i: o.i, val: Object.fromEntries(Object.entries(o.val).filter(([k, x]) => NOTES[o.i].k[k] && /^[A-Z]$/.test(x))), fixed: Object.fromEntries(Object.keys(o.fixed).filter((k) => NOTES[o.i].k[k] && o.val[k] === REAL(NOTES[o.i], k)).map((k) => [k, true])), used: int(o.used, 0, 99, 0), slip: o.slip === true, sel: txt(o.sel) };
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
  ehold(s) { return s.p && s.dp && s.dp.t ? (s.p.won ? null : { id: s.dp.id, i: s.dp.i, w: s.w, t: this.tag(s), p: this.bare(s.p) }) : s.eheld; } // and so does an event's
  dhold(s) { return s.p && s.dp && !s.dp.t ? (s.p.won ? null : { n: s.dp.n, w: s.w, t: this.tag(s), p: this.bare(s.p) }) : s.dheld; } // the daily puzzle is kept apart, so a half-finished level waits too
  dayW(n, s) { const h = s.dheld, open = this.opened(s); return s.dp && !s.dp.t && s.dp.n === n ? s.w : h && h.n === n && open[h.w] ? h.w : dayPlace(n, open); } // a puzzle already begun stays where it is, even if a world opens meanwhile
  leave(s) { return { held: this.hold(s), dheld: this.dhold(s), eheld: this.ehold(s), nheld: this.nhold(s), np: null, p: null, dp: null, w: s.dp ? s.dp.w : s.w, lv: s.dp ? s.dp.lv : s.lv }; } // off the board, and back to where the map was
  save(s) {
    if (!this.real()) return;
    const keep = { v: 1, rv: 2, held: this.hold(s), dheld: this.dhold(s), eheld: this.ehold(s), nheld: this.nhold(s) }; ['notes', 'turned', 'w', 'lv', 'prog', 'coins', 'hints', 'checks', 'owned', 'placed', 'day', 'claimed', 'dayOn', 'on', 'seen', 'streak', 'best', 'sday', 'solved', 'rate', 'spare', 'saved', 'ev', 'wk'].forEach((k) => { keep[k] = s[k]; }); if (s.dp) { keep.w = s.dp.w; keep.lv = s.dp.lv; } keep.open = this.opened(s);
    try { localStorage.setItem(SAVE, JSON.stringify(keep)); this.kept = true; } catch (e) { this.kept = false; }
  }
  tag(s) { const L = this.model(s).L; return [L.t, ...L.w, L.b, JSON.stringify([L.g, L.c, L.j, L.z])].join(' '); } // a saved puzzle only fits the words it was saved with
  shine(s, w) { return sum(s.rate[w].slice(0, 20)); } // the stars found on a world's twenty levels
  can(s, w, lv) { return lv < 20 ? lv <= s.prog[w] : this.shine(s, w) >= NEED[lv - 20]; }
  dressed(s, w) { return s.prog[w] > 19; }
  opened(s) { return s.open.map((o, i) => o || (!!s.go && i === s.w)); }
  g() { return this.state.g || (this.g0 && this.key === this.props.screen + '|' + this.props.world ? this.g0 : ((this.key = this.props.screen + '|' + this.props.world), (this.g0 = this.init()))); }
  up(x) { this.busy = Date.now() + 2500; if (!this.auto) this.touched = true; const g = { ...this.g(), ...x }; this.setState({ g }); this.save(g); }
  // ---- puzzle
  model(s) {
    const k = W[s.w].k, away = !!s.dp && !!s.dp.t, L = away ? eventPuzzle(s.dp) : s.dp ? dayPuzzle(s.dp.n, k) : OWN[k][s.lv], n = L.w.length, ws = [...L.w, L.b], id = (w, i) => w * 10 + i, up = {}, links = [], cog = {};
    const find = (a) => { while (up[a] !== a) a = up[a]; return a; };
    ws.forEach((t, w) => [...t].forEach((_, i) => { up[id(w, i)] = id(w, i); }));
    for (let w = 0; w < n - 1; w++) [...ws[w]].forEach((a, i) => [...ws[w + 1]].forEach((b, j) => { if (a === b) { links.push({ w, i, j, a: id(w, i), b: id(w + 1, j) }); up[find(id(w + 1, j))] = find(id(w, i)); } }));
    ws.forEach((t, w) => [...t].forEach((a, i) => { if (i && t[i - 1] === a) { links.push({ w, i: i - 1, j: i, a: id(w, i - 1), b: id(w, i), side: true }); up[find(id(w, i))] = find(id(w, i - 1)); } })); // the same letter twice in a row
    const hue = {}; let c = 0; links.forEach((k) => { const r = find(k.a); if (hue[r] === undefined) hue[r] = c++; });
    (L.c || []).forEach(([w, i, o]) => { cog[find(id(w, i))] = o; });
    const mate = {}, ice = {}; (L.j || []).forEach(([w, i]) => { mate[id(w, i)] = i + 1; mate[id(w, i + 1)] = i; }); (L.z || []).forEach(([w, i]) => { ice[id(w, i)] = true; });
    return { k, L, ws, n, cog, links, hue, mate, ice, seeds: !away && (k === 'clay' || !!L.s), rocky: !away && k === 'moon', root: (w, i) => find(id(w, i)) };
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
    if (!m.seeds) return m.n;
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
  clear(m, p, k) { const r = m.root(k.w, k.i); return !!p.val[r] && (k.side || !m.cog[r] || !(m.L.k || []).includes(k.w) || this.lock(m, p, k.w, k.i)); } // is this line out in the open?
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
    if (m.rocky && w !== m.n && !this.rocks(m).includes(ch)) return this.say('No ' + ch + ' floating here');
    this.set(w, i, ch);
  }
  rocks(m) { // Moonrock Mile: one rock for every letter that is not on the board from the start
    const out = new Set([...m.L.g, ...(m.L.z || [])].map(([w, i]) => m.ws[w][i])), a = [...new Set(m.L.w.join(''))].filter((c) => !out.has(c)).sort();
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
    const s = this.g(), m = this.model(s), title = m.L.t, o = s.p, r = m.root(w, i), cog = m.cog[r], p = { ...o, val: { ...o.val, [r]: ch }, fixed: { ...o.fixed }, bad: {}, msg: '', cog: cog && !free ? [w, i] : null, hist: [...o.hist.slice(-40), { val: o.val, fixed: o.fixed, sel: o.sel, early: o.early }] };
    more.forEach(([v, j, c]) => { p.val[m.root(v, j)] = c; if (free) p.fixed[m.root(v, j)] = true; });
    if (free) { p.fixed[r] = true; p.used++; }
    if (m.rocky && w !== m.n) m.L.w.forEach((t, v) => [...t].forEach((_, j) => { const z = m.root(v, j); if (z !== r && !p.fixed[z] && p.val[z] === ch) delete p.val[z]; })); // its rock leaves the square it was in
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
    if (m.rocky) { // a letter that has just been set for good leaves any square it was wrongly in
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
    if (early && !s.dp && this.sheet()) this.state.wait = true; // the rosette is on its way
    if (early) this.later(() => this.honour(this.first(s) ? p.early * EARLY_PAY : 0, title), 1000 * (at[m.n] + 0.35));
    if (free && !s.dp && KEPT(p) < KEPT(o)) this.lose(KEPT(p));
    if (this.main(m, p) && this.ok(m, p, m.n)) this.later(() => this.finish(false, m.L.t), 1000 * (1.4 + Math.max(0, ...Object.values(at))));
    this.up({ p, hints: s.hints - (free ? 1 : 0) });
  }
  first(s) { return !!s.dp || (s.lv < 20 ? s.lv >= s.prog[s.w] : !s.rate[s.w][s.lv]); } // full pay the first time only
  finish(skipped, title) {
    const s = this.g(); if (!s.p || s.p.won || s.screen !== 'play' || (title && this.model(s).L.t !== title)) return;
    Sound.play('win'); this.up(this.award(s, { ...s.p, won: true, skipped: !!skipped, fx: null })); this.burst(s.w, 195, 330, 30);
  }
  award(s, p) { // progress and prizes count the moment a level is finished
    if (s.dp) { // the daily puzzle: one more day in a row, and a gift on some of them
      if (s.dp.t) return this.prize(s, p);
      const n = s.dp.n, save = s.sday === n - 2 && s.spare > 0 && s.streak > 0, streak = s.sday === n - 1 || save ? s.streak + 1 : 1, gifts = GIFTS.filter(([d, c]) => streak >= d && !s.owned.includes(c)).map(([, c]) => c), earn = DAILY_PAY + (p.early || 0) * EARLY_PAY;
      return { streak, best: Math.max(s.best, streak), sday: n, spare: streak % 7 === 0 ? 1 : save ? 0 : s.spare, saved: save ? [...s.saved.slice(-20), n - 1] : s.saved, solved: [...s.solved.slice(-20), n], owned: [...s.owned, ...gifts], coins: s.coins + earn, dheld: null, p: { ...p, earn, got: gifts.length ? gifts[gifts.length - 1] : false } };
    }
    const first = this.first(s), at = FINDS.indexOf(s.lv), c = at > -1 && at < 3 ? find(s.w, at) : -1, got = first && c > -1 && !s.owned.includes(c) ? c : false, shone = KEPT(p) + (p.early ? 1 : 0), had = s.rate[s.w][s.lv], more = Math.max(0, shone - had);
    const earn = first ? (s.lv > 19 ? STAR_PAY : 35) + (p.early || 0) * EARLY_PAY : 5 + more * NEW_STAR;
    return { prog: s.prog.map((x, i) => (i === s.w && s.lv < 20 ? Math.max(x, s.lv + 1) : x)), rate: s.rate.map((a, i) => (i === s.w ? a.map((x, j) => (j === s.lv ? Math.max(x, shone) : x)) : a)), owned: got !== false ? [...s.owned, c] : s.owned, coins: s.coins + earn, held: null, p: { ...p, earn, got, shone, dress: first && s.lv === 19 } };
  }
  prize(s, p) { // an event puzzle is done
    const d = s.dp, sea = d.t === 's', done = sea ? Math.max(s.ev[d.id] || 0, d.i + 1) : 0, wk = sea ? s.wk : [...new Set([...s.wk, d.wk])], c = sea ? SEASONS.find((x) => x.id === d.id[0]).c : CUP, got = (sea ? done > 4 : wk.length >= CUPS) && !s.owned.includes(c) ? c : false, earn = (sea ? SEASON_PAY : WEEKEND_PAY) + (p.early || 0) * EARLY_PAY;
    return { ev: sea ? { ...s.ev, [d.id]: done } : s.ev, wk, owned: got !== false ? [...s.owned, c] : s.owned, coins: s.coins + earn, eheld: null, p: { ...p, earn, got } };
  }
  events() { // what is on today, and how far the player is
    const s = this.g(), a = season(), b = weekend(), out = []; if (!s.prog[0]) return out; // first things first
    if (a) { const n = Math.min(5, s.ev[a.key] || 0); out.push({ t: 's', id: a.key, i: n, w: a.w, c: a.c, name: a.n, left: a.left, done: n, of: 5, over: n > 4 }); }
    if (b) { const o = s.open.map((x, i) => (x ? i : -1)).filter((x) => x > -1), over = s.wk.includes(b.wk); out.push({ t: 'w', id: b.key, i: b.wk % 14, wk: b.wk, w: o[b.wk % o.length], c: CUP, name: 'Weekend puzzle', left: b.left, done: Math.min(CUPS, s.wk.length), of: CUPS, over }); }
    return out;
  }
  startEvent(t) { const s = this.g(), e = this.events().find((x) => x.t === t), h = s.eheld; if (e && !e.over && !s.dp) this.sweep('roll', h && h.id === e.id && h.i === e.i ? h.w : e.w, () => this.openEvent(t)); }
  openEvent(t) {
    const s = this.g(), e = this.events().find((x) => x.t === t); if (!e || e.over || s.dp) return;
    const h = s.eheld, on = h && h.id === e.id && h.i === e.i, x = { dp: { n: dayNo(), w: s.w, lv: s.lv, t, id: e.id, i: e.i, wk: e.wk }, w: on ? h.w : e.w, lv: 0, go: null }, s2 = { ...s, ...x }, m = this.model(s2), p = this.begin(s2, m, on && h.t === this.tag(s2) ? h.p : null);
    this.setState({ event: null }); this.up({ ...x, open: this.opened(s), screen: 'play', p });
    if (this.main(m, p) && this.ok(m, p, m.n)) this.later(() => this.finish(false, m.L.t), 700);
  }
  hint() {
    const s = this.g(), m = this.model(s), p = s.p; if (!s.hints) return this.setState({ shop: 'hint' });
    const good = ([w, i]) => p.val[m.root(w, i)] === m.ws[w][i], c = p.cog && !good(p.cog) ? p.cog : !good(p.sel) ? p.sel : this.wrong(m, p, p.sel[0]);
    if (c) this.fill(m, c, true);
  }
  fill(m, [w, i], free) { const j = m.mate[w * 10 + i]; this.set(w, i, m.ws[w][i], free, j === undefined ? [] : [[w, j, m.ws[w][j]]]); } // the right letter, and its stuck twin's
  buy(kind, n, cost) {
    const s = this.g(), k = kind + 's'; if (s.coins < cost || (s.screen === 'note' ? !s.np : s.screen !== 'play' || !s.p)) return;
    Sound.play('coin'); this.setState({ shop: null }); const q = s.screen === 'note' ? 'np' : 'p'; this.up({ coins: s.coins - cost, [k]: s[k] + n, [q]: { ...s[q], msg: n > 1 ? n + ' ' + k + ' added' : (kind === 'hint' ? 'Hint' : 'Check') + ' added, tap to use it' } });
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
  // ---- moving between places, and the big moments. All of it is drawn on a sheet above the game (#fx) that takes itself away again;
  // where there is no such sheet, or the player asked for less motion, the change simply happens.
  sheet() { if (typeof document === 'undefined' || this.calm || still()) return null; const f = document.getElementById('fx'); return f && f.animate && !document.hidden ? f : null; }
  bit(f, css, pic) { const e = document.createElement('div'); e.style.cssText = 'position:absolute;pointer-events:none;' + (pic ? `background:url(${pic}) center/contain no-repeat;` : '') + css; f.appendChild(e); return e; }
  sweep(kind, w, change, mark) {
    const f = this.sheet(); if (!f) return change(); if (this.moving) return;
    this.moving = true; f.style.pointerEvents = 'auto';
    const k = W[w].k, cloth = `background:${W[w].ec} url(${A['v-' + k]}) 0 0/390px 844px;`, sc = document.getElementById('scene'), box = this.bit(f, 'left:0;top:0;width:390px;height:844px;overflow:hidden'), all = [], go = (e, frames, ms, easing, delay = 0) => { const a = e.animate(frames, { duration: ms, easing, delay, fill: 'both' }); all.push(a); return a; };
    const [x, y] = ISLES[w], roll = kind === 'roll' || kind === 'back', d = kind === 'back' ? -1 : 1, IN = 'cubic-bezier(.45,.05,.35,1)', OUT = 'cubic-bezier(.6,0,.4,1)';
    const edge = (dir) => `<i style="position:absolute;top:-10px;${dir > 0 ? 'right:-26px' : 'left:-26px'};width:52px;height:864px;border-radius:26px;background:linear-gradient(90deg,rgba(20,10,20,.5),rgba(255,240,215,.34) 34%,rgba(255,240,215,.1) 55%,rgba(20,10,20,.55)),${W[w].ec} url(${A['v-' + k]}) -170px 0/390px 844px;box-shadow:0 0 26px rgba(15,8,20,.6)"></i>`; // the cloth still on its roll
    const halves = () => [-1, 1].map((h) => { const e = this.bit(box, `left:${h < 0 ? 0 : 195}px;top:0;width:195px;height:844px;background:${W[w].ec} url(${A['v-' + k]}) ${h < 0 ? 0 : -195}px 0/390px 844px;box-shadow:0 0 24px rgba(15,8,20,.55)`); return [e, h]; });
    let c1 = 470, hold = kind === 'back' ? 110 : 300, c2 = 480, cover = null, token = null;
    if (roll) { cover = this.bit(box, 'left:0;top:0;width:390px;height:844px;' + cloth); cover.innerHTML = edge(d); go(cover, [{ transform: `translateX(${-d * 424}px)` }, { transform: 'none' }], c1, IN); Sound.play('swish'); }
    else if (kind === 'dive') { c1 = 560; hold = 120; go(sc, [{ transformOrigin: `${x}px ${y}px`, transform: 'none' }, { transformOrigin: `${x}px ${y}px`, transform: 'scale(2.7)' }], c1, 'cubic-bezier(.55,0,.8,.5)'); cover = this.bit(box, 'left:0;top:0;width:390px;height:844px;' + cloth); go(cover, [{ clipPath: `circle(0px at ${x}px ${y}px)` }, { clipPath: `circle(860px at ${x}px ${y}px)` }], c1 - 150, 'cubic-bezier(.6,0,.75,.6)', 150); Sound.play('swish'); }
    else if (kind === 'fold') { c1 = 420; hold = 120; c2 = 620; halves().forEach(([e, h]) => go(e, [{ transform: `translateX(${h * 215}px)` }, { transform: 'none' }], c1, IN)); Sound.play('swish'); }
    else { hold = 130; cover = this.bit(box, 'left:0;top:0;width:390px;height:844px;box-shadow:0 0 30px rgba(15,8,20,.6);' + cloth); go(cover, [{ transform: 'translateY(-880px)' }, { transform: 'translateY(0)', offset: 0.78, easing: 'ease-out' }, { transform: 'translateY(-16px)', offset: 0.89, easing: 'ease-in' }, { transform: 'translateY(0)' }], (c1 = 560), 'cubic-bezier(.5,0,.8,.6)'); this.bit(cover, 'left:0;top:-40px;width:390px;height:41px;background:' + W[w].ec); Sound.play('swish'); }
    if (roll || kind === 'dive') { // something of that world rolls in with the cloth, wearing the number of the level
      token = this.bit(box, 'left:120px;top:330px;width:150px;height:150px'); const ball = this.bit(token, 'left:0;top:0;width:150px;height:150px;filter:drop-shadow(0 10px 9px rgba(15,8,20,.5))', A['z-' + k]);
      if (mark) { const n = this.bit(token, "left:39px;top:39px;width:72px;height:72px;border-radius:50%;background:#EFE2C8;outline:2px dashed #B8432F;outline-offset:-7px;box-shadow:inset 0 0 12px rgba(150,105,55,.4),0 3px 7px rgba(20,10,20,.5);color:#3D1F0E;font:800 35px/74px 'Baloo 2','Trebuchet MS',sans-serif;text-align:center"); n.textContent = mark; }
      if (roll) { go(token, [{ transform: `translateX(${-d * 400}px)` }, { transform: 'translateX(0)', offset: 0.72, easing: 'ease-out' }, { transform: 'translateX(0) scale(1.1,.92)', offset: 0.86 }, { transform: 'none' }], c1 + 120, 'cubic-bezier(.3,.3,.4,1)'); go(ball, [{ transform: `rotate(${-d * 330}deg)` }, { transform: 'none' }], c1 + 40, 'cubic-bezier(.3,.3,.4,1)'); }
      else go(token, [{ transform: `translate(${x - 195}px,${y - 405}px) scale(.1) rotate(-200deg)`, opacity: 0 }, { opacity: 1, offset: 0.3 }, { transform: 'none', opacity: 1 }], c1, 'cubic-bezier(.4,0,.4,1)');
    }
    setTimeout(() => {
      try { change(); } catch (e) { console.error(e); }
      const end = () => { all.forEach((a) => a.cancel()); box.remove(); f.style.pointerEvents = 'none'; this.moving = false; }, open = () => {
        Sound.play('swash');
        if (roll) { const e = cover; e.innerHTML = edge(-d); go(e, [{ transform: 'none' }, { transform: `translateX(${d * 424}px)` }], c2, OUT); go(token, [{ transform: 'none' }, { transform: `translateX(${d * 420}px) rotate(${d * 300}deg)` }], c2 - 40, 'cubic-bezier(.5,0,.6,.7)'); if (kind === 'roll') this.lay(); }
        else if (kind === 'dive') { cover.remove(); halves().forEach(([e, h]) => go(e, [{ transform: 'none' }, { transform: `translateX(${h * 225}px)` }], c2, OUT)); box.appendChild(token); go(token, [{ transform: 'none', opacity: 1 }, { transform: 'scale(2.6) rotate(120deg)', opacity: 0 }], c2 - 60, 'ease-in'); go(sc, [{ transformOrigin: '195px 420px', transform: 'scale(1.22)' }, { transformOrigin: '195px 420px', transform: 'none' }], c2 + 120, 'cubic-bezier(.2,.7,.3,1)'); }
        else if (kind === 'fold') { box.replaceChildren(); const e = this.bit(box, 'left:0;top:0;width:390px;height:844px;' + cloth); go(e, [{ clipPath: `circle(860px at ${x}px ${y}px)` }, { clipPath: `circle(0px at ${x}px ${y}px)` }], c2 - 60, 'cubic-bezier(.3,.5,.5,1)'); go(sc, [{ transformOrigin: `${x}px ${y}px`, transform: 'scale(2)' }, { transformOrigin: `${x}px ${y}px`, transform: 'none' }], c2, 'cubic-bezier(.25,.6,.3,1)'); }
        else go(cover, [{ transform: 'none' }, { transform: 'translateY(14px)', offset: 0.2, easing: 'cubic-bezier(.5,0,.8,.6)' }, { transform: 'translateY(-880px)' }], c2 + 40, 'ease-out');
        setTimeout(end, c2 + 130);
      };
      setTimeout(() => { try { open(); } catch (e) { console.error(e); end(); } }, hold);
    }, c1 + 30);
  }
  lay() { // the squares are set down one row after another
    document.querySelectorAll('#scene [data-cell]').forEach((e, i) => e.animate([{ scale: 0.3, translate: '0 -34px' }, { scale: 1.09, translate: '0 3px', offset: 0.7 }, { scale: 1, translate: '0 0' }], { duration: 380, delay: 90 + e.dataset.cell * 65 + (i % 7) * 22, easing: 'ease-out', fill: 'backwards' }));
  }
  slide(dx, dy, change) { // the next room, or the next stretch of the road, comes in beside this one
    const f = this.sheet(); if (!f) return change(); if (this.moving) return; this.moving = true; f.style.pointerEvents = 'auto';
    const sc = document.getElementById('scene'), old = sc.cloneNode(true), o = { duration: 520, easing: 'cubic-bezier(.45,.05,.25,1)', fill: 'both' }; old.removeAttribute('id'); old.className = 'held'; old.setAttribute('aria-hidden', 'true'); f.appendChild(old); Sound.play('swish'); change();
    const at = (n) => `translate(${dx * n}px, ${dy * n * 2.164}px)`, a = sc.animate([{ transform: at(390) }, { transform: 'none' }], o); old.animate([{ transform: 'none' }, { transform: at(-390) }], o);
    setTimeout(() => { a.cancel(); old.remove(); f.style.pointerEvents = 'none'; this.moving = false; }, 550);
  }
  burst(w, x, y, n) { // a handful of that world, thrown in the air
    const f = this.sheet(); if (!f) return;
    for (let i = 0; i < n; i++) {
      const z = 15 + ((i * 7) % 5) * 5, a = -Math.PI / 2 + (((i * 61) % 100) / 100 - 0.5) * 2.7, v = 150 + ((i * 37) % 100) * 1.9, X = Math.cos(a) * v, Y = Math.sin(a) * v, t = i % 3 ? A['z-' + W[w].k] : A['i-button'], turn = (i % 2 ? 1 : -1) * (200 + ((i * 53) % 300)), e = this.bit(f, `left:${x - z / 2}px;top:${y - z / 2}px;width:${z}px;height:${z}px`, t);
      e.animate([{ transform: 'scale(.2)', opacity: 0, easing: 'cubic-bezier(.1,.7,.5,1)' }, { opacity: 1, offset: 0.06 }, { transform: `translate(${X * 0.75}px,${Y}px) rotate(${turn * 0.5}deg)`, offset: 0.4, easing: 'cubic-bezier(.5,0,.9,.6)' }, { opacity: 1, offset: 0.82 }, { transform: `translate(${X * 1.25}px,${Y + 640}px) rotate(${turn}deg)`, opacity: 0 }], { duration: 1500 + ((i * 29) % 7) * 90, delay: (i % 6) * 22, fill: 'both' }).onfinish = () => e.remove();
    }
  }
  spotOf(sel) { const e = document.querySelector('#scene ' + sel), sc = document.getElementById('fx').getBoundingClientRect(), u = sc.width / 390, r = e && e.getBoundingClientRect(); return r && r.width ? [(r.left + r.width / 2 - sc.left) / u, (r.top + r.height / 2 - sc.top) / u] : null; }
  lose(i) { // a star comes off its stitches, swings up big, and is gone off the page
    const f = this.sheet(); if (!f) return; const [x, y] = this.spotOf(`[data-live="${i}"]`) || [170 + i * 22, 76], T = 1750, sc = document.getElementById('scene'), star = `url(${A['i-star']})`;
    const dim = this.bit(f, 'left:0;top:0;width:390px;height:844px;background:radial-gradient(circle at 50% 43%,rgba(20,12,28,.18),rgba(20,12,28,.62) 75%)'); dim.animate([{ opacity: 0 }, { opacity: 1, offset: 0.3 }, { opacity: 1, offset: 0.62 }, { opacity: 0 }], { duration: T, fill: 'both' }).onfinish = () => dim.remove();
    const e = this.bit(f, `left:${x - 90}px;top:${y - 90}px;width:180px;height:180px;filter:drop-shadow(0 9px 8px rgba(20,8,10,.5))`, A['i-star']), cx = 195 - x, cy = 360 - y, m = (a, b, s, q) => `translate(${a.toFixed(1)}px,${b.toFixed(1)}px) scale(${s}) rotate(${q}deg)`, S0 = 21 / 180;
    e.animate([{ transform: m(0, 0, S0, 0) }, { transform: m(-1, -1, S0 * 1.25, -24), offset: 0.05 }, { transform: m(1, 0, S0 * 1.3, 22), offset: 0.1 }, { transform: m(-1, 0, S0 * 1.4, -26), offset: 0.15 }, { transform: m(0, 5, S0 * 1.5, 0), offset: 0.2, easing: 'cubic-bezier(.2,.6,.3,1)' },
      { transform: m(cx, cy, 1.05, 350), offset: 0.44, easing: 'ease-out' }, { transform: m(cx, cy + 4, 1.12, 366), offset: 0.52, easing: 'ease-in' }, { transform: m(cx - 26, cy + 40, 0.92, 330), offset: 0.63, easing: 'cubic-bezier(.6,0,.9,.55)' }, { transform: m(cx + 330, cy - 560, 1.5, 1050) }], { duration: T, fill: 'both' }).onfinish = () => e.remove();
    Sound.play('rip'); Sound.play('shoot', 0, T * 0.00063);
    [0, 1, 2, 3].forEach((q) => { const a = q * 1.57 + 0.6, t = this.bit(f, `left:${x - 4}px;top:${y - 1}px;width:8px;height:2.5px;border-radius:2px;background:#B8432F`); t.animate([{ transform: `rotate(${a}rad) translateX(9px)`, opacity: 1 }, { transform: `translate(${(Math.cos(a) * 30).toFixed(0)}px,${(Math.sin(a) * 18 + 46).toFixed(0)}px) rotate(${a + 4}rad)`, opacity: 0 }], { duration: 760, delay: T * 0.14 + q * 45, easing: 'ease-in', fill: 'both' }).onfinish = () => t.remove(); }); // the threads that held it
    for (let q = 0; q < 14; q++) { // what it sheds on the way out
      const u = q / 14, px = 195 - 26 + 330 * u ** 1.7, py = 400 - 560 * u ** 1.7, z = 50 - q * 1.6, b = this.bit(f, `left:${px - z / 2}px;top:${py - z / 2}px;width:${z}px;height:${z}px`, A['i-star']), side = q % 2 ? 1 : -1;
      b.animate([{ transform: 'scale(.2)', opacity: 0 }, { transform: 'scale(1)', opacity: 1, offset: 0.1 }, { opacity: 0.95, offset: 0.55 }, { transform: `translate(${side * (14 + q * 3) - 20}px,${90 + (q % 4) * 34}px) scale(.45) rotate(${side * 260}deg)`, opacity: 0 }], { duration: 1050, delay: T * (0.66 + 0.3 * u ** 0.75), easing: 'ease-out', fill: 'both' }).onfinish = () => b.remove();
    }
    sc.animate([{ transform: 'none' }, { transform: 'translate(-5px,6px)' }, { transform: 'translate(4px,-3px)' }, { transform: 'translate(-2px,2px)' }, { transform: 'none' }], { duration: 320, delay: T * 0.68, easing: 'ease-out' }); // the kick as it goes
  }
  honour(pay, title) { // the bonus word came first: a rosette, and it is pinned beside the stars
    const s = this.g(), f = this.sheet(), off = () => { if (this.state.wait) this.setState({ wait: false }); }; if (!s.p || s.screen !== 'play' || !s.p.early || this.model(s).L.t !== title) return off(); Sound.play('rosette'); if (!f || s.p.won) return off();
    const to = [259, 77], T = 1900, dim = this.bit(f, 'left:0;top:0;width:390px;height:844px;background:radial-gradient(circle at 50% 40%,rgba(255,214,120,.34),rgba(30,16,24,.5) 70%)'); dim.animate([{ opacity: 0 }, { opacity: 1, offset: 0.25 }, { opacity: 1, offset: 0.68 }, { opacity: 0 }], { duration: T, fill: 'both' }).onfinish = () => dim.remove();
    const e = this.bit(f, 'left:105px;top:245px;width:180px;height:180px'), r = this.bit(e, 'left:0;top:0;width:180px;height:180px;filter:drop-shadow(0 9px 9px rgba(20,8,10,.5))', A['z-star']), m = (a, b, z, q) => `translate(${a}px,${b}px) scale(${z}) rotate(${q}deg)`, spot = (!s.dp && this.spotOf('[data-live="2"]')) || null; if (spot) { to[0] = spot[0] + 12; to[1] = spot[1]; }
    e.animate([{ transform: m(39 - 195, 540 - 335, 0.2, -90), opacity: 0 }, { opacity: 1, offset: 0.06 }, { transform: m(0, -10, 1.18, 372), offset: 0.36, easing: 'ease-in-out' }, { transform: m(0, 0, 1, 360), offset: 0.46 }, { transform: m(0, 0, 1.04, 360), offset: 0.7, easing: 'cubic-bezier(.6,0,.6,1)' }, { transform: m(to[0] - 195, to[1] - 335, s.dp ? 0 : 0.15, 720), opacity: 1 }], { duration: T, easing: 'cubic-bezier(.2,.6,.3,1)', fill: 'both' });
    if (pay) { const n = this.bit(f, "left:95px;top:436px;width:200px;height:52px;display:flex;align-items:center;justify-content:center;gap:6px;color:#FFF8EA;font:800 40px/52px 'Baloo 2','Trebuchet MS',sans-serif;text-shadow:0 2px 0 #7A2A14,0 4px 8px rgba(30,10,5,.7)"); n.textContent = '+' + pay; const c = this.bit(n, 'width:44px;height:44px', A['i-button']); c.style.position = 'relative'; n.animate([{ transform: 'scale(.3)', opacity: 0 }, { transform: 'scale(1.14)', opacity: 1, offset: 0.16 }, { transform: 'none', opacity: 1, offset: 0.24 }, { transform: 'none', opacity: 1, offset: 0.78 }, { transform: 'translateY(-26px)', opacity: 0 }], { duration: 1250, delay: 560, fill: 'both' }).onfinish = () => n.remove(); }
    this.later(() => this.burst(s.w, 195, 335, 18), T * 0.34); setTimeout(() => { e.remove(); off(); }, T);
  }
  // ---- the back of the quilt: secret messages. Every sewn symbol stands for one letter, the same all through a message
  nhold(s) { return s.np && !s.np.won ? { i: s.np.i, val: s.np.val, fixed: s.np.fixed, used: s.np.used, slip: s.np.slip, sel: s.np.sel } : s.nheld; }
  behind(s) { return s.prog[0] >= TURN_AT; } // whether the corner has come loose yet
  second(s) { return s.prog[1] >= TURN_AT && s.notes.slice(0, 10).every(Boolean); } // Timber Bay's messages: Purl has asked, and Chip's corner is loose too
  sides(s) { return this.second(s) ? 2 : 1; } // how many worlds can be read on the back
  nextNote(s, w = 0) { return s.notes.findIndex((x, i) => !x && NOTES[i].w === w); }
  turnOver(to) {
    if (this.moving) return; const f = this.sheet(), change = () => { const s = this.g(); this.setState({ menu: null, event: null }); this.up({ ...this.leave(s), screen: to, turned: this.sides(s), go: null, open: this.opened(s) }); }, sc = typeof document === 'undefined' ? null : document.getElementById('scene');
    if (!f) return change(); let q = null, now = null; try { now = Quilt.print(sc); q = Quilt.start(now); if (q) q.draw(0); } catch (e) { console.error(e); q = null; } if (!q) return this.sweep('drop', 0, change);
    this.moving = true; f.style.pointerEvents = 'auto'; const wool = new Image(); wool.src = A.under; const put = () => { const h = sc.querySelector('[data-head]'); h.parentElement.insertBefore(q.el, h); }, back = to === 'map', T = 1900, over = () => { q.end(); f.style.pointerEvents = 'none'; this.moving = false; };
    put(); change(); Promise.resolve().then(put); let n = 0;
    const go = () => {
      if ([wool, ...sc.querySelectorAll('img')].some((i) => !i.complete) && n++ < 30) return setTimeout(go, 16);
      try { const then = Quilt.print(sc); if (back) { q.top(then); q.under(now); } else { q.under(then); } q.wrong(wool); } catch (e) { console.error(e); return over(); }
      Sound.play('quilt'); let t0 = 0, last = 0; const step = (t) => { if (!q.el.isConnected) return over(); if (!t0) t0 = last = t; if (t - last > 90) t0 += t - last - 30; last = t; const u = Math.min(1, (t - t0) / T), e = u < 0.5 ? 4 * u * u * u * 0.6 + 1.6 * u * u * 0.5 : 0, w = u * u * (3 - 2 * u), y = 0.5 * w + 0.5 * u * u * (u < 1 ? 1 : 1) + e * 0; q.draw(Quilt.LAST * (back ? 1 - y : y)); if (u < 1) requestAnimationFrame(step); else over(); }; requestAnimationFrame(step);
    }; setTimeout(go, 0);
  }
  nlock(p) { const N = NOTES[p.i], on = { ...p.fixed }; [...N.g].forEach((c) => { on[c] = true; }); N.m.join(' ').split(' ').forEach((w) => { if ([...w].every((c) => on[c] || p.val[c] === REAL(N, c))) [...w].forEach((c) => { on[c] = true; }); }); return on; } // a whole word that is right stays
  nopen(p) { const on = this.nlock(p); return [...NOTES[p.i].m.join('')].filter((c) => c !== ' ' && !on[c]); } // squares still to solve, in reading order
  readNote(i) { this.sweep('roll', 0, () => this.openNote(i), i + 1); }
  openNote(i) {
    const s = this.g(), N = NOTES[i], h = s.nheld, p = { i, val: {}, fixed: {}, used: 0, slip: false, sel: '', hist: [], bad: {}, msg: '', won: false, fx: { n: 0, hop: {}, pop: '' } }; if (!N) return;
    [...N.g].forEach((c) => { p.val[c] = c; }); if (s.notes[i]) Object.assign(p, { won: true, seen: true, shone: s.notes[i] }); else if (h && h.i === i) Object.assign(p, { val: { ...h.val, ...p.val }, fixed: h.fixed, used: h.used, slip: h.slip });
    const left = this.nopen(p); p.sel = h && h.i === i && left.includes(h.sel) ? h.sel : [...left].filter((c) => !p.val[c]).sort((a, b) => left.filter((x) => x === b).length - left.filter((x) => x === a).length)[0] || left[0] || N.g[0]; this.up({ ...this.leave(s), np: p, screen: 'note', go: null }); if (!p.won && !left.length) this.later(() => this.endNote(i), 700);
  }
  nput(ch, free) { // the letter goes under every one of the same symbol at once
    const s = this.g(), p = s.np; if (!p || p.won) return; const N = NOTES[p.i], on = this.nlock(p), sel = p.sel; if (on[sel] || on[ch] && !free && !N.r[sel] || p.val[sel] === ch && !free) return Sound.play('no');
    const val = { ...p.val }, was = N.r[sel] ? '' : Object.keys(val).find((k) => val[k] === ch && !N.r[k]); let slip = p.slip || (val[sel] !== undefined && !free); if (was) { delete val[was]; } val[sel] = ch;
    const q = { ...p, val, slip, bad: {}, msg: '', fixed: free ? { ...p.fixed, [sel]: true } : p.fixed, used: p.used + (free ? 1 : 0), hist: [...p.hist.slice(-60), { val: p.val, fixed: p.fixed, sel }] };
    for (let more = true; more; ) { more = false; const lit = this.nlock(q); Object.entries(N.r).forEach(([k, c]) => { if (lit[k] && val[c] !== c) { Object.keys(val).forEach((x) => { if (val[x] === c && !N.r[x]) delete val[x]; }); val[c] = c; more = true; } }); } // a worn symbol shows again once its word is right, and tells what the others like it are
    const now = this.nlock(q), hop = {}; let k = 0, n = 0;
    NOTES[p.i].m.join(' ').split(' ').forEach((w) => { const fresh = [...w].every((c) => now[c]) && [...w].some((c) => !on[c]); [...w].forEach((c, j) => { if (fresh) hop[k] = 0.2 + n * 0.16 + j * 0.06; k++; }); if (fresh) Sound.play('word', 0, 0.2 + n++ * 0.16); });
    const left = this.nopen(q), at = [...NOTES[p.i].m.join('')], from = at.indexOf(sel), ring = [...at.slice(from), ...at.slice(0, from)].filter((c) => left.includes(c)); q.sel = ring.find((c) => !val[c]) || (left.includes(sel) ? sel : ring[0] || sel); q.fx = { n: p.fx.n + 1, hop, pop: sel };
    Sound.play(free ? 'hint' : 'put', Object.keys(val).length % 10); this.up({ np: q, ...(free ? { hints: s.hints - 1 } : {}) }); if (!left.length) this.later(() => this.endNote(p.i), 1150 + n * 120);
  }
  nsay(msg) { Sound.play('no'); this.up({ np: { ...this.g().np, msg } }); }
  nhint() { const s = this.g(), p = s.np; if (!p || p.won) return; if (!s.hints) return this.setState({ shop: 'hint' }); const left = this.nopen(p), c = left.includes(p.sel) && p.val[p.sel] !== REAL(NOTES[p.i], p.sel) ? p.sel : left.find((x) => p.val[x] !== REAL(NOTES[p.i], x)); if (!c) return; if (c !== p.sel) this.state.g = { ...s, np: { ...p, sel: c } }; this.nput(REAL(NOTES[p.i], c), true); }
  nundo() { const s = this.g(), p = s.np, h = p.hist; if (!h.length) return this.nsay('Nothing to undo'); if (!this.nopen(p).length) return; Sound.play('undo'); this.up({ np: { ...p, ...h[h.length - 1], hist: h.slice(0, -1), bad: {}, msg: '', fx: { n: p.fx.n + 1, hop: {}, pop: '' } } }); }
  ncheck() {
    const s = this.g(), p = s.np; if (!s.checks) return this.setState({ shop: 'check' }); const bad = {}; Object.entries(p.val).forEach(([k, x]) => { if (REAL(NOTES[p.i], k) !== x) bad[k] = true; }); const k = Object.keys(bad).length; Sound.play(k ? 'no' : 'good');
    this.up({ checks: s.checks - 1, np: { ...p, bad, slip: p.slip || k > 0, msg: k ? (k > 1 ? k + ' letters are wrong' : '1 letter is wrong') : 'All good so far', fx: { n: p.fx.n + 1, hop: {}, pop: '' } } });
  }
  nback() { const s = this.g(), p = s.np; if (!p || p.won || !p.val[p.sel] || this.nlock(p)[p.sel]) return; Sound.play('undo'); const val = { ...p.val }; delete val[p.sel]; this.up({ np: { ...p, val, bad: {}, msg: '', hist: [...p.hist, { val: p.val, fixed: p.fixed, sel: p.sel }] } }); }
  endNote(i) {
    const s = this.g(), p = s.np; if (!p || p.won || p.i !== i || this.nopen(p).length) return; const clean = !p.used && !p.slip, shone = KEPT(p) + (clean ? 1 : 0), earn = NOTE_PAY + (clean ? NOTE_EXTRA : 0);
    Sound.play('win'); this.up({ notes: s.notes.map((x, j) => (j === i ? shone : x)), coins: s.coins + earn, nheld: null, np: { ...p, won: true, shone, earn } }); this.burst(0, 195, 340, 26); if (clean) Sound.play('rosette', 0, 0.5);
  }
  hang() { const i = this.g().np.i, old = this.g().np.seen; this.sweep('drop', 0, () => { this.setState({ room: 3 + NOTES[i].w, hung: old ? null : i, store: null }); this.up({ ...this.leave(this.g()), np: null, screen: 'home', pick: null }); if (!old) this.later(() => Sound.play('thud'), still() ? 0 : 650); }); }
  hoops(s, X, Y, z, k) { // the round frames: a finished message is a little picture of its own
    return { img: A[SIGN[NOTES[k].w][1]], done: !!s.notes[k], x: X - z / 2, y: Y - z / 2, z, bits: s.notes[k] ? [{ img: PIC(k, 0), x: 50 - 19, y: 52 - 19, z: 38 }, ...[...Array(8)].map((_, q) => { const a = (q * Math.PI) / 4 + 0.4; return { img: PIC(k, 1), x: 50 + 28 * Math.cos(a) - 6.5, y: 52 + 28 * Math.sin(a) - 6.5, z: 13 }; })] : [] };
  }
  wallVals(s, w) {
    const at = this.nextNote(s, w), hung = this.state.hung; let n = w * 10; const list = [];
    [[128, 3], [256, 4], [384, 3]].forEach(([y, c]) => { for (let i = 0; i < c; i++, n++) { const k = n, x = 195 + (i - (c - 1) / 2) * (c === 4 ? 92 : 112), Y = y + 8 * (1 - ((x - 195) / 195) ** 2) + 48; list.push({ ...this.hoops(s, x, Y, 92, k), an: hung === k ? 'hang 1.1s .35s cubic-bezier(.3,.6,.4,1) both' : k === at ? 'bob 1.8s ease-in-out infinite' : 'none', o: s.notes[k] || k === at ? 1 : 0.62, label: 'Message ' + (k % 10 + 1) + (s.notes[k] ? ', ' + NOTES[k].t + ', read again' : k === at ? ', to solve' : ', still to come'), go: () => (s.notes[k] || k === at ? this.readNote(k) : Sound.play('no')) }); } }); return list;
  }
  backVals(v, s) {
    const n = this.sides(s), a = (i) => (i * Math.PI) / 5 - Math.PI / 2, all = NOTES.filter((N) => N.w < n).length;
    Object.assign(v, { quiltBack: A.back, backNote: s.notes.filter(Boolean).length + ' of ' + all, goFront: () => this.turnOver('map'), locked: [[139, 166], [278, 240], [118, 318], [281, 410], [104, 494], [296, 640]].slice(0, 7 - n).map(([x, y]) => ({ x: x - 45, y: y - 45, go: () => Sound.play('no') })), pins: n < 2 ? [{ img: A['i-lock'] }] : [],
      rounds: [...Array(n)].map((_, w) => { const at = this.nextNote(s, w), k = w * 10, done = s.notes.slice(k, k + 10).filter(Boolean).length; return { img: A[SIGN[w][1]], x: 10 + w * 200, tx: 73 + w * 200, mx: 146 + w * 172, mate: A['m-' + W[w].k + (this.dressed(s, w) ? '2' : '')], tag: done + '/10', label: at < 0 ? MATES[W[w].k] + '’s messages are all solved. See them at home' : 'Read ' + MATES[W[w].k] + '’s message ' + (at % 10 + 1), an: at < 0 ? 'none' : `bob 1.8s ${-w * 0.8}s ease-in-out infinite`, big: PIC(at < 0 ? k + 9 : at, 0),
        go: () => (at < 0 ? this.sweep('drop', 0, () => { this.setState({ room: 3 + w, hung: null }); this.up({ screen: 'home', pick: null }); }) : this.readNote(at)), beads: [...Array(10)].map((_, i) => ({ img: s.notes[k + i] ? PIC(k + i, 0) : '', dot: !s.notes[k + i], x: 86 + 45 * Math.cos(a(i)) - 12, y: 96 + 45 * Math.sin(a(i)) - 12 })) }; }) });
  }
  noteVals(v, s) {
    const p = s.np, N = NOTES[p.i], on = this.nlock(p), w = W[N.w], T = w.k, pre = SIGN[N.w][2], gone = (c) => N.r[c] && !on[c], like = (c) => (N.r[c] && on[c] ? N.r[c] : c), CW = 30.4, n = N.m.length, RH = [0, 0, 120, 104, 90, 77, 65][n], Y0 = 347 - ((n - 1) * RH + 62) / 2, z = p.fx.n % 2 ? 'a' : 'b', seen = {}, pts = [], shop = this.state.shop, K = shop && SHOP[shop];
    let k = -1; const cells = N.m.flatMap((r, j) => [...r].map((c, i) => { if (c === ' ') return null; k++; const x = 195 - (r.length * CW) / 2 + (i + 0.5) * CW, y = Y0 + j * RH, val = p.val[c] || '', sel = like(c) === like(p.sel), ok = !!on[c]; if (sel) pts.push([x, y + 45]);
      return { row: j, x: x - CW / 2, y: y - 4, v: val, img: A['t-' + T + '-' + (val ? (sel ? 'done' : 'full') : 'empty')], ink: sel && val ? '#FFFFFF' : p.bad[c] ? '#B3140A' : w.ink, sh: sel && val ? '0 1px 2px rgba(80,15,8,.75)' : '0 1px 0 rgba(255,255,255,.7)', glow: sel ? 'drop-shadow(0 0 1px #FFF) drop-shadow(0 0 1.5px #F2901E) drop-shadow(0 0 1.5px #F2901E) drop-shadow(0 0 4px rgba(255,170,40,.9))' : p.bad[c] ? 'drop-shadow(0 0 2px #E02A1C) drop-shadow(0 0 3px #E02A1C)' : 'none', sym: gone(c) ? A['k-worn'] : A[pre + N.k[c]], sz: sel ? 29 : 25, sx: (CW - (sel ? 29 : 25)) / 2, sy: sel ? 35 : 37,
        an: p.fx.hop[k] !== undefined ? `win-${T}${z} .85s ${p.fx.hop[k].toFixed(2)}s ease-in-out both` : p.bad[c] ? `shake${z} .5s both` : like(p.fx.pop) === like(c) ? `pop${z} .42s both` : 'none', label: (gone(c) ? 'Worn symbol' : 'Symbol ' + N.k[c]) + ', ' + (val || 'empty') + (ok ? ', solved' : ''), pick: () => { if (p.won || like(c) === p.sel) return; Sound.play('tap'); this.up({ np: { ...p, sel: like(c), msg: '' } }); } }; })).filter(Boolean);
    // the thread runs through every one of the same symbol
    let d = '', art = []; pts.forEach(([x, y], i) => { if (!i) { d = `M${x} ${y}`; return; } const [a, b] = pts[i - 1], h = y - b, m = Math.max(26, h * 0.5), one = h < 8 ? `C${a} ${b + (x - a < 40 ? 13 : 24)} ${x} ${y + (x - a < 40 ? 13 : 24)} ${x} ${y}` : `C${a} ${b + m} ${x} ${y - m} ${x} ${y}`; d += one; if (N.w) art.push(...strand(`M${a} ${b}` + one, T, true, w.f[0])); });
    const key = (c) => { const sym = Object.keys(p.val).find((q) => p.val[q] === c && !N.r[q]), lock = sym && on[sym]; return { k: c, press: () => this.nput(c), off: lock && !N.r[p.sel] ? 'true' : 'false', img: A['t-' + T + '-' + (sym ? 'done' : 'full')], ink: sym ? '#FFFFFF' : w.ink, sh: sym ? '0 1px 2px rgba(80,15,8,.75)' : 'none', sym: sym ? A[pre + N.k[sym]] : '', label: c + (sym ? ', used for ' + N.k[sym] : '') }; };
    const many = p.won ? p.shone : 0;
    Object.assign(v, { world: w.n, board: A['v-' + T], btn: `img/btn-${T}.webp`, btnInk: '#3D1F0E', frame: A[SIGN[N.w][0]], branch: art, rope2: N.w ? '' : d, ...(N.w ? { r0: '#7E5129', r1: '#5F3A1E', r2: '#9A6233', i0: '#FFF3DC', i1: '#4A2410', i2: '#5E3016' } : { r0: '#D9B98A', r1: '#A8690F', r2: '#F2B632', i0: '#7A1D12', i1: '#C2392B', i2: '#F7B9A4' }), yarn: letters(N.t, T, 195, 116.5, 34, 300), title: N.t, ncells: p.won ? [] : cells, rope: p.won ? '' : d, ropeAn: `flow${p.sel.charCodeAt(0) % 2 ? 'a' : 'b'} .5s ease-out both`, ropeFade: `show${p.sel.charCodeAt(0) % 2 ? 'a' : 'b'} .25s .35s both`, solving: !p.won, sewn: p.won, status: p.won ? 'Message ' + (p.i % 10 + 1) : p.msg || 'Message ' + (p.i % 10 + 1),
      live: p.won || p.msg ? null : [0, 1, 2].map((i) => ({ i, img: v.a.star, on: i < KEPT(p) ? 1 : 0, z: 21, d: 0 })), liveLabel: KEPT(p) + ' of 3 stars', k1: [...'QWERTYUIOP'].map(key), k2: [...'ASDFGHJKL'].map(key), k3: [...'ZXCVBNM'].map(key), hints: s.hints || '+', checks: s.checks || '+', hint: () => this.nhint(), undo: () => this.nundo(), check: () => this.ncheck(),
      goBackside: () => this.sweep('back', 0, () => this.up({ ...this.leave(this.g()), screen: 'back' })), hang: () => this.hang(), lines2: p.won ? N.s.map((t, i) => ({ t, y: 236 + (4 - N.s.length) * 14 + i * 38 })) : [], purl: A['m-' + T + (this.dressed(s, N.w) ? '2' : '')], earned: p.earn ? '+' + p.earn : '', shone: [0, 1, 2].map((i) => ({ img: v.a.star, z: 48, a: i < Math.min(3, many) ? 1 : 0.22, look: i < Math.min(3, many) ? 'none' : 'brightness(0)', an: p.seen ? 'none' : `popa .5s ${0.25 + i * 0.16}s both` })).concat(many > 3 ? [{ img: A['z-star'], z: 60, a: 1, look: 'none', an: p.seen ? 'none' : 'popa .6s .8s both' }] : []), shoneLabel: Math.min(3, many) + ' of 3 stars' + (many > 3 ? ' and a rosette' : ''),
      trim: !p.won ? [] : [...Array(10)].flatMap((_, i) => [160, 508].map((y) => ({ img: A[pre + (i % 2 ? 'leaf' : N.p[0] === 'leaf' ? 'flower' : N.p[0])], x: 46 + i * 30.5, y: y + 5 * Math.sin(i * 1.3) }))).concat([...Array(9)].flatMap((_, i) => [42, 326].map((x) => ({ img: A[pre + (i % 2 ? 'leaf' : N.p[1] === 'leaf' ? 'button' : N.p[1])], x, y: 196 + i * 34 })))),
      shop: !!K && !p.won, shopH: '', shopPic: '', shopNote: '', offers: [], shut: () => {} });
    if (v.shop) this.shopVals(v, s, shop, K);
    v.type = (e) => { if (e.key === 'Escape') return this.setState({ shop: null }); if (e.metaKey || e.ctrlKey || e.altKey || p.won || this.state.shop) return; if (/^[a-z]$/i.test(e.key)) this.nput(e.key.toUpperCase()); else if (e.key === 'Backspace') { e.preventDefault(); this.nback(); } };
  }
  // ---- moving on
  eventVals(s, img) {
    const all = this.events(), e = all.find((x) => x.t === this.state.event), days = (n) => (n > 1 ? n + ' days left' : 'Last day'), k = e && W[e.w].k, h = s.eheld;
    return { cards: all.map((x, i) => ({ x: 318 - i * 72, y: 91, pic: img('c-' + COL[x.c][0]), note: x.t === 'w' ? '1 puzzle' : x.done + '/5', tag: x.over ? '' : 'new', label: x.name + ', ' + (x.over ? 'done' : days(x.left)), an: x.over ? 'none' : `bob 2.6s ${-i * 0.7}s ease-in-out infinite`, go: () => this.setState({ event: x.t }) })),
      event: !!e, evName: '', evLeft: '', evPic: '', evLook: '', evSteps: [], evPlay: '', evGo: false, evDone: false, evWhat: '', shutEvent: () => this.setState({ event: null }), playEvent: () => {},
      ...(e ? { evName: e.name, evLeft: days(e.left), evPic: img('c-' + COL[e.c][0]), evLook: s.owned.includes(e.c) ? SKY : DARK, evWhat: s.owned.includes(e.c) ? COL[e.c][1] : '', evGo: !e.over, evDone: e.over, evPlay: h && h.id === e.id && h.i === e.i ? 'Carry on' : 'Play', playEvent: () => this.startEvent(e.t),
        evSteps: [...Array(e.of)].map((_, i) => ({ t: e.t === 's' ? i + 1 : '', img: img('t-' + k + (i < e.done ? '-done' : i === e.done && !e.over ? '-full' : '-empty')), ink: i < e.done ? W[e.w].on : i === e.done ? W[e.w].ink : '#FFFFFF' })) } : {}) };
  }
  play() { const s = this.g(); if (s.screen !== 'play') this.sweep('roll', s.w, () => this.start(), s.lv > 19 ? '' : s.lv + 1); }
  start() {
    const s = this.g(), m = this.model(s), h = s.held, on = h && h.w === s.w && h.lv === s.lv && h.t === this.tag(s) && this.can(s, s.w, s.lv);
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
  startDaily() { const s = this.g(), n = dayNo(); if (s.sday < n && !s.dp) this.sweep('roll', this.dayW(n, s), () => this.openDaily()); }
  openDaily() {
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
  arrive() { const g = this.g(); if (!g.go) return; if (g.screen === 'map') { this.burst(g.w, STAND[g.w][0], STAND[g.w][1] - 30, 16); Sound.play('good'); } const n = { ...g, open: this.opened(g), go: null }; this.setState({ g: n }); this.save(n); }
  next() { this.sweep('back', this.g().w, () => this.onward()); }
  onward() {
    const s = this.g(), quick = still(); if (s.dp) { const t = s.dp.t; if (t) this.setState({ event: t }); return this.up({ ...this.leave(s), screen: t ? 'map' : 'daily' }); }
    this.trip = (this.trip || 0) + 1; const x = { p: null, held: null }, go = (from, to) => (quick ? null : { from, to, n: this.trip });
    if (s.w < 2 && s.lv === TURN_AT - 1 && s.turned === s.w && this.sides(s) > s.w && this.state.peeled !== s.w) { this.setState({ peeled: s.w, peel: !quick }); this.up({ ...x, screen: 'map', lv: TURN_AT, go: null }); if (!quick) { Sound.play('rip', 0, 0.75); this.later(() => this.setState({ peel: false }), 2600); } } // the corner of the quilt comes loose
    else if (s.lv > 18) this.up({ ...x, screen: 'path', go: null }); // a star level, or the end of the road
    else if (s.lv === 9 && s.w < 6 && !s.open[s.w + 1]) { this.up({ ...x, screen: 'map', w: s.w + 1, lv: Math.min(s.prog[s.w + 1], 19), open: s.open.map((o, i) => o || (quick && i === s.w + 1)), go: go(s.w, s.w + 1) }); this.later(() => this.arrive(), 3500); }
    else if (s.lv === 9) this.up({ ...x, screen: 'path', lv: 10, go: null }); // round the bend, on to the second ten
    else { this.up({ ...x, screen: 'path', lv: s.lv + 1, go: go(s.lv, s.lv + 1) }); if (!quick) [0.3, 1.12].forEach((d, i) => Sound.play('hop', i, d)); this.later(() => this.arrive(), 2300); }
  }
  claim() {
    const s = this.g(), x = DAYS[s.day - 1][2], o = { claimed: true, dayOn: today() }; ['coins', 'hints', 'checks'].forEach((k) => { if (x[k]) o[k] = s[k] + x[k]; });
    if (s.day === 7) { const c = [...STORE.map((x) => x[0]), ...Array(14).keys()].find((i) => !s.owned.includes(i)); if (c === undefined) o.coins = s.coins + 100; else o.owned = [...s.owned, c]; this.gift = c === undefined ? '100 buttons, as your home is full' : COL[c][1] + '. Give it a place at home'; }
    Sound.play('coin'); this.up(o);
  }
  renderVals() {
    const s = this.g(), w = W[s.w], k = w.k, img = (n) => A[n], nav = (screen) => () => {
      const from = this.g(), go = () => { const s = this.g(); this.setState({ menu: null, shop: null, store: null, event: null }); this.up({ ...this.newDay(s), screen, go: null, pick: null, open: this.opened(s), ...this.leave(s) }); };
      if (from.screen === screen) go(); else if (from.screen === 'back' && screen === 'map') this.turnOver('map'); else if (from.screen === 'play') this.sweep('back', from.w, go); else if (from.screen === 'path' && screen === 'map') this.sweep('fold', from.w, go); else this.sweep('drop', screen === 'daily' ? this.dayW(dayNo(), from) : from.screen === 'daily' && screen === 'map' ? this.dayW(dayNo(), from) : 0, go);
    };
    const room = this.state.room || 0, dn = dayNo(), dw = this.dayW(dn, s), dk = W[dw].k, solved = s.sday >= dn, open = this.opened(s).lastIndexOf(true) + 1, a = { world: img('map' + (open < 7 ? open : '')), room: img(['home', 'attic', 'loft', 'wall', 'wall2'][room]) }; ['hint', 'undo', 'check', 'button', 'gift', 'star', 'lock', 'map', 'home', 'balloon'].forEach((n) => { a[n] = img('i-' + n); });
    const who = ['home', 'back', 'note'].includes(s.screen) ? 'wool' : s.screen === 'daily' ? dk : k, idle = { brass: 'tick 2.8s ease-in-out infinite', candy: 'wobble 2.4s ease-in-out infinite', moon: 'hover 3.4s ease-in-out infinite', ice: 'breathe 3.4s ease-in-out infinite' }[who] || 'breathe 2.6s ease-in-out infinite'; const suit = (i) => img('m-' + W[i].k + (this.dressed(s, i) ? '2' : '')); a.mascot = suit(W.findIndex((x) => x.k === who)); a.ball = img('i-ball'); ['title', 'coin', 'nav', 'navon', 'chip', 'knob', 'badge'].forEach((x) => { a[x] = img('u-' + x); });
    const v = { a, idle, mate: MATES[who], base: s.screen === 'map' ? '#4F7C74' : s.screen === 'home' ? ['#4A857C', '#7C64AE', '#D98B48', '#6E968C', '#6F9A8B'][room] : s.screen === 'play' ? `linear-gradient(${w.ec} 126px, ${w.pc} 126px 578px, ${w.ec} 578px)` : s.screen === 'daily' ? W[dw].ec : w.ec, coins: s.coins, world: w.n, isMap: s.screen === 'map', isPath: s.screen === 'path', isPlay: s.screen === 'play', isHome: s.screen === 'home', isDaily: s.screen === 'daily', isBack: s.screen === 'back', isNote: s.screen === 'note', solving: false, sewn: false, pins: [], rounds: [],
      goMap: nav('map'), goHome: nav('home'), goDaily: nav('daily'), goPath: nav(!s.dp ? 'path' : s.dp.t ? 'map' : 'daily'), dot: !solved || !s.claimed, trail: img('w-' + (s.screen === 'daily' ? dk : k)), empty: img('t-' + k + '-empty'), full: img('t-' + k + '-full'), done: img('t-' + k + '-done'), type: () => {}, poke: () => { this.touched = true; this.auto = false; } };
    const ab = (n) => (n % 2 ? 'a' : 'b'), sec = (x) => x.toFixed(2) + 's';
    if (v.isMap) this.lines = IP.map((d, x) => { const n = d.match(/-?[\d.]+/g).map(Number), f = W[x].f[0]; return { x, on: s.open[x + 1], c: f, pts: [...Array(25)].map((_, q) => curve(n.slice(0, 2), n.slice(2, 4), n.slice(4, 6), n.slice(6, 8), 0.08 + (0.84 * q) / 24)) }; }); // from island to island
    if (v.isMap || v.isPath) {
      const go = s.go, map = v.isMap, pg = pageOf(s.lv), way = WAY[pg], roads = WAYP[pg], at = map ? STAND[s.w] : s.lv > 19 ? BONUS[pg] : way[s.lv % 10], T = map ? '3.3s' : '2.2s', n = go ? ab(go.n) : 'a';
      Object.assign(v, { px: go ? 0 : at[0] - (map ? 55 : 37), py: go ? 0 : at[1] - (map ? 101 : 69), rideAn: go ? `${map ? 'ride' : pg ? 'turn' : 'walk'}${map ? go.from : go.from % 10}${n} ${T} linear both` : 'none', shadeAn: go ? `shade${n} ${T} linear both` : 'none', hopAn: go ? `leap${n} ${T} linear both` : idle, fly: !!go, walk: !go });
      if (map && go) Object.assign(v, { old: suit(go.from), ox: STAND[go.from][0] - 32, oy: STAND[go.from][1] - 61, byeAn: `bye${n} ${T} linear both` }); // the last mascot waves goodbye, the next one flies you to its own world
      if (map) Object.assign(v, { routes: IP.flatMap((d, i) => (this.opened(s)[i + 1] ? strand(cut(d, 0.03, 0.97), road(W[i].k), true, W[i].f[0]) : [])), mapNote: 'World ' + (s.w + 1) + ' of 7',
        isles: ISLES.map(([x, y], i) => { const fog = !s.open[i]; return { x: x - 75, y: y - 62, fog, label: fog ? 'World ' + (i + 1) + ', locked' : 'Open ' + W[i].n, go: () => { if (fog) Sound.play('no'); else this.sweep('dive', i, () => { const s = this.g(); this.up({ w: i, lv: s.held && s.held.w === i ? s.held.lv : Math.min(s.prog[i], 19), screen: 'path', open: this.opened(s), go: null }); }); } }; }),
        covers: W.map(({ k }, i) => ({ i, img: img('q-' + k), an: go && go.to === i ? `lift${n} 1s 2.1s ease-in-out both` : 'none', ...COVER[k] })).filter(({ i }) => go && go.to === i), // the piece of quilt that comes off a world as it opens
        chips: CHIP.map(([x, y], i) => ({ i, x, y, t: s.prog[i] + '/20' })).filter(({ i }) => s.open[i] && s.prog[i] < 20) }, this.eventVals(s, img));
      else {
        const till = go ? go.from % 10 : s.lv > 19 ? Math.min(9, s.prog[s.w] - pg * 10) : s.lv % 10, reach = s.prog[s.w], shine = this.shine(s, s.w), need = NEED[pg], free = shine >= need, bl = 20 + pg, br = s.rate[s.w][bl], gold = (n) => [1, 2, 3].map((q) => (n > 3 && q === 2 ? { o: 'none', a: 1, img: A['z-star'], z: 30, m: '-6px' } : { o: q <= n ? 'none' : 'brightness(0)', a: q <= n ? 1 : 0.28, img: a.star, z: 19, m: '0' }));
        Object.assign(v, { road: roads.flatMap((d, i) => strand(d, road(k), i < till, i < till ? w.f[0] : w.e)), step: go ? strand(roads[go.from % 10], road(k), true, w.f[0]) : [], seg: go ? roads[go.from % 10] : 'M108 676', s0: w.f[0][0], s1: w.f[0][1],
          trailFlow: go ? `spool${n} ${T} linear both` : 'none', trailFade: go ? `show${n} .25s ${sec(parseFloat(T) - 0.25)} linear both` : 'none', ready: !go, playText: s.held && s.held.w === s.w && s.held.lv === s.lv && s.held.t === this.tag(s) ? 'Carry on' : s.lv > 19 ? 'Play' : 'Play level ' + (s.lv + 1), bx: spot(at, pg)[0], by: spot(at, pg)[1], pathNote: reach + ' of 20 levels', pathTag: reach + '/20', plate: img('h-' + w.k), flip: pg ? 'scaleX(-1)' : 'none', dusk: pg, up: !go && !pg && reach > 9, down: !go && !!pg, turnUp: () => this.slide(0, -1, () => this.up({ lv: Math.min(19, Math.max(10, reach)), open: this.opened(s), go: null })), turnDown: () => this.slide(0, 1, () => this.up({ lv: 9, open: this.opened(s), go: null })),
          extraX: BONUS[pg][0] - 32, extraY: BONUS[pg][1] - 32, extraLook: free ? SKY : DARK, extraNote: free ? '' : shine + '/' + need, extraStars: br ? gold(br) : [], extraLabel: 'Star level' + (free ? '' : ', opens with ' + need + ' stars, you have ' + shine), extraAn: free && !br && s.lv !== bl ? 'bob 1.8s ease-in-out infinite' : 'none', extraGo: () => { if (!free) return Sound.play('no'); if (s.lv === bl) return v.play(); this.up({ lv: bl, open: this.opened(s), go: null }); },
          play: () => this.play(),
          nodes: way.map(([x, y], q) => { const i = pg * 10 + q, st = i < reach ? 'done' : i === reach ? 'full' : 'empty', f = FINDS.indexOf(i), c = f > -1 && f < 3 ? find(s.w, f) : -1, near = q === 4;
            return { x: x - 24, y: y - 24, t: i + 1, img: v[st], ink: st === 'done' ? w.on : st === 'full' ? w.ink : '#FFFFFF', sh: st === 'full' || w.on !== '#FFFFFF' ? 'rgba(255,255,255,.7)' : 'rgba(0,0,0,.65)', an: go && go.to === i ? `land${n} ${T} linear both` : st === 'full' && i !== s.lv ? 'bob 1.8s ease-in-out infinite' : 'none', label: 'Level ' + (i + 1) + (st === 'empty' ? ', locked' : st === 'done' ? ', ' + Math.min(3, s.rate[s.w][i]) + ' of 3 stars' + (s.rate[s.w][i] > 3 ? ' and a rosette' : '') : ''), stars: st === 'done' ? gold(s.rate[s.w][i]) : [], prize: f < 0 ? '' : c > -1 ? img('c-' + COL[c][0]) : img('m-' + k + '2'), look: (c > -1 ? s.owned.includes(c) : this.dressed(s, s.w)) ? SKY : DARK, px: pg ? (near ? -7 : -60) : near ? -7 : 46, py: near ? 50 : -48,
              go: () => { if (i > reach) return; if (i === s.lv) return v.play(); this.up({ lv: i, open: this.opened(s), go: null }); } }; }) });
      }
    }
    if (v.isPlay && s.p) this.playVals(v, s, w, ab, sec);
    if (v.isMap) Object.assign(v, { loose: this.behind(s) && !s.go, foldImg: A.fold, peelAn: this.state.peel ? 'peel 1.5s .75s cubic-bezier(.3,.6,.3,1) both' : 'none', fresh: this.behind(s) && s.turned < this.sides(s), turnBack: () => this.turnOver('back') });
    if (v.isBack) this.backVals(v, s);
    if (v.isNote && s.np) this.noteVals(v, s);
    if (v.isHome) Object.assign(v, { wall: room > 2, hung: room > 2 ? this.wallVals(s, room - 3) : [] });
    if (v.isHome) {
      const sale = this.state.store, base = room * 14;
      Object.assign(v, { store: !!sale, openStore: () => this.setState({ store: 'open' }), shutStore: () => this.setState({ store: null }), storeNote: sale && sale !== 'open' ? sale : 'You have ' + s.coins + ' buttons', next2: room < (s.turned ? 2 + this.sides(s) : 2), back2: room > 0, nextRoom: room + 1, backRoom: room - 1, goNext: () => { if (!this.justDragged()) this.slide(1, 0, () => this.setState({ room: room + 1, hung: null })); }, goBack: () => { if (!this.justDragged()) this.slide(-1, 0, () => this.setState({ room: room - 1 })); }, pet: () => this.pet(), dusk: this.state.dusk ? 1 : 0, duskAt: this.state.dusk && this.state.dusk.room === room ? `${this.state.dusk.x}px ${this.state.dusk.y}px` : '195px 250px',
        goods: STORE.map(([c, cost]) => { const has = s.owned.includes(c); return { img: img('c-' + COL[c][0]), cost: has ? '' : cost, sale: !has, has, dim: has ? 0.35 : s.coins < cost ? 0.6 : 1, label: COL[c][1] + (has ? ', already yours' : ', ' + cost + ' buttons'), buy: () => this.purchase(c, cost) }; }) });
      const put = Object.values(s.placed), tray = s.owned.filter((c) => !put.includes(c)), lit = (c) => (s.pick === c ? 'drop-shadow(0 0 7px #FFE27A) drop-shadow(0 0 3px #FFFFFF)' : '');
      const rows = tray.length > 5 ? 2 : 1, per = Math.ceil(tray.length / rows), z = Math.min(88, Math.floor(350 / Math.max(1, per)) + 6), gap = Math.min(96, 356 / Math.max(1, per));
      Object.assign(v, { homeCount: s.owned.length + ' of ' + COL.length + ' found', homeNote: s.owned.length ? '' : 'Find collectibles at levels 5 and 10',
        // what has no place yet waits on the floor; anything can be dragged, and a tap then a tap on a cubby does the same without dragging
        tray: tray.map((c, n) => { const r = Math.floor(n / per), k = r ? tray.length - per : per, q = n - r * per; return { c, z, x: 195 + (q - (k - 1) / 2) * gap - z / 2, y: rows === 1 ? 648 : 618 + r * 64, img: img('c-' + COL[c][0]), glow: lit(c), label: COL[c][1] + ', not placed yet', grab: (e) => this.grab(e, c), tap: () => { if (!this.justDragged()) this.touch(c); } }; }),
        slots: SLOTS.map(([x, y], j) => { const i = j + base, c = s.placed[i], has = c !== undefined; return { i, x: x - 40, y: y - 86, img: has ? img('c-' + COL[c][0]) : '', glow: has ? lit(c) : '', cur: has ? 'grab' : 'default', touch: has ? 'none' : 'auto', label: 'Space ' + (i + 1) + ': ' + (has ? COL[c][1] : 'empty'),
          grab: (e) => { if (has) this.grab(e, c); }, tap: () => { if (!this.justDragged()) this.touch(c, i); } }; }) });
    }
    if (v.wall) Object.assign(v, { slots: [], tray: [], homeNote: '', homeCount: s.notes.slice(room * 10 - 30, room * 10 - 20).filter(Boolean).length + ' of 10 messages' });
    const menu = v.isMap && this.state.menu, ask = menu === 'sure';
    Object.assign(v, { sets: !!menu && !ask, music: Sound.on.music ? 'On' : 'Off', effects: Sound.on.fx ? 'On' : 'Off', musicBg: Sound.on.music ? '#E4B75E' : '#DCCBA8', fxBg: Sound.on.fx ? '#E4B75E' : '#DCCBA8', musicOn: String(Sound.on.music), fxOn: String(Sound.on.fx), flipMusic: () => { Sound.flip('music'); this.setState({}); }, flipFx: () => { Sound.flip('fx'); this.setState({}); } });
    Object.assign(v, { menu: !!menu, openMenu: () => this.setState({ menu: 'open' }), closeMenu: () => this.setState({ menu: null }), menuTitle: ask ? 'Start over?' : 'Settings', againText: ask ? 'Yes, erase everything' : 'Start over', closeText: ask ? 'No, keep playing' : 'Done',
      menuNote: ask ? 'This erases every level, button and collectible in this browser. It can’t be undone.' : !this.real() ? 'This board only shows one moment of the game, so it doesn’t save.' : this.kept === false ? 'This browser isn’t letting the game save. Your progress lasts until you close it.' : 'Saved in this browser, on this device. The puzzle you’re in the middle of is saved too.',
      again: () => { if (!ask) return this.setState({ menu: 'sure' }); this.jobs.forEach(clearTimeout); this.gift = null; const g = this.real() ? this.blank() : this.init(); this.setState({ menu: null, g }); this.save(g); } });
    if (v.isDaily) {
      const run = s.sday >= dn - 1 || (s.sday === dn - 2 && s.spare) ? s.streak : 0, kept = (d) => s.saved.includes(d) || (d === dn - 1 && s.sday === dn - 2 && s.spare > 0 && s.streak > 0), g = GIFTS.find(([d, c]) => d > run && !s.owned.includes(c)), mon = dn - dayWorld(dn), part = s.dheld && s.dheld.n === dn;
      Object.assign(v, { spareLook: s.spare ? SKY : DARK, spareLabel: s.spare ? 'Spare yarn: it saves one missed day' : 'No spare yarn. Seven days in a row brings a new one', spareTap: () => this.setState({ spareSay: !this.state.spareSay }), run, runText: this.state.spareSay ? (s.spare ? 'Saves a missed day' : 'Back on day ' + (Math.floor(run / 7) * 7 + 7)) : run === 1 ? 'day in a row' : 'days in a row', dq: solved ? 'Solved! See you tomorrow' : part ? 'Carry on' : 'Play today’s puzzle', dqGo: !solved, dqDone: solved, dqPlay: () => this.startDaily(), dqWorld: W[this.dayW(dn, s)].n, aim: !!g, aimPic: g ? img('c-' + COL[g[1]][0]) : '', aimLook: DARK, aimText: g ? 'Day ' + g[0] : '',
        week: [...'MTWTFSS'].map((l, i) => { const d = mon + i, ok = s.solved.includes(d), at = W[this.dayW(d, s)].k; return { l, ok, yarn: !ok && kept(d) ? a.ball : '', img: ok ? img('t-' + at + '-done') : img('t-' + at + '-empty'), dim: d > dn || (!ok && d < dn) ? 0.45 : 1, ring: d === dn ? '0 0 0 3px #FFF6E4, 0 0 0 6px #F2901E' : 'none', label: ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'][i] + (ok ? ', solved' : kept(d) ? ', saved by spare yarn' : d === dn ? ', today' : '') }; }) });
    }
    if (v.isDaily) Object.assign(v, { day: s.day, dayTop: s.claimed ? 'Claimed' : 'Bonus ready', dayNote: s.claimed && this.gift ? this.gift : 'Day ' + s.day + ' of 7', claimText: s.claimed ? 'Back to the map' : 'Claim', claimBg: s.claimed ? '#DCCBA8' : '#E4B75E', claim: s.claimed ? v.goMap : () => this.claim(),
      days: DAYS.map(([ic, t], i) => { const got = i + 1 < s.day || (i + 1 === s.day && s.claimed), now = i + 1 === s.day && !s.claimed; return { day: 'Day ' + (i + 1), t, img: a[ic], got, span: i === 6 ? 2 : 1, dim: got ? 0.45 : 1, bg: now ? '#E4B75E' : i === 6 ? '#B3A3D1' : '#E2D1AD', sew: now || i === 6 ? 'rgba(255,248,230,.85)' : 'rgba(190,72,48,.4)', ring: 'inset 0 0 12px rgba(130,80,20,.28), 0 2px 0 rgba(110,70,25,.6)' + (now ? ', 0 0 0 3px #C8432E' : ''), an: now ? 'bob 1.8s ease-in-out infinite' : 'none', tick: i + 1 === s.day ? 'popa .5s both' : 'none' }; }) });
    return v;
  }
  wonVals(s, p, { gift, won, c, left, ev, evc, k }) { // what the finished card shows beside the buttons earned
    const A0 = (n) => A[n], one = (pic, look, text) => ({ prize: A0(pic), prizeLook: look, prizeText: text }), item = (i) => 'c-' + COL[i][0], found = (i) => 'You found it: ' + COL[i][1];
    if (s.dp && s.dp.t) { const has = s.owned.includes(evc), of = s.dp.t === 's' ? 5 : CUPS, n = ev ? ev.done : 0; return won !== null ? one(item(won), SKY, found(won)) : has ? one(item(evc), SKY, COL[evc][1] + ' is home') : one(item(evc), DARK, n + ' of ' + of); }
    if (s.dp) { const days = s.streak + (s.streak > 1 ? ' days' : ' day') + ' in a row'; return won !== null ? one(item(won), SKY, found(won)) : gift ? one(item(gift[1]), s.owned.includes(gift[1]) ? SKY : DARK, days + ', ' + (gift[0] - s.streak) + ' more to a new collectible') : one('m-' + k, SKY, days); }
    if (s.lv > 19) return one('m-' + k + (this.dressed(s, s.w) ? '2' : ''), SKY, 'Star level solved');
    if (c < 0) { const to = 19 - s.lv, on = this.dressed(s, s.w) || p.dress; return one('m-' + k + '2', on ? SKY : DARK, on ? (p.dress ? MATES[k] + ' has a new outfit' : MATES[k] + ' is all dressed up') : to + (to > 1 ? ' levels' : ' level') + ' to a new outfit'); }
    return p.got === c ? one(item(c), SKY, found(c)) : s.owned.includes(c) ? one(item(c), SKY, COL[c][1] + ' is home') : one(item(c), DARK, left ? left + (left > 1 ? ' levels' : ' level') + ' to a new collectible' : found(c));
  }
  shopVals(v, s, shop, K) {
    Object.assign(v, { shopH: 'Out of ' + K.many, shopPic: v.a[shop], shopNote: s.coins < K.offers[0][1] ? 'You need ' + (K.offers[0][1] - s.coins) + ' more buttons. Finish a level or claim your daily bonus to earn some.' : K.note + ' You have ' + s.coins + ' buttons.', shut: () => this.setState({ shop: null }),
      offers: K.offers.map(([n, cost]) => ({ t: n + ' ' + (n > 1 ? K.many : K.one), cost, dim: s.coins < cost ? 0.5 : 1, label: 'Buy ' + n + ' ' + (n > 1 ? K.many : K.one) + ' for ' + cost + ' buttons' + (s.coins < cost ? ', not enough buttons' : ''), buy: () => this.buy(shop, n, cost) })) });
  }
  playVals(v, s, w, ab, sec) {
    const m = this.model(s), p = s.p, fx = p.fx || { n: 0, cells: {}, links: {}, at: {}, fly: [], open: {} }, z = ab(fx.n), hey = this.state.nudge;
    const B = m.n, [y0, dy, T, dx] = GEO[B], size = (r) => (r === B ? 40 : T), X = (r, i) => (r === B ? 197 - m.ws[B].length * 22 + i * 44 : 195 - (m.ws[r].length * dx - (dx - T)) / 2 + i * dx), Y = (r) => (r === B ? 523 : y0 + r * dy), good = m.ws.map((_, r) => this.ok(m, p, r));
    const cells = [], beads = [], hueOf = (r) => w.f[(m.hue[r] || 0) % w.f.length], main = good.slice(0, B).every(Boolean), landed = {};
    fx.fly.forEach((f) => { landed[B * 10 + f.j] = f.at + 0.75; });
    m.ws.forEach((t, r) => [...t].forEach((_, i) => {
      const id = r * 10 + i, root = m.root(r, i), lid = this.shut(m, p, r, i) && !p.won, seed = r < B && r >= this.grown(m, p), ice = lid ? !seed : !!m.ice[id], val = lid ? '' : p.val[root] || '', cog = m.cog[root], shut = !!cog && this.lock(m, p, r, i), on = !p.won && !cog && p.sel[0] === r && (p.sel[1] === i || (m.mate[r * 10 + p.sel[1]] === i && !this.lock(m, p, r, i))), last = cog && p.cog && p.cog[0] === r && p.cog[1] === i;
      const idle = hey && hey.id === id && !on ? `rock${hey.n % 2 ? 'a' : 'b'} 1s ease-in-out both` : 'none', pop = fx.cells[id] !== undefined ? fx.cells[id] * HOP : landed[id], at = fx.at[r];
      const win = at !== undefined ? `win-${w.k}${z} .85s ${sec(at + i * 0.07)} ease-in-out both` : p.bad[root] && !lid ? `shake${z} .5s both` : 'none';
      cells.push({ row: r, z: hey && hey.id === id ? 3 : 1, x: X(r, i), y: Y(r), s: size(r), br: cog ? '50%' : '13px', star: r !== B && m.ws[B].includes(m.ws[r][i]), ly: cog ? -1 : -3, fs: cog ? (r === B ? 21 : 24) : r === B ? 24 : T < 46 ? 27 : 28, base: cog ? A['cog-ring'] : v.empty, face: cog ? A['cog-face'] : v.full, gold: cog ? A['cog-done'] : v.done, tw: cog && i % 2 ? 'rotate(15deg)' : 'none', cover: lid || fx.open[id] !== undefined ? 'img/' + (ice ? 'frost' : 'seed') + '.webp' : '', lift: !lid && fx.open[id] !== undefined ? `${ice ? 'melt' : 'sprout'}${z} .5s ${sec(fx.open[id])} ease-in both` : 'none', v: val, ink: p.bad[root] ? '#B3140A' : w.ink, ok: good[r], ring: on ? '0 0 0 3px #FFFFFF, 0 0 0 6px #F2901E, 0 0 16px 5px rgba(255,190,70,.85)' : p.bad[root] && !lid ? '0 0 0 3px #FFFFFF, 0 0 0 6px #C4261A' : last && !shut ? '0 0 0 2.5px #FFFFFF, 0 0 14px 5px rgba(255,235,180,.7)' : 'none',
        idle0: cog ? (at !== undefined ? win : pop !== undefined ? `${r % 2 ? 'cogl' : 'cogr'}${z} .45s cubic-bezier(.3,1.5,.5,1) both` : 'none') : 'none', spin: idle, pop: pop !== undefined ? `${w.k === 'moon' && r !== B ? 'rise' : 'pop'}${z} ${w.k === 'moon' && r !== B ? 0.55 : 0.42}s ${sec(pop)} both` : 'none', done: at !== undefined ? `show${z} .16s ${sec(at + i * 0.07 + 0.12)} both` : 'none',
        win,
        label: (r === B ? 'Bonus word' : 'Word ' + (r + 1)) + ', letter ' + (i + 1) + ', ' + (lid ? (ice ? 'frozen' : 'still a seed') : val || 'empty') + (m.mate[id] === undefined || r === B ? '' : ', stuck to letter ' + (m.mate[id] + 1)) + (m.hue[root] === undefined ? '' : ', joined to a matching square') + (cog && !shut ? ', a cog, tap to turn it' : '') + (r !== B && m.ws[B].includes(m.ws[r][i]) ? ', also in the bonus word' : ''), pick: () => (lid ? this.say(ice ? 'Still frozen' : 'Still a seed') : cog && !shut && !p.won ? this.turn(r, i) : this.up({ p: { ...p, msg: '', sel: this.lock(m, p, r, i) ? (good[r] ? p.sel : this.free(m, p, r)) : [r, i], cog: null } })) });
    }));
    const threads = m.links.map((k, x) => {
      const r = m.root(k.w, k.i); let d, pts = [];
      if (k.side) { // a short loop between two neighbours, on whichever side has fewer threads
        const z = size(k.w), up = k.w !== B && ((B > 4 && k.w === B - 1) || m.links.filter((l) => !l.side && (l.b === k.a || l.b === k.b)).length <= m.links.filter((l) => !l.side && (l.a === k.a || l.a === k.b)).length), x1 = X(k.w, k.i) + z - 11, x2 = X(k.w, k.j) + 11, y = up ? Y(k.w) + 5 : Y(k.w) + z - 6, y2 = y + (up ? -1 : 1) * (B > 4 ? 17 : 23);
        d = `M${x1} ${y}C${x1 - 3} ${y2} ${x2 + 3} ${y2} ${x2} ${y}`;
      } else { const x1 = X(k.w, k.i) + T / 2, x2 = X(k.w + 1, k.j) + T / 2, y1 = Y(k.w) + T - 5, y2 = Y(k.w + 1) + 3, h = (y2 - y1) * 0.62; d = `M${x1} ${y1}C${x1} ${y1 + h} ${x2} ${y2 - h} ${x2} ${y2}`; pts = [...Array(25)].map((_, q) => curve([x1, y1], [x1, y1 + h], [x2, y2 - h], [x2, y2], q / 24)); }
      const f = fx.links[x], c = hueOf(r), solid = w.dash === '1 0', knot = !k.side && (m.L.k || []).includes(k.w), out = this.clear(m, p, k);
      return { d, pts, knot, plain: knot ? [] : strand(d, w.k, false, w.e), art: out ? strand(d, w.k, true, c) : [], fw: { brass: 9, moon: 8 }[w.k] || 12.5, fi: { brass: 6, moon: 5 }[w.k] || 9.5, side: !!k.side, on: out ? 1 : 0, c0: c[0], c1: c[1], c2: c[2], sw: solid ? 2.6 : w.k === 'clay' ? 3.4 : 8.6, sx: solid || w.k === 'clay' ? -1.6 : 0, flow: f ? `${f.back ? 'wolf' : 'flow'}${z} ${f.belt ? 0.35 : HOP}s ${sec(f.d)} ease-in-out both` : 'none', fade: f ? `show${z} .3s ${sec(f.d + (f.belt ? 0.3 : HOP))} both` : 'none' };
    });
    (m.L.k || []).forEach((g) => { // a knothole: every branch here that has no letter yet goes in at the top and comes out at the bottom
      const ls = m.links.filter((k) => k.w === g && !k.side && !this.clear(m, p, k)); if (!ls.length) return;
      const all = m.links.filter((k) => k.w === g && !k.side && !m.L.g.some(([a, b]) => m.root(a, b) === m.root(k.w, k.i))), mid = (r, i) => X(r, i) + T / 2, xs = all.flatMap((k) => [mid(g, k.i), mid(g + 1, k.j)]), avg = xs.reduce((a, b) => a + b, 0) / xs.length;
      const y1 = Y(g) + T - 5, y2 = Y(g + 1) + 3, ky = (y1 + y2) / 2, ry = Math.min(15, (y2 - y1) * 0.29), rx = ry * 1.45;
      const past = m.links.filter((k) => k.w === g && !k.side && !all.includes(k)).map((k) => (mid(g, k.i) + mid(g + 1, k.j)) / 2), room = (x) => Math.min(rx + 9, ...past.map((q) => Math.abs(q - x)));
      const kx = [...Array(41)].map((_, q) => avg + (q % 2 ? 1 : -1) * Math.ceil(q / 2) * 6).filter((x) => x > 45 && x < 345).reduce((a, x) => (room(x) > room(a) + 0.5 ? x : a), avg), // beside the branches that are already out, not on top of them
         n = (x) => x.toFixed(1);
      const stub = (x, y, s) => { const e = kx + Math.max(-rx * 0.62, Math.min(rx * 0.62, (x - kx) * 0.22)), h = (ky - y) * 0.75; return strand(`M${n(x)} ${n(y)}C${n(x)} ${n(y + h)} ${n(e + (x - e) * 0.55)} ${n(ky - s * ry * 0.5)} ${n(e)} ${n(ky - s * ry * 0.3)}`, w.k, false, w.e); };
      const ring = (a, b, fill, stroke, sw, o = 1, dx = 0, dy = 0) => ({ d: `M${n(kx - a + dx)} ${n(ky + dy)}a${n(a)} ${n(b)} 0 1 0 ${n(2 * a)} 0a${n(a)} ${n(b)} 0 1 0 ${n(-2 * a)} 0Z`, fill, stroke, w: sw, o, low: 0 });
      const [rim, shine, deep] = w.k === 'wood' ? ['#9A6233', '#D9A266', '#6B4020'] : w.k === 'moon' ? ['#9188C8', '#D8D2F6', '#4A3F80'] : w.k === 'brass' ? ['#B97E40', '#F2D08A', '#5E3B16'] : [w.e[1], w.e[2], w.e[1]];
      threads.push({ d: '', pts: [], side: true, hole: g, on: 0, art: [], flow: 'none', fade: 'none', c0: 'none', c1: 'none', fw: 0, fi: 0, plain: [
        ...[...new Set(ls.map((k) => k.i))].flatMap((i) => stub(mid(g, i), y1, 1)), ...[...new Set(ls.map((k) => k.j))].flatMap((j) => stub(mid(g + 1, j), y2, -1)),
        ring(rx, ry, '#2A1408', 'none', 0, 0.28, 0, 3), ring(rx, ry, rim, '#3A2010', 1.6), ring(rx * 0.86, ry * 0.84, 'none', shine, 1.4, 0.9, -0.5, -0.6), ring(rx * 0.74, ry * 0.7, deep, '#3A2010', 1.2), ring(rx * 0.58, ry * 0.52, '#1E0E06', '#2F190B', 1.2),
        ring(rx * 0.1, rx * 0.1, '#FFE07A', 'none', 0, 1, -rx * 0.2, 0.4), ring(rx * 0.1, rx * 0.1, '#FFE07A', 'none', 0, 1, rx * 0.2, 0.4), ring(rx * 0.045, rx * 0.07, '#1E0E06', 'none', 0, 1, -rx * 0.18, 0.4), ring(rx * 0.045, rx * 0.07, '#1E0E06', 'none', 0, 1, rx * 0.18, 0.4)] });
    });
    fx.fly.forEach((f) => { const x1 = X(f.w, f.i) + T / 2, y1 = Y(f.w) + 20, x2 = X(B, f.j) + 20, y2 = 542; beads.push({ v: m.ws[B][f.j], c: '#D98A0B', hi: '#FFE07A', pts: [0, 0.2, 0.4, 0.6, 0.8, 1].map((q, n) => { const [x, y] = curve([x1, y1], [x1 + 40, y1 - 50], [x2 + 30, y2 - 120], [x2, y2], q ** 1.6); return `--p${n}: ${(x - 15).toFixed(1)}px, ${(y - 15).toFixed(1)}px`; }).join('; '), an: `bead${z} .8s ${sec(f.at)} linear both` }); });
    const spent = this.spent(m, p), key = (c) => { const off = spent.has(c); return { k: c, press: () => this.put(c), off: off ? 'true' : 'false', look: off ? 'grayscale(1)' : 'none', dim: off ? 0.38 : 1, ink: off ? '#4A4A4A' : w.ink, label: off ? c + ', no more in this puzzle' : c }; }, at = FINDS.findIndex((f) => f >= s.lv), c = at > -1 && at < 3 ? find(s.w, at) : -1, left = at > -1 ? FINDS[at] - s.lv : 0, ev = s.dp && s.dp.t ? this.events().find((x) => x.id === s.dp.id) : null, evc = s.dp && s.dp.t ? (s.dp.t === 's' ? SEASONS.find((x) => x.id === s.dp.id[0]).c : CUP) : -1, tip = !(s.dp && s.dp.t) && s.lv === 0 && OWN[w.k] && !s.seen.includes(s.w) && !p.won && !this.auto && (!s.dp || !s.w || dayWorld(s.dp.n) === s.w) && TIPS[w.k], mute = m.ws.every((t, r) => [...t].every((_, i) => m.cog[m.root(r, i)] || m.L.g.some(([a, b]) => m.root(a, b) === m.root(r, i)) || r === B)) && p.sel[0] !== B;
    const sel = p.sel[0] * 10 + p.sel[1], tray = !p.won && p.sel[0] !== B && m.mate[sel] !== undefined, fly = !p.won && m.rocky && p.sel[0] !== B, held = {}; m.L.w.forEach((t, r) => [...t].forEach((_, i) => { const c = p.val[m.root(r, i)]; if (c) held[c] = true; }));
    const row = (n, per) => (i) => { const r = Math.floor(i / per), k = Math.min(per, n - r * per); return [i - r * per - (k - 1) / 2, r]; };
    v.bars = (m.L.j || []).map(([r, i]) => ({ x: X(r, i) - 4, y: Y(r) - 4, w: X(r, i + 1) - X(r, i) + T + 8, h: T + 7 }));
    v.sweets = !tray ? [] : this.sweets(m).map((q, i, all) => { const per = all.length > 4 ? 3 : 2, [a, b] = row(all.length, per)(i), off = this.lock(m, p, q.w, q.i) && this.lock(m, p, q.w, q.i + 1), on = !off && m.L.j.some(([w2, i2]) => p.val[m.root(w2, i2)] === q.t[0] && p.val[m.root(w2, i2 + 1)] === q.t[1]); return { a: q.t[0], b: q.t[1], x: 195 + a * 118 - 53, y: 592 + b * 68, dim: off ? 0.3 : on ? 0.55 : 1, off: off ? 'true' : 'false', label: 'Pair ' + q.t.split('').join(' ') + (off ? ', used up' : ''), press: () => this.stick(q.t) }; });
    v.rocks = !fly ? [] : this.rocks(m).map((c, i, all) => { const per = Math.ceil(all.length / 2), gap = Math.min(58, 372 / per), z = Math.min(52, gap - 3), [a, b] = row(all.length, per)(i), off = spent.has(c); return { k: c, x: 195 + a * gap - z / 2, y: 592 + b * 66 + (52 - z) / 2, z, fs: z < 44 ? 24 : 27, an: `hover 3.6s ${(-(i * 1.37) % 3.6).toFixed(2)}s ease-in-out infinite`, dim: off ? 0 : held[c] ? 0.28 : 1, off: off ? 'true' : 'false', label: off ? c + ', used up' : held[c] ? c + ', on the board' : c, press: () => this.put(c) }; });
    v.labInk = { brass: '#FFE3A8', moon: '#FFFFFF' }[w.k] || w.ink;
    this.lines = threads.filter((t) => !t.side).map((t, x) => ({ x, on: !!t.on, pts: t.pts, c: [t.c0, t.c1, t.c2] })); // for the bubble
    const worth = good[B] || p.won || !this.first(s) ? 0 : this.blanks(m, p) * EARLY_PAY;
    Object.assign(v, { worth: !!worth, extra: worth ? letters('+' + worth, w.k, 349, 558.5, 23, 46) : [], bonusDone: !!good[B], bonusLabel: good[B] ? 'Bonus word solved' : 'Bonus word' + (worth ? '. Solve it first for ' + worth + ' extra buttons and a rosette' : ''), guess: () => { if (!good[B] && !p.won) this.up({ p: { ...p, msg: '', cog: null, sel: [B, Math.max(0, [...m.ws[B]].findIndex((_, i) => !p.val[m.root(B, i)]))] } }); } });
    const shop = this.state.shop, K = shop && SHOP[shop];
    Object.assign(v, { shop: !!K && !p.won, shopH: '', shopPic: '', shopNote: '', offers: [], shut: () => {} });
    if (v.shop) this.shopVals(v, s, shop, K);
    const gift = s.dp && GIFTS.find(([d]) => d > s.streak), won = s.dp && p.got !== false && p.got !== undefined ? p.got : null;
    Object.assign(v, { board: A['b-' + w.k], title: m.L.t, yarn: letters(m.L.t, w.k, 195, 116.5, 37, 344), rim: { candy: 'drop-shadow(0 0 1px #6E0F33) drop-shadow(0 0 1px #6E0F33)', ice: 'drop-shadow(0 0 1px #1F4F6E)' }[w.k] || 'none', btn: 'img/btn-' + w.k + '.webp', btnInk: v.labInk, ink: w.ink, on: w.on, os: w.on === '#FFFFFF' ? 'rgba(0,0,0,.45)' : 'rgba(255,255,255,.5)', e0: w.e[0], e1: w.e[1], e2: w.e[2], dash: w.dash, cells, threads, beads,
      status: p.msg || (s.dp ? (s.dp.t === 's' ? SEASONS.find((x) => x.id === s.dp.id[0]).n : s.dp.t ? 'Weekend puzzle' : 'Daily puzzle') : s.lv > 19 ? 'Star level' : 'Level ' + (s.lv + 1)),
      starred: !s.dp && p.won, shone: [0, 1, 2, 3].slice(0, p.early ? 4 : 3).map((i) => { const on = i < (p.shone ? KEPT(p) : 3) || i > 2; return { img: i > 2 ? A['z-star'] : v.a.star, look: on ? SKY : 'brightness(0)', a: on ? 1 : 0.16, z: i > 2 ? 68 : i === 1 ? 62 : 50, an: on ? `popa .5s ${(0.45 + i * 0.22).toFixed(2)}s both` : 'none' }; }), shoneLabel: (p.shone ? KEPT(p) : 3) + ' of 3 stars' + (p.early ? ' and a rosette for the bonus word' : ''),
      live: s.dp || p.won || p.msg ? null : [0, 1, 2, 3].slice(0, p.early && !this.state.wait ? 4 : 3).map((i) => ({ i, img: i > 2 ? A['z-star'] : v.a.star, on: i > 2 || i < KEPT(p) ? 1 : 0, z: i > 2 ? 27 : 21, d: i > 2 ? -3 : 0 })), liveLabel: KEPT(p) + ' of 3 stars' + (p.early ? ' and a rosette' : ''), cardH: s.dp ? 304 : 358,  tip: !!tip, tipH: tip ? tip.h : '', tipA: tip ? tip.a : '', tipB: tip ? tip.b : '', tipC: tip ? tip.c : '', tipGo: tip ? tip.go : '', shutTip: () => this.up({ seen: [...s.seen, s.w] }), keys: !mute && !tray && !fly, mute, typing: !p.won, won: p.won, sheet: p.fx || this.touched ? 'upa .5s ease-out both' : 'none',
      k1: [...'QWERTYUIOP'].map(key), k2: [...'ASDFGHJKL'].map(key), k3: [...'ZXCVBNM'].map(key), hint: () => this.hint(), undo: () => this.undo(), check: () => this.check(), hints: s.hints || '+', checks: s.checks || '+',
      theme: m.L.h, result: 'Bonus word ' + m.ws[B] + (p.early ? ' found first' : '') + (p.used ? ', ' + p.used + (p.used > 1 ? ' hints' : ' hint') : ', no hints'), earn: p.earn || 0, ...this.wonVals(s, p, { gift, won, c, left, ev, evc, k: w.k }), next: () => this.next(), nextText: s.dp || s.lv > 18 ? 'Done' : 'Next level',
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
const game = new Component({}), view = kids(document.getElementById('screen').content, document.getElementById('scene'), null);
const ready = (u) => { const i = new Image(); i.src = u; if (i.decode) i.decode().catch(() => {}); return i; };
const need = () => { const s = game.g(); [s.w, ...(['back', 'note'].includes(s.screen) || s.turned ? [0] : []), ...(s.screen === 'daily' ? [game.dayW(dayNo(), s)] : [])].forEach((i) => { const k = W[i].k; if (!worlds[k]) worlds[k] = ['img/letters-' + k + '.webp', 'img/btn-' + k + '.webp'].map(ready); }); }; // a world's letters and buttons are fetched on the way to it
let queued = false, shown = '';
function paint() {
  queued = false; if (typeof started !== 'undefined' && started) need(); const v = game.renderVals(); view.forEach((k) => k.update(v));
  const pic = v.isMap ? v.a.world : v.isHome ? v.a.room : v.isPlay || v.isNote ? v.board : v.isBack ? v.quiltBack : v.trail;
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
