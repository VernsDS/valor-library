--[[
    ValorLIB v3.0 - High-Performance Modern Obsidian x Liquid-Glass Roblox UI Library
    made by developer Valor

    Architecture & Upgrades (v3.0):
      - Built-in Native 3D ViewportFrame VALOR Loading Screen (configurable 4s-12s, pure fade-out -> instant UI mount, 0 MB leftover RAM)
      - Optional Custom Sprite Sheet Asset support (LoadSpriteAsset = "rbxassetid://...")
      - Obsidian-inspired Double-Stroke Vivid Edge Outlines + Real 9-Slice Soft Drop Shadows
      - Zero-RAM-Leak Tween Manager (cancels previous tweens per instance) + Single Unified RenderStepped Loop
      - Top Floating Watermark Bar only (compact, centered, zero stretch)
      - Default Opening Tab: Account / Profile Overview (Avatar, DisplayName, @Username, Joined Date, Live Session Timer)
      - Dynamic Auto-Resizing Window Height per Tab/SubTab (smoothly shrinks/expands)
      - Redesigned Sonner-style Stacked Glass Notifications with Shadows & Smooth Collapse
      - Toggleable "UI Color Animations" option + 5 Live Themes + Full Working Config Save/Load/Restore
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local StatsService = game:GetService("Stats")

local LocalPlayer = Players.LocalPlayer

-- Embedded 1,700+ Lucide Icons dictionary (100% standalone, zero external dependencies)
local LucideIcons = {
	["a-arrow-down"] = "rbxassetid://92867583610071",
	["a-arrow-up"] = "rbxassetid://132318504999733",
	["a-large-small"] = "rbxassetid://111491496660216",
	["accessibility"] = "rbxassetid://114029945302017",
	["activity"] = "rbxassetid://94212016861936",
	["air-vent"] = "rbxassetid://81517226012329",
	["airplay"] = "rbxassetid://115020759309179",
	["alarm-clock-check"] = "rbxassetid://76437352099157",
	["alarm-clock-minus"] = "rbxassetid://77364179863205",
	["alarm-clock-off"] = "rbxassetid://97904885874823",
	["alarm-clock-plus"] = "rbxassetid://80468822979214",
	["alarm-clock"] = "rbxassetid://126259032907535",
	["alarm-smoke"] = "rbxassetid://96965448419685",
	["album"] = "rbxassetid://127358331163602",
	["align-center-horizontal"] = "rbxassetid://81570549209434",
	["align-center-vertical"] = "rbxassetid://118470463752466",
	["align-end-horizontal"] = "rbxassetid://139502909745427",
	["align-end-vertical"] = "rbxassetid://96528869059554",
	["align-horizontal-distribute-center"] = "rbxassetid://97220086126656",
	["align-horizontal-distribute-end"] = "rbxassetid://106128590702022",
	["align-horizontal-distribute-start"] = "rbxassetid://76074660002997",
	["align-horizontal-justify-center"] = "rbxassetid://75732302772427",
	["align-horizontal-justify-end"] = "rbxassetid://129167626402283",
	["align-horizontal-justify-start"] = "rbxassetid://130161830325281",
	["align-horizontal-space-around"] = "rbxassetid://91646106782950",
	["align-horizontal-space-between"] = "rbxassetid://103886093046990",
	["align-start-horizontal"] = "rbxassetid://125674804697729",
	["align-start-vertical"] = "rbxassetid://105020230154823",
	["align-vertical-distribute-center"] = "rbxassetid://93791183635525",
	["align-vertical-distribute-end"] = "rbxassetid://139354223511433",
	["align-vertical-distribute-start"] = "rbxassetid://74961997822126",
	["align-vertical-justify-center"] = "rbxassetid://134754696166569",
	["align-vertical-justify-end"] = "rbxassetid://92569381441969",
	["align-vertical-justify-start"] = "rbxassetid://99692844572718",
	["align-vertical-space-around"] = "rbxassetid://96206012459190",
	["align-vertical-space-between"] = "rbxassetid://124998077349706",
	["ambulance"] = "rbxassetid://78599995190651",
	["ampersand"] = "rbxassetid://75272915739209",
	["ampersands"] = "rbxassetid://126947193455996",
	["amphora"] = "rbxassetid://137370389604364",
	["anchor"] = "rbxassetid://92181172123618",
	["angry"] = "rbxassetid://74237056000103",
	["annoyed"] = "rbxassetid://80064369052011",
	["antenna"] = "rbxassetid://99628923540956",
	["anvil"] = "rbxassetid://100203029845919",
	["aperture"] = "rbxassetid://83396154449972",
	["app-window-mac"] = "rbxassetid://79587216113811",
	["app-window"] = "rbxassetid://93142176757189",
	["apple"] = "rbxassetid://104349242902442",
	["archive-restore"] = "rbxassetid://78956681942188",
	["archive-x"] = "rbxassetid://75830115088395",
	["archive"] = "rbxassetid://122180020814574",
	["armchair"] = "rbxassetid://105384358373973",
	["arrow-big-down-dash"] = "rbxassetid://137987229582002",
	["arrow-big-down"] = "rbxassetid://81081164158885",
	["arrow-big-left-dash"] = "rbxassetid://97827621354677",
	["arrow-big-left"] = "rbxassetid://85973092492641",
	["arrow-big-right-dash"] = "rbxassetid://117825834972403",
	["arrow-big-right"] = "rbxassetid://82960676755590",
	["arrow-big-up-dash"] = "rbxassetid://99260194327483",
	["arrow-big-up"] = "rbxassetid://93136954756149",
	["arrow-down-0-1"] = "rbxassetid://120961896217875",
	["arrow-down-1-0"] = "rbxassetid://93474255891850",
	["arrow-down-a-z"] = "rbxassetid://99554596207900",
	["arrow-down-from-line"] = "rbxassetid://132045845807798",
	["arrow-down-left"] = "rbxassetid://102899325237364",
	["arrow-down-narrow-wide"] = "rbxassetid://129105261655061",
	["arrow-down-right"] = "rbxassetid://123109928624974",
	["arrow-down-to-dot"] = "rbxassetid://101675355931221",
	["arrow-down-to-line"] = "rbxassetid://87050478931254",
	["arrow-down-up"] = "rbxassetid://85780258549577",
	["arrow-down-wide-narrow"] = "rbxassetid://88461733425991",
	["arrow-down-z-a"] = "rbxassetid://76115279362232",
	["arrow-down"] = "rbxassetid://98764963621439",
	["arrow-left-from-line"] = "rbxassetid://87857914437603",
	["arrow-left-right"] = "rbxassetid://131324733048447",
	["arrow-left-to-line"] = "rbxassetid://118645136026970",
	["arrow-left"] = "rbxassetid://102531941843733",
	["arrow-right-from-line"] = "rbxassetid://74073639809355",
	["arrow-right-left"] = "rbxassetid://77015754304300",
	["arrow-right-to-line"] = "rbxassetid://78632510329852",
	["arrow-right"] = "rbxassetid://113692007244654",
	["arrow-up-0-1"] = "rbxassetid://105257823943016",
	["arrow-up-1-0"] = "rbxassetid://134175521693798",
	["arrow-up-a-z"] = "rbxassetid://77763416595160",
	["arrow-up-down"] = "rbxassetid://81019887641527",
	["arrow-up-from-dot"] = "rbxassetid://124408496673275",
	["arrow-up-from-line"] = "rbxassetid://95777664626453",
	["arrow-up-left"] = "rbxassetid://123490598231261",
	["arrow-up-narrow-wide"] = "rbxassetid://73006024672636",
	["arrow-up-right"] = "rbxassetid://129280608535523",
	["arrow-up-to-line"] = "rbxassetid://108818207813537",
	["arrow-up-wide-narrow"] = "rbxassetid://87437426951568",
	["arrow-up-z-a"] = "rbxassetid://107546173611884",
	["arrow-up"] = "rbxassetid://89282378235317",
	["arrows-up-from-line"] = "rbxassetid://133710016938621",
	["asterisk"] = "rbxassetid://88552752106723",
	["at-sign"] = "rbxassetid://79059152889146",
	["atom"] = "rbxassetid://73167696981648",
	["audio-lines"] = "rbxassetid://70930641819242",
	["audio-waveform"] = "rbxassetid://86462036665209",
	["award"] = "rbxassetid://132740088158419",
	["axe"] = "rbxassetid://132405197863294",
	["axis-3d"] = "rbxassetid://122438676546804",
	["baby"] = "rbxassetid://93472926933440",
	["backpack"] = "rbxassetid://140420225386018",
	["badge-alert"] = "rbxassetid://101829200081951",
	["badge-cent"] = "rbxassetid://133345018873154",
	["badge-check"] = "rbxassetid://76078495178149",
	["badge-dollar-sign"] = "rbxassetid://127139803581141",
	["badge-euro"] = "rbxassetid://120016477674659",
	["badge-indian-rupee"] = "rbxassetid://75659682309981",
	["badge-info"] = "rbxassetid://131995373201472",
	["badge-japanese-yen"] = "rbxassetid://99081574588615",
	["badge-minus"] = "rbxassetid://140321561183881",
	["badge-percent"] = "rbxassetid://121359224294885",
	["badge-plus"] = "rbxassetid://100325578561866",
	["badge-pound-sterling"] = "rbxassetid://119688217279444",
	["badge-question-mark"] = "rbxassetid://121464963737502",
	["badge-russian-ruble"] = "rbxassetid://108839463659864",
	["badge-swiss-franc"] = "rbxassetid://91447608372740",
	["badge-turkish-lira"] = "rbxassetid://137839965873529",
	["badge-x"] = "rbxassetid://122931434733842",
	["badge"] = "rbxassetid://116620312917084",
	["baggage-claim"] = "rbxassetid://86922213051957",
	["ban"] = "rbxassetid://90767043015246",
	["banana"] = "rbxassetid://140713420056179",
	["bandage"] = "rbxassetid://129660129590770",
	["banknote-arrow-down"] = "rbxassetid://139366449345199",
	["banknote-arrow-up"] = "rbxassetid://133758343082529",
	["banknote-x"] = "rbxassetid://95348701438065",
	["banknote"] = "rbxassetid://104840231536668",
	["barcode"] = "rbxassetid://118473018143689",
	["barrel"] = "rbxassetid://130647115622774",
	["baseline"] = "rbxassetid://124677132511270",
	["bath"] = "rbxassetid://76031400297942",
	["battery-charging"] = "rbxassetid://80139357470047",
	["battery-full"] = "rbxassetid://70906718268972",
	["battery-low"] = "rbxassetid://139659256984314",
	["battery-medium"] = "rbxassetid://105934079398915",
	["battery-plus"] = "rbxassetid://91931341486966",
	["battery-warning"] = "rbxassetid://115230083817257",
	["battery"] = "rbxassetid://70765800346189",
	["beaker"] = "rbxassetid://80902539995520",
	["bean-off"] = "rbxassetid://98164436608714",
	["bean"] = "rbxassetid://89491967076869",
	["bed-double"] = "rbxassetid://73820193212911",
	["bed-single"] = "rbxassetid://113423940880634",
	["bed"] = "rbxassetid://97726529032925",
	["beef"] = "rbxassetid://105850162318915",
	["beer-off"] = "rbxassetid://120333134736361",
	["beer"] = "rbxassetid://116404978807744",
	["bell-dot"] = "rbxassetid://93161277118810",
	["bell-electric"] = "rbxassetid://100277767266983",
	["bell-minus"] = "rbxassetid://126334890449727",
	["bell-off"] = "rbxassetid://78560046118930",
	["bell-plus"] = "rbxassetid://77014333795836",
	["bell-ring"] = "rbxassetid://94612128913941",
	["bell"] = "rbxassetid://97392696311902",
	["between-horizontal-end"] = "rbxassetid://81602774794322",
	["between-horizontal-start"] = "rbxassetid://76112384929846",
	["between-vertical-end"] = "rbxassetid://72817612571631",
	["between-vertical-start"] = "rbxassetid://85278312190301",
	["biceps-flexed"] = "rbxassetid://82004462003936",
	["bike"] = "rbxassetid://102930322246035",
	["binary"] = "rbxassetid://91751953950088",
	["binoculars"] = "rbxassetid://101460003267896",
	["biohazard"] = "rbxassetid://95956532900432",
	["bird"] = "rbxassetid://132284145117371",
	["birdhouse"] = "rbxassetid://83999157401433",
	["bitcoin"] = "rbxassetid://95459240442938",
	["blend"] = "rbxassetid://111679612185257",
	["blinds"] = "rbxassetid://71164165283925",
	["blocks"] = "rbxassetid://72212693357737",
	["bluetooth-connected"] = "rbxassetid://96315134002985",
	["bluetooth-off"] = "rbxassetid://80600044218117",
	["bluetooth-searching"] = "rbxassetid://100673019606426",
	["bluetooth"] = "rbxassetid://90506573139443",
	["bold"] = "rbxassetid://116141470019166",
	["bolt"] = "rbxassetid://102881251417484",
	["bomb"] = "rbxassetid://139223800924636",
	["bone"] = "rbxassetid://111242153474115",
	["book-a"] = "rbxassetid://104067275658465",
	["book-alert"] = "rbxassetid://124159928044853",
	["book-audio"] = "rbxassetid://109208148317037",
	["book-check"] = "rbxassetid://115999656081696",
	["book-copy"] = "rbxassetid://108543407492005",
	["book-dashed"] = "rbxassetid://127430784795958",
	["book-down"] = "rbxassetid://101011730128222",
	["book-headphones"] = "rbxassetid://108670200799574",
	["book-heart"] = "rbxassetid://112788845135284",
	["book-image"] = "rbxassetid://80808285757226",
	["book-key"] = "rbxassetid://116024426170705",
	["book-lock"] = "rbxassetid://118765061220571",
	["book-marked"] = "rbxassetid://73211024251780",
	["book-minus"] = "rbxassetid://112724962046282",
	["book-open-check"] = "rbxassetid://130848362492667",
	["book-open-text"] = "rbxassetid://100629528672195",
	["book-open"] = "rbxassetid://129845326810392",
	["book-plus"] = "rbxassetid://140267785051233",
	["book-text"] = "rbxassetid://94011772484232",
	["book-type"] = "rbxassetid://97817304725443",
	["book-up-2"] = "rbxassetid://130161620853665",
	["book-up"] = "rbxassetid://98640174079190",
	["book-user"] = "rbxassetid://128489189240523",
	["book-x"] = "rbxassetid://118754548186537",
	["book"] = "rbxassetid://125383279695672",
	["bookmark-check"] = "rbxassetid://93940443347986",
	["bookmark-minus"] = "rbxassetid://96807096039910",
	["bookmark-plus"] = "rbxassetid://121469724491615",
	["bookmark-x"] = "rbxassetid://112272342584706",
	["bookmark"] = "rbxassetid://121093149326239",
	["boom-box"] = "rbxassetid://99901322535868",
	["bot-message-square"] = "rbxassetid://96145330292478",
	["bot-off"] = "rbxassetid://140417690560013",
	["bot"] = "rbxassetid://80451686744860",
	["bottle-wine"] = "rbxassetid://131675403196921",
	["bow-arrow"] = "rbxassetid://124089655150375",
	["box"] = "rbxassetid://101768155599700",
	["boxes"] = "rbxassetid://136372617578355",
	["braces"] = "rbxassetid://117761094704041",
	["brackets"] = "rbxassetid://74368995728099",
	["brain-circuit"] = "rbxassetid://70547962410202",
	["brain-cog"] = "rbxassetid://132039205501538",
	["brain"] = "rbxassetid://92424107303177",
	["brick-wall-fire"] = "rbxassetid://92980588705520",
	["brick-wall-shield"] = "rbxassetid://75954432775071",
	["brick-wall"] = "rbxassetid://112878522258821",
	["briefcase-business"] = "rbxassetid://129135125207283",
	["briefcase-conveyor-belt"] = "rbxassetid://108665725653714",
	["briefcase-medical"] = "rbxassetid://119917756334087",
	["briefcase"] = "rbxassetid://96754188164225",
	["bring-to-front"] = "rbxassetid://132975903553748",
	["brush-cleaning"] = "rbxassetid://71728977448805",
	["brush"] = "rbxassetid://127035535799640",
	["bubbles"] = "rbxassetid://106183424168227",
	["bug-off"] = "rbxassetid://88020025049245",
	["bug-play"] = "rbxassetid://80107955888092",
	["bug"] = "rbxassetid://83626408925438",
	["building-2"] = "rbxassetid://77873775611951",
	["building"] = "rbxassetid://110616258983082",
	["bus-front"] = "rbxassetid://89863432456045",
	["bus"] = "rbxassetid://133798469717463",
	["cable-car"] = "rbxassetid://128643682205596",
	["cable"] = "rbxassetid://128449944504901",
	["cake-slice"] = "rbxassetid://136769828413242",
	["cake"] = "rbxassetid://103131590503275",
	["calculator"] = "rbxassetid://74915716529646",
	["calendar-1"] = "rbxassetid://98458364171044",
	["calendar-arrow-down"] = "rbxassetid://108415736543437",
	["calendar-arrow-up"] = "rbxassetid://70574654109118",
	["calendar-check-2"] = "rbxassetid://120231170248276",
	["calendar-check"] = "rbxassetid://71551019465748",
	["calendar-clock"] = "rbxassetid://119132152594595",
	["calendar-cog"] = "rbxassetid://122402172360287",
	["calendar-days"] = "rbxassetid://99072017568595",
	["calendar-fold"] = "rbxassetid://117368871270394",
	["calendar-heart"] = "rbxassetid://88839008103676",
	["calendar-minus-2"] = "rbxassetid://98846170279891",
	["calendar-minus"] = "rbxassetid://137354318924383",
	["calendar-off"] = "rbxassetid://109726151749217",
	["calendar-plus-2"] = "rbxassetid://112264562093883",
	["calendar-plus"] = "rbxassetid://125266115249843",
	["calendar-range"] = "rbxassetid://103641849247576",
	["calendar-search"] = "rbxassetid://92010083223634",
	["calendar-sync"] = "rbxassetid://78082218499697",
	["calendar-x-2"] = "rbxassetid://107518051061147",
	["calendar-x"] = "rbxassetid://106703374806500",
	["calendar"] = "rbxassetid://114792700814035",
	["camera-off"] = "rbxassetid://81057636835256",
	["camera"] = "rbxassetid://79950339943067",
	["candy-cane"] = "rbxassetid://71689468772492",
	["candy-off"] = "rbxassetid://110232752314832",
	["candy"] = "rbxassetid://107812129154678",
	["cannabis"] = "rbxassetid://98792006538601",
	["captions-off"] = "rbxassetid://105223545364193",
	["captions"] = "rbxassetid://104960225031445",
	["car-front"] = "rbxassetid://87380942739063",
	["car-taxi-front"] = "rbxassetid://122455403384057",
	["car"] = "rbxassetid://121065933462582",
	["caravan"] = "rbxassetid://120070979471783",
	["card-sim"] = "rbxassetid://134490550095771",
	["carrot"] = "rbxassetid://119118221444304",
	["case-lower"] = "rbxassetid://129303130603241",
	["case-sensitive"] = "rbxassetid://125410273293056",
	["case-upper"] = "rbxassetid://111633433531325",
	["cassette-tape"] = "rbxassetid://137065788934157",
	["cast"] = "rbxassetid://98202245922071",
	["castle"] = "rbxassetid://119275077187784",
	["cat"] = "rbxassetid://124252153404931",
	["cctv"] = "rbxassetid://99979894766624",
	["chart-area"] = "rbxassetid://123446436762366",
	["chart-bar-big"] = "rbxassetid://72336824986044",
	["chart-bar-decreasing"] = "rbxassetid://107217459044963",
	["chart-bar-increasing"] = "rbxassetid://88268905998571",
	["chart-bar-stacked"] = "rbxassetid://98478751113024",
	["chart-bar"] = "rbxassetid://105389816384108",
	["chart-candlestick"] = "rbxassetid://125676898615697",
	["chart-column-big"] = "rbxassetid://98598733210787",
	["chart-column-decreasing"] = "rbxassetid://73586137373563",
	["chart-column-increasing"] = "rbxassetid://120421615068601",
	["chart-column-stacked"] = "rbxassetid://86031449675105",
	["chart-column"] = "rbxassetid://97915995538580",
	["chart-gantt"] = "rbxassetid://88811660555940",
	["chart-line"] = "rbxassetid://101833156055618",
	["chart-network"] = "rbxassetid://104027882693561",
	["chart-no-axes-column-decreasing"] = "rbxassetid://123371717192542",
	["chart-no-axes-column-increasing"] = "rbxassetid://140383830943049",
	["chart-no-axes-column"] = "rbxassetid://94078751170351",
	["chart-no-axes-combined"] = "rbxassetid://121424233161912",
	["chart-no-axes-gantt"] = "rbxassetid://131936541106368",
	["chart-pie"] = "rbxassetid://113412261630136",
	["chart-scatter"] = "rbxassetid://108217585014571",
	["chart-spline"] = "rbxassetid://90307460742494",
	["check-check"] = "rbxassetid://95183312173858",
	["check-line"] = "rbxassetid://115122343485290",
	["check"] = "rbxassetid://93898873302694",
	["chef-hat"] = "rbxassetid://121744015002573",
	["cherry"] = "rbxassetid://139519182403183",
	["chess-bishop"] = "rbxassetid://121701705580238",
	["chess-king"] = "rbxassetid://90885687223462",
	["chess-knight"] = "rbxassetid://96467707042169",
	["chess-pawn"] = "rbxassetid://111318574652751",
	["chess-queen"] = "rbxassetid://98304702099749",
	["chess-rook"] = "rbxassetid://76223925830262",
	["chevron-down"] = "rbxassetid://134243273101015",
	["chevron-first"] = "rbxassetid://105243363790238",
	["chevron-last"] = "rbxassetid://89268452603731",
	["chevron-left"] = "rbxassetid://73780377692148",
	["chevron-right"] = "rbxassetid://92473583511724",
	["chevron-up"] = "rbxassetid://122444883127455",
	["chevrons-down-up"] = "rbxassetid://139404716013205",
	["chevrons-down"] = "rbxassetid://100524612205956",
	["chevrons-left-right-ellipsis"] = "rbxassetid://125035817741526",
	["chevrons-left-right"] = "rbxassetid://87910685945204",
	["chevrons-left"] = "rbxassetid://82617201744347",
	["chevrons-right-left"] = "rbxassetid://87149546686569",
	["chevrons-right"] = "rbxassetid://139121276490483",
	["chevrons-up-down"] = "rbxassetid://131833120209646",
	["chevrons-up"] = "rbxassetid://100467452364672",
	["chromium"] = "rbxassetid://128165143739006",
	["church"] = "rbxassetid://113714744350666",
	["cigarette-off"] = "rbxassetid://77797883078452",
	["circle-alert"] = "rbxassetid://83898160590116",
	["circle-arrow-down"] = "rbxassetid://95901860261344",
	["circle-arrow-left"] = "rbxassetid://102148876968988",
	["circle-arrow-out-down-left"] = "rbxassetid://140598097856694",
	["circle-arrow-out-down-right"] = "rbxassetid://119952801379305",
	["circle-arrow-out-up-left"] = "rbxassetid://132858212688303",
	["circle-arrow-out-up-right"] = "rbxassetid://81783743753173",
	["circle-arrow-right"] = "rbxassetid://70786767999559",
	["circle-arrow-up"] = "rbxassetid://84395128546494",
	["circle-check-big"] = "rbxassetid://93202927221730",
	["circle-check"] = "rbxassetid://85262178816537",
	["circle-chevron-down"] = "rbxassetid://137069490345718",
	["circle-chevron-left"] = "rbxassetid://130250009740827",
	["circle-chevron-right"] = "rbxassetid://125943696958495",
	["circle-chevron-up"] = "rbxassetid://111223574026321",
	["circle-dashed"] = "rbxassetid://126799443883746",
	["circle-divide"] = "rbxassetid://106398997754208",
	["circle-dollar-sign"] = "rbxassetid://91106238890387",
	["circle-dot-dashed"] = "rbxassetid://111451232827180",
	["circle-dot"] = "rbxassetid://82947033619201",
	["circle-ellipsis"] = "rbxassetid://91687150884779",
	["circle-equal"] = "rbxassetid://95133963751438",
	["circle-fading-arrow-up"] = "rbxassetid://104648212910336",
	["circle-fading-plus"] = "rbxassetid://91847890443490",
	["circle-gauge"] = "rbxassetid://108157549473765",
	["circle-minus"] = "rbxassetid://133556159576809",
	["circle-off"] = "rbxassetid://97923456918886",
	["circle-parking-off"] = "rbxassetid://128369410981252",
	["circle-parking"] = "rbxassetid://124034962915196",
	["circle-pause"] = "rbxassetid://139337739700879",
	["circle-percent"] = "rbxassetid://133311912860256",
	["circle-play"] = "rbxassetid://120408917249739",
	["circle-plus"] = "rbxassetid://113157136350384",
	["circle-pound-sterling"] = "rbxassetid://105476153083828",
	["circle-power"] = "rbxassetid://140676030155098",
	["circle-question-mark"] = "rbxassetid://97516698664325",
	["circle-slash-2"] = "rbxassetid://136766902186549",
	["circle-slash"] = "rbxassetid://125206439913049",
	["circle-small"] = "rbxassetid://73685402843600",
	["circle-star"] = "rbxassetid://120318414957104",
	["circle-stop"] = "rbxassetid://87400503942659",
	["circle-user-round"] = "rbxassetid://95489465399880",
	["circle-user"] = "rbxassetid://136220511671311",
	["circle-x"] = "rbxassetid://76821953846248",
	["circle"] = "rbxassetid://130359823580534",
	["circuit-board"] = "rbxassetid://107695264369312",
	["citrus"] = "rbxassetid://139018222976433",
	["clapperboard"] = "rbxassetid://132660667070200",
	["clipboard-check"] = "rbxassetid://92649798577170",
	["clipboard-clock"] = "rbxassetid://123957515687745",
	["clipboard-copy"] = "rbxassetid://125851897718493",
	["clipboard-list"] = "rbxassetid://96460215958908",
	["clipboard-minus"] = "rbxassetid://107968008485671",
	["clipboard-paste"] = "rbxassetid://74382068849983",
	["clipboard-pen-line"] = "rbxassetid://77711589791615",
	["clipboard-pen"] = "rbxassetid://75290966822953",
	["clipboard-plus"] = "rbxassetid://134285318675662",
	["clipboard-type"] = "rbxassetid://89949374318028",
	["clipboard-x"] = "rbxassetid://102222456890103",
	["clipboard"] = "rbxassetid://89601995828423",
	["clock-1"] = "rbxassetid://129363225422045",
	["clock-10"] = "rbxassetid://104332695855541",
	["clock-11"] = "rbxassetid://119023205186105",
	["clock-12"] = "rbxassetid://117789618723068",
	["clock-2"] = "rbxassetid://134710777209413",
	["clock-3"] = "rbxassetid://136385631189327",
	["clock-4"] = "rbxassetid://121808839832144",
	["clock-5"] = "rbxassetid://85082019959457",
	["clock-6"] = "rbxassetid://71009733505593",
	["clock-7"] = "rbxassetid://103111188546225",
	["clock-8"] = "rbxassetid://110059272125337",
	["clock-9"] = "rbxassetid://77610027126437",
	["clock-alert"] = "rbxassetid://97157344465162",
	["clock-arrow-down"] = "rbxassetid://92349314416042",
	["clock-arrow-up"] = "rbxassetid://111484286332629",
	["clock-check"] = "rbxassetid://85231630218857",
	["clock-fading"] = "rbxassetid://93205297285245",
	["clock-plus"] = "rbxassetid://93367709263150",
	["clock"] = "rbxassetid://121808839832144",
	["closed-caption"] = "rbxassetid://99832644030788",
	["cloud-alert"] = "rbxassetid://91967273658626",
	["cloud-check"] = "rbxassetid://97318598202432",
	["cloud-cog"] = "rbxassetid://96497764065749",
	["cloud-download"] = "rbxassetid://121435581993566",
	["cloud-drizzle"] = "rbxassetid://139525315752605",
	["cloud-fog"] = "rbxassetid://76650233148776",
	["cloud-hail"] = "rbxassetid://72320462748242",
	["cloud-lightning"] = "rbxassetid://133517088924849",
	["cloud-moon-rain"] = "rbxassetid://127667837827018",
	["cloud-moon"] = "rbxassetid://71938114737914",
	["cloud-off"] = "rbxassetid://131907154501444",
	["cloud-rain-wind"] = "rbxassetid://107414583736721",
	["cloud-rain"] = "rbxassetid://105547081967408",
	["cloud-snow"] = "rbxassetid://72307126270226",
	["cloud-sun-rain"] = "rbxassetid://99041604425705",
	["cloud-sun"] = "rbxassetid://86114208148727",
	["cloud-upload"] = "rbxassetid://93307473217005",
	["cloud"] = "rbxassetid://121226497050352",
	["cloudy"] = "rbxassetid://105360479023346",
	["clover"] = "rbxassetid://74925550436750",
	["club"] = "rbxassetid://108490365816628",
	["code-xml"] = "rbxassetid://130150477351734",
	["code"] = "rbxassetid://107380207681249",
	["codepen"] = "rbxassetid://135643965971885",
	["codesandbox"] = "rbxassetid://106911852964823",
	["coffee"] = "rbxassetid://106864403231093",
	["cog"] = "rbxassetid://116544501716299",
	["coins"] = "rbxassetid://116510979641930",
	["columns-2"] = "rbxassetid://113004100221850",
	["columns-3-cog"] = "rbxassetid://121589691981064",
	["columns-3"] = "rbxassetid://115223357399375",
	["columns-4"] = "rbxassetid://130807991968419",
	["combine"] = "rbxassetid://79908476334048",
	["command"] = "rbxassetid://93648221906330",
	["compass"] = "rbxassetid://115123411028382",
	["component"] = "rbxassetid://110027788875080",
	["computer"] = "rbxassetid://77480056459407",
	["concierge-bell"] = "rbxassetid://140384259310436",
	["cone"] = "rbxassetid://97759550688437",
	["construction"] = "rbxassetid://106539489968173",
	["contact-round"] = "rbxassetid://71907624112229",
	["contact"] = "rbxassetid://75868297719012",
	["container"] = "rbxassetid://91507237573499",
	["contrast"] = "rbxassetid://112796643981497",
	["cookie"] = "rbxassetid://73159504540002",
	["cooking-pot"] = "rbxassetid://94959783129799",
	["copy-check"] = "rbxassetid://91177247988892",
	["copy-minus"] = "rbxassetid://109524509933035",
	["copy-plus"] = "rbxassetid://113618379616952",
	["copy-slash"] = "rbxassetid://93805787810390",
	["copy-x"] = "rbxassetid://106557557978061",
	["copy"] = "rbxassetid://78979572434545",
	["copyleft"] = "rbxassetid://78559055698593",
	["copyright"] = "rbxassetid://129433635747111",
	["corner-down-left"] = "rbxassetid://90473561177832",
	["corner-down-right"] = "rbxassetid://86512767702085",
	["corner-left-down"] = "rbxassetid://139876989150630",
	["corner-left-up"] = "rbxassetid://126228268096099",
	["corner-right-down"] = "rbxassetid://89237035551302",
	["corner-right-up"] = "rbxassetid://112851237026705",
	["corner-up-left"] = "rbxassetid://84669279763024",
	["corner-up-right"] = "rbxassetid://115099889693145",
	["cpu"] = "rbxassetid://77549309870247",
	["creative-commons"] = "rbxassetid://90408210735312",
	["credit-card"] = "rbxassetid://99163352872346",
	["croissant"] = "rbxassetid://130710485559420",
	["crop"] = "rbxassetid://116344601101413",
	["cross"] = "rbxassetid://101833377863588",
	["crosshair"] = "rbxassetid://134242818164054",
	["crown"] = "rbxassetid://127843403295538",
	["cuboid"] = "rbxassetid://75618807946111",
	["cup-soda"] = "rbxassetid://121098640829562",
	["currency"] = "rbxassetid://90551250119972",
	["cylinder"] = "rbxassetid://90569677179169",
	["dam"] = "rbxassetid://76874486231393",
	["database-backup"] = "rbxassetid://103403210984699",
	["database-zap"] = "rbxassetid://131199921258418",
	["database"] = "rbxassetid://126791525623846",
	["decimals-arrow-left"] = "rbxassetid://120198500638749",
	["decimals-arrow-right"] = "rbxassetid://118263047146797",
	["delete"] = "rbxassetid://126279426372342",
	["dessert"] = "rbxassetid://71508133278830",
	["diameter"] = "rbxassetid://97429051503783",
	["diamond-minus"] = "rbxassetid://128989071438290",
	["diamond-percent"] = "rbxassetid://107717860105959",
	["diamond-plus"] = "rbxassetid://134701163723675",
	["diamond"] = "rbxassetid://105846996304890",
	["dice-1"] = "rbxassetid://112650149591038",
	["dice-2"] = "rbxassetid://112278274566793",
	["dice-3"] = "rbxassetid://118526270626312",
	["dice-4"] = "rbxassetid://113365650364004",
	["dice-5"] = "rbxassetid://72768312430593",
	["dice-6"] = "rbxassetid://85376239182543",
	["dices"] = "rbxassetid://81268120302865",
	["diff"] = "rbxassetid://135052708609715",
	["disc-2"] = "rbxassetid://91419420404185",
	["disc-3"] = "rbxassetid://135470554736048",
	["disc-album"] = "rbxassetid://74693460404344",
	["disc"] = "rbxassetid://101908120120777",
	["divide"] = "rbxassetid://136678191878278",
	["dna-off"] = "rbxassetid://89612426361540",
	["dna"] = "rbxassetid://74007982981741",
	["dock"] = "rbxassetid://121997427160252",
	["dog"] = "rbxassetid://71920105558570",
	["dollar-sign"] = "rbxassetid://127320961224019",
	["donut"] = "rbxassetid://72204922742657",
	["door-closed-locked"] = "rbxassetid://74027613267551",
	["door-closed"] = "rbxassetid://136249099949073",
	["door-open"] = "rbxassetid://91306356501736",
	["dot"] = "rbxassetid://137321056643916",
	["download"] = "rbxassetid://134814648082393",
	["drafting-compass"] = "rbxassetid://99701976182841",
	["drama"] = "rbxassetid://110297795801577",
	["dribbble"] = "rbxassetid://80231809663849",
	["drill"] = "rbxassetid://108644821412796",
	["drone"] = "rbxassetid://117299095794783",
	["droplet-off"] = "rbxassetid://119365002225172",
	["droplet"] = "rbxassetid://100597455015098",
	["droplets"] = "rbxassetid://140111846025180",
	["drum"] = "rbxassetid://136979060344890",
	["drumstick"] = "rbxassetid://104662462521709",
	["dumbbell"] = "rbxassetid://80277236776212",
	["ear-off"] = "rbxassetid://87421916192807",
	["ear"] = "rbxassetid://121894949934209",
	["earth-lock"] = "rbxassetid://88814147073745",
	["earth"] = "rbxassetid://76231597751076",
	["eclipse"] = "rbxassetid://114829622118222",
	["egg-fried"] = "rbxassetid://90622538210545",
	["egg-off"] = "rbxassetid://92288321309285",
	["egg"] = "rbxassetid://117851493400222",
	["ellipsis-vertical"] = "rbxassetid://117978708573781",
	["ellipsis"] = "rbxassetid://140019550645825",
	["equal-approximately"] = "rbxassetid://105382689698323",
	["equal-not"] = "rbxassetid://76864449458032",
	["equal"] = "rbxassetid://123467780715624",
	["eraser"] = "rbxassetid://133957773112410",
	["ethernet-port"] = "rbxassetid://75391715149314",
	["euro"] = "rbxassetid://72229646524456",
	["ev-charger"] = "rbxassetid://97906158859623",
	["expand"] = "rbxassetid://137492887754537",
	["external-link"] = "rbxassetid://129331830773832",
	["eye-closed"] = "rbxassetid://111063268625789",
	["eye-off"] = "rbxassetid://135928786788378",
	["eye"] = "rbxassetid://100033680381365",
	["facebook"] = "rbxassetid://72098528632192",
	["factory"] = "rbxassetid://102170024318039",
	["fan"] = "rbxassetid://78391400440696",
	["fast-forward"] = "rbxassetid://121615540167909",
	["feather"] = "rbxassetid://91872927606406",
	["fence"] = "rbxassetid://123451565578029",
	["ferris-wheel"] = "rbxassetid://79729205796176",
	["figma"] = "rbxassetid://134182122852301",
	["file-archive"] = "rbxassetid://77018106869967",
	["file-axis-3d"] = "rbxassetid://133912328009885",
	["file-badge"] = "rbxassetid://74564895394477",
	["file-box"] = "rbxassetid://119264004071690",
	["file-braces-corner"] = "rbxassetid://77253337986109",
	["file-braces"] = "rbxassetid://95314128621234",
	["file-chart-column-increasing"] = "rbxassetid://134449481172067",
	["file-chart-column"] = "rbxassetid://82048481252560",
	["file-chart-line"] = "rbxassetid://71954360551345",
	["file-chart-pie"] = "rbxassetid://81072193564497",
	["file-check-corner"] = "rbxassetid://76295552859171",
	["file-check"] = "rbxassetid://82604001452455",
	["file-clock"] = "rbxassetid://102325208830990",
	["file-code-corner"] = "rbxassetid://78293841184371",
	["file-code"] = "rbxassetid://130978036895504",
	["file-cog"] = "rbxassetid://101385347151368",
	["file-diff"] = "rbxassetid://96147216772241",
	["file-digit"] = "rbxassetid://89220220354580",
	["file-down"] = "rbxassetid://120650154178290",
	["file-exclamation-point"] = "rbxassetid://102821865889635",
	["file-headphone"] = "rbxassetid://100533735901986",
	["file-heart"] = "rbxassetid://132214916401696",
	["file-image"] = "rbxassetid://123334057511782",
	["file-input"] = "rbxassetid://124728604166044",
	["file-key"] = "rbxassetid://118790255921100",
	["file-lock"] = "rbxassetid://72170228691242",
	["file-minus-corner"] = "rbxassetid://119263271735124",
	["file-minus"] = "rbxassetid://111014798459222",
	["file-music"] = "rbxassetid://134948051536671",
	["file-output"] = "rbxassetid://92146832572911",
	["file-pen-line"] = "rbxassetid://104622936345006",
	["file-pen"] = "rbxassetid://79556179730240",
	["file-play"] = "rbxassetid://89006821567838",
	["file-plus-corner"] = "rbxassetid://76544604043974",
	["file-plus"] = "rbxassetid://78881710800060",
	["file-question-mark"] = "rbxassetid://127617422859576",
	["file-scan"] = "rbxassetid://129480105228213",
	["file-search-corner"] = "rbxassetid://90974165234008",
	["file-search"] = "rbxassetid://97780235974933",
	["file-signal"] = "rbxassetid://122070252538165",
	["file-sliders"] = "rbxassetid://85787771732439",
	["file-spreadsheet"] = "rbxassetid://134501869359270",
	["file-stack"] = "rbxassetid://138929929862605",
	["file-symlink"] = "rbxassetid://91865722036510",
	["file-terminal"] = "rbxassetid://116757454755476",
	["file-text"] = "rbxassetid://90496405707281",
	["file-type-corner"] = "rbxassetid://124902230275209",
	["file-type"] = "rbxassetid://115272552799361",
	["file-up"] = "rbxassetid://131173039312748",
	["file-user"] = "rbxassetid://99552018455009",
	["file-video-camera"] = "rbxassetid://81719056173960",
	["file-volume"] = "rbxassetid://111264764438958",
	["file-x-corner"] = "rbxassetid://87554136773609",
	["file-x"] = "rbxassetid://107333775515154",
	["file"] = "rbxassetid://74748492079329",
	["files"] = "rbxassetid://102806336233202",
	["film"] = "rbxassetid://120978945609706",
	["fingerprint"] = "rbxassetid://112173305232811",
	["fire-extinguisher"] = "rbxassetid://111643493006960",
	["fish-off"] = "rbxassetid://89756724887508",
	["fish-symbol"] = "rbxassetid://118475177681618",
	["fish"] = "rbxassetid://124360663785796",
	["flag-off"] = "rbxassetid://112944528856799",
	["flag-triangle-left"] = "rbxassetid://88045221285272",
	["flag-triangle-right"] = "rbxassetid://108292480304566",
	["flag"] = "rbxassetid://78183383236196",
	["flame-kindling"] = "rbxassetid://139728976917928",
	["flame"] = "rbxassetid://98218034436456",
	["flashlight-off"] = "rbxassetid://79780362871740",
	["flashlight"] = "rbxassetid://100286985600444",
	["flask-conical-off"] = "rbxassetid://112597970025298",
	["flask-conical"] = "rbxassetid://128406680901165",
	["flask-round"] = "rbxassetid://127508287324940",
	["flip-horizontal-2"] = "rbxassetid://103726993598186",
	["flip-horizontal"] = "rbxassetid://122937530107837",
	["flip-vertical-2"] = "rbxassetid://103836358956328",
	["flip-vertical"] = "rbxassetid://108003917346888",
	["flower-2"] = "rbxassetid://72934574245145",
	["flower"] = "rbxassetid://86129438272762",
	["focus"] = "rbxassetid://87493973153317",
	["fold-horizontal"] = "rbxassetid://92835712442240",
	["fold-vertical"] = "rbxassetid://108873727253656",
	["folder-archive"] = "rbxassetid://97312009460206",
	["folder-check"] = "rbxassetid://128492920904557",
	["folder-clock"] = "rbxassetid://111964836738545",
	["folder-closed"] = "rbxassetid://118286209350843",
	["folder-code"] = "rbxassetid://70624096349370",
	["folder-cog"] = "rbxassetid://85299519462846",
	["folder-dot"] = "rbxassetid://138687772725278",
	["folder-down"] = "rbxassetid://118044108459225",
	["folder-git-2"] = "rbxassetid://101394054141166",
	["folder-git"] = "rbxassetid://121885778095158",
	["folder-heart"] = "rbxassetid://79104747211105",
	["folder-input"] = "rbxassetid://90699920697871",
	["folder-kanban"] = "rbxassetid://78313285104072",
	["folder-key"] = "rbxassetid://85270407596791",
	["folder-lock"] = "rbxassetid://119201572260567",
	["folder-minus"] = "rbxassetid://85648718999010",
	["folder-open-dot"] = "rbxassetid://74741494767354",
	["folder-open"] = "rbxassetid://76018996254888",
	["folder-output"] = "rbxassetid://101532447937612",
	["folder-pen"] = "rbxassetid://112770491173911",
	["folder-plus"] = "rbxassetid://91865663406119",
	["folder-root"] = "rbxassetid://103333751154693",
	["folder-search-2"] = "rbxassetid://71276453442655",
	["folder-search"] = "rbxassetid://110568075123861",
	["folder-symlink"] = "rbxassetid://127485747227189",
	["folder-sync"] = "rbxassetid://91544602659796",
	["folder-tree"] = "rbxassetid://85577554337861",
	["folder-up"] = "rbxassetid://72008269765857",
	["folder-x"] = "rbxassetid://91699618247635",
	["folder"] = "rbxassetid://80846616596607",
	["folders"] = "rbxassetid://110351216219061",
	["footprints"] = "rbxassetid://139192589041315",
	["forklift"] = "rbxassetid://72030930983101",
	["forward"] = "rbxassetid://97545944739523",
	["frame"] = "rbxassetid://109080612832751",
	["framer"] = "rbxassetid://108384807262391",
	["frown"] = "rbxassetid://124407301067982",
	["fuel"] = "rbxassetid://106447647274511",
	["fullscreen"] = "rbxassetid://77793665526178",
	["funnel-plus"] = "rbxassetid://100780233821928",
	["funnel-x"] = "rbxassetid://70984385812555",
	["funnel"] = "rbxassetid://108829540827529",
	["gallery-horizontal-end"] = "rbxassetid://74672430161161",
	["gallery-horizontal"] = "rbxassetid://80004001442122",
	["gallery-thumbnails"] = "rbxassetid://136219289862706",
	["gallery-vertical-end"] = "rbxassetid://106461402088317",
	["gallery-vertical"] = "rbxassetid://119299431466725",
	["gamepad-2"] = "rbxassetid://92483947987410",
	["gamepad-directional"] = "rbxassetid://84342305212226",
	["gamepad"] = "rbxassetid://121607283959010",
	["gauge"] = "rbxassetid://110273524101447",
	["gavel"] = "rbxassetid://78952298198456",
	["gem"] = "rbxassetid://112904952151156",
	["georgian-lari"] = "rbxassetid://98084432591687",
	["ghost"] = "rbxassetid://113822048130017",
	["gift"] = "rbxassetid://109855212076373",
	["git-branch-minus"] = "rbxassetid://97385010649411",
	["git-branch-plus"] = "rbxassetid://125944221134316",
	["git-branch"] = "rbxassetid://90490195516649",
	["git-commit-horizontal"] = "rbxassetid://133646041800147",
	["git-commit-vertical"] = "rbxassetid://122098032990350",
	["git-compare-arrows"] = "rbxassetid://84874426520216",
	["git-compare"] = "rbxassetid://91945124438792",
	["git-fork"] = "rbxassetid://89954992404765",
	["git-graph"] = "rbxassetid://86166832019304",
	["git-merge"] = "rbxassetid://131833355158059",
	["git-pull-request-arrow"] = "rbxassetid://94507974577439",
	["git-pull-request-closed"] = "rbxassetid://78070600389091",
	["git-pull-request-create-arrow"] = "rbxassetid://127422677061091",
	["git-pull-request-create"] = "rbxassetid://105929577383926",
	["git-pull-request-draft"] = "rbxassetid://76173459869943",
	["git-pull-request"] = "rbxassetid://138463010991471",
	["github"] = "rbxassetid://120349554354380",
	["gitlab"] = "rbxassetid://114054627192933",
	["glass-water"] = "rbxassetid://115526102400988",
	["glasses"] = "rbxassetid://87936407455373",
	["globe-lock"] = "rbxassetid://134065526704402",
	["globe"] = "rbxassetid://114238209622913",
	["goal"] = "rbxassetid://120517954878160",
	["gpu"] = "rbxassetid://95577823614219",
	["graduation-cap"] = "rbxassetid://93771896340220",
	["grape"] = "rbxassetid://134760640415561",
	["grid-2x2-check"] = "rbxassetid://138468840220821",
	["grid-2x2-plus"] = "rbxassetid://91811610580247",
	["grid-2x2-x"] = "rbxassetid://72407303981388",
	["grid-2x2"] = "rbxassetid://99050491897640",
	["grid-3x2"] = "rbxassetid://95528684210010",
	["grid-3x3"] = "rbxassetid://70419024781206",
	["grip-horizontal"] = "rbxassetid://136255899715930",
	["grip-vertical"] = "rbxassetid://137183678565296",
	["grip"] = "rbxassetid://109058783556768",
	["group"] = "rbxassetid://107643418926671",
	["guitar"] = "rbxassetid://75915531867926",
	["ham"] = "rbxassetid://74465607934635",
	["hamburger"] = "rbxassetid://93086916815495",
	["hammer"] = "rbxassetid://83545120140895",
	["hand-coins"] = "rbxassetid://126990543175462",
	["hand-fist"] = "rbxassetid://83341608917591",
	["hand-grab"] = "rbxassetid://88867162163985",
	["hand-heart"] = "rbxassetid://117507367668412",
	["hand-helping"] = "rbxassetid://89897738419446",
	["hand-metal"] = "rbxassetid://113619498548713",
	["hand-platter"] = "rbxassetid://88594727743168",
	["hand"] = "rbxassetid://130703864968637",
	["handbag"] = "rbxassetid://135675846264061",
	["handshake"] = "rbxassetid://78442115255814",
	["hard-drive-download"] = "rbxassetid://73913801230614",
	["hard-drive-upload"] = "rbxassetid://85762133615118",
	["hard-drive"] = "rbxassetid://88183305858463",
	["hard-hat"] = "rbxassetid://128050846767382",
	["hash"] = "rbxassetid://82890331678520",
	["hat-glasses"] = "rbxassetid://101165538224815",
	["haze"] = "rbxassetid://108857561768901",
	["hdmi-port"] = "rbxassetid://103693661037020",
	["heading-1"] = "rbxassetid://118129315662110",
	["heading-2"] = "rbxassetid://110209069670094",
	["heading-3"] = "rbxassetid://90267885237062",
	["heading-4"] = "rbxassetid://129625620307602",
	["heading-5"] = "rbxassetid://120386663181267",
	["heading-6"] = "rbxassetid://90959079775093",
	["heading"] = "rbxassetid://129254312067735",
	["headphone-off"] = "rbxassetid://85038251615641",
	["headphones"] = "rbxassetid://118833729589183",
	["headset"] = "rbxassetid://129269236787694",
	["heart-crack"] = "rbxassetid://110987638564119",
	["heart-handshake"] = "rbxassetid://111483078692002",
	["heart-minus"] = "rbxassetid://96827380163326",
	["heart-off"] = "rbxassetid://89748414415617",
	["heart-plus"] = "rbxassetid://94877796283249",
	["heart-pulse"] = "rbxassetid://129352925579546",
	["heart"] = "rbxassetid://116559368303288",
	["heater"] = "rbxassetid://140478466880916",
	["helicopter"] = "rbxassetid://111557171735930",
	["hexagon"] = "rbxassetid://127592089339199",
	["highlighter"] = "rbxassetid://77411555641113",
	["history"] = "rbxassetid://123980022019922",
	["hop-off"] = "rbxassetid://103386036934034",
	["hop"] = "rbxassetid://82778923997672",
	["hospital"] = "rbxassetid://105868763850707",
	["hotel"] = "rbxassetid://132283390859718",
	["hourglass"] = "rbxassetid://86160434939203",
	["house-heart"] = "rbxassetid://136054771868597",
	["house-plug"] = "rbxassetid://71438263712075",
	["house-plus"] = "rbxassetid://118495165208309",
	["house-wifi"] = "rbxassetid://126495519725698",
	["house"] = "rbxassetid://98755624629571",
	["ice-cream-bowl"] = "rbxassetid://124867218454386",
	["ice-cream-cone"] = "rbxassetid://90751397288639",
	["id-card-lanyard"] = "rbxassetid://90761480469224",
	["id-card"] = "rbxassetid://75354294622640",
	["image-down"] = "rbxassetid://78972295741235",
	["image-minus"] = "rbxassetid://101066016918565",
	["image-off"] = "rbxassetid://81934811700938",
	["image-play"] = "rbxassetid://129501806784210",
	["image-plus"] = "rbxassetid://70391970623917",
	["image-up"] = "rbxassetid://126610009605241",
	["image-upscale"] = "rbxassetid://106963545024679",
	["images"] = "rbxassetid://79350649395557",
	["import"] = "rbxassetid://116545008906029",
	["inbox"] = "rbxassetid://112591360302868",
	["indian-rupee"] = "rbxassetid://113038778381805",
	["infinity"] = "rbxassetid://98083086936965",
	["info"] = "rbxassetid://124560466474914",
	["inspection-panel"] = "rbxassetid://70905313146088",
	["instagram"] = "rbxassetid://119864798614855",
	["italic"] = "rbxassetid://96220378864282",
	["iteration-ccw"] = "rbxassetid://140221832794083",
	["iteration-cw"] = "rbxassetid://95534489554662",
	["japanese-yen"] = "rbxassetid://106362863465813",
	["joystick"] = "rbxassetid://99416790224739",
	["kanban"] = "rbxassetid://125934100055431",
	["kayak"] = "rbxassetid://136107544609389",
	["key-round"] = "rbxassetid://83619031955390",
	["key-square"] = "rbxassetid://94621420033649",
	["key"] = "rbxassetid://96510194465420",
	["keyboard-music"] = "rbxassetid://121058541758636",
	["keyboard-off"] = "rbxassetid://92466375369772",
	["keyboard"] = "rbxassetid://121474456068237",
	["lamp-ceiling"] = "rbxassetid://80032758469141",
	["lamp-desk"] = "rbxassetid://85290686983238",
	["lamp-floor"] = "rbxassetid://104585881375892",
	["lamp-wall-down"] = "rbxassetid://91271394132073",
	["lamp-wall-up"] = "rbxassetid://132141464337445",
	["lamp"] = "rbxassetid://110730830653382",
	["land-plot"] = "rbxassetid://96449039620294",
	["landmark"] = "rbxassetid://76885079756393",
	["languages"] = "rbxassetid://90816903776498",
	["laptop-minimal-check"] = "rbxassetid://114352019833865",
	["laptop-minimal"] = "rbxassetid://136705765566068",
	["laptop"] = "rbxassetid://111387063244975",
	["lasso-select"] = "rbxassetid://105609719912753",
	["lasso"] = "rbxassetid://121072936884007",
	["laugh"] = "rbxassetid://104491311361166",
	["layers-2"] = "rbxassetid://70536710516357",
	["layers"] = "rbxassetid://81973586053257",
	["layout-dashboard"] = "rbxassetid://139929981863901",
	["layout-grid"] = "rbxassetid://81344910161871",
	["layout-list"] = "rbxassetid://87462136296578",
	["layout-panel-left"] = "rbxassetid://125092469751491",
	["layout-panel-top"] = "rbxassetid://91943941515944",
	["layout-template"] = "rbxassetid://115564446417985",
	["leaf"] = "rbxassetid://119951075637174",
	["leafy-green"] = "rbxassetid://105146290493154",
	["lectern"] = "rbxassetid://106166425183862",
	["library-big"] = "rbxassetid://106794530191412",
	["library"] = "rbxassetid://114334671982047",
	["life-buoy"] = "rbxassetid://81168450671956",
	["ligature"] = "rbxassetid://111397873269411",
	["lightbulb-off"] = "rbxassetid://83795722296178",
	["lightbulb"] = "rbxassetid://103871245626488",
	["line-squiggle"] = "rbxassetid://109555164424447",
	["link-2-off"] = "rbxassetid://76885956296867",
	["link-2"] = "rbxassetid://86072351557466",
	["link"] = "rbxassetid://131607023382430",
	["linkedin"] = "rbxassetid://132842789255788",
	["list-check"] = "rbxassetid://72374358471156",
	["list-checks"] = "rbxassetid://99809353635593",
	["list-chevrons-down-up"] = "rbxassetid://137409641500711",
	["list-chevrons-up-down"] = "rbxassetid://81825351389084",
	["list-collapse"] = "rbxassetid://124505247702401",
	["list-end"] = "rbxassetid://77650610048119",
	["list-filter-plus"] = "rbxassetid://96385120752336",
	["list-filter"] = "rbxassetid://103321376129527",
	["list-indent-decrease"] = "rbxassetid://137879979228193",
	["list-indent-increase"] = "rbxassetid://79051053161201",
	["list-minus"] = "rbxassetid://138507965142671",
	["list-music"] = "rbxassetid://126380635781840",
	["list-ordered"] = "rbxassetid://83212528113913",
	["list-plus"] = "rbxassetid://112384738137814",
	["list-restart"] = "rbxassetid://91703153577421",
	["list-start"] = "rbxassetid://84828348299727",
	["list-todo"] = "rbxassetid://132980603752108",
	["list-tree"] = "rbxassetid://97685396239010",
	["list-video"] = "rbxassetid://93648525452489",
	["list-x"] = "rbxassetid://113025303988861",
	["list"] = "rbxassetid://113179976918783",
	["loader-circle"] = "rbxassetid://116535712789945",
	["loader-pinwheel"] = "rbxassetid://108513357940900",
	["loader"] = "rbxassetid://78408734580845",
	["locate-fixed"] = "rbxassetid://137367361548433",
	["locate-off"] = "rbxassetid://73729216338137",
	["locate"] = "rbxassetid://84467676590391",
	["lock-keyhole-open"] = "rbxassetid://110863509313073",
	["lock-keyhole"] = "rbxassetid://78672912777756",
	["lock-open"] = "rbxassetid://93597915325122",
	["lock"] = "rbxassetid://134724289526879",
	["log-in"] = "rbxassetid://103768533135201",
	["log-out"] = "rbxassetid://84895399304975",
	["logs"] = "rbxassetid://89772091251787",
	["lollipop"] = "rbxassetid://84681611583044",
	["luggage"] = "rbxassetid://76619236486400",
	["magnet"] = "rbxassetid://135162361226972",
	["mail-check"] = "rbxassetid://86921536259917",
	["mail-minus"] = "rbxassetid://81989813236553",
	["mail-open"] = "rbxassetid://122785416858638",
	["mail-plus"] = "rbxassetid://104886401588341",
	["mail-question-mark"] = "rbxassetid://126540170949819",
	["mail-search"] = "rbxassetid://135616173775287",
	["mail-warning"] = "rbxassetid://81495303676089",
	["mail-x"] = "rbxassetid://74607841705644",
	["mail"] = "rbxassetid://103945161245599",
	["mailbox"] = "rbxassetid://82765503320335",
	["mails"] = "rbxassetid://90673453450080",
	["map-minus"] = "rbxassetid://129525760577747",
	["map-pin-check-inside"] = "rbxassetid://107130529843809",
	["map-pin-check"] = "rbxassetid://118110914690154",
	["map-pin-house"] = "rbxassetid://80546885029816",
	["map-pin-minus-inside"] = "rbxassetid://79005529692964",
	["map-pin-minus"] = "rbxassetid://74518762643623",
	["map-pin-off"] = "rbxassetid://82474689391020",
	["map-pin-pen"] = "rbxassetid://113515395277504",
	["map-pin-plus-inside"] = "rbxassetid://134639656514430",
	["map-pin-plus"] = "rbxassetid://91875228967029",
	["map-pin-x-inside"] = "rbxassetid://126235934252379",
	["map-pin-x"] = "rbxassetid://101085273547316",
	["map-pin"] = "rbxassetid://84279202219901",
	["map-pinned"] = "rbxassetid://103963788475034",
	["map-plus"] = "rbxassetid://129388826743495",
	["map"] = "rbxassetid://95107167260947",
	["mars-stroke"] = "rbxassetid://131973193186828",
	["mars"] = "rbxassetid://111287112372511",
	["martini"] = "rbxassetid://82977695401058",
	["maximize-2"] = "rbxassetid://73085922906397",
	["maximize"] = "rbxassetid://76045941763188",
	["medal"] = "rbxassetid://79016002264450",
	["megaphone-off"] = "rbxassetid://124280774193935",
	["megaphone"] = "rbxassetid://118759541854879",
	["meh"] = "rbxassetid://132197867028557",
	["memory-stick"] = "rbxassetid://93212591343119",
	["menu"] = "rbxassetid://77021539815611",
	["merge"] = "rbxassetid://126201866476775",
	["message-circle-code"] = "rbxassetid://112865244991651",
	["message-circle-dashed"] = "rbxassetid://81525157881897",
	["message-circle-heart"] = "rbxassetid://101990756073677",
	["message-circle-more"] = "rbxassetid://92856823884663",
	["message-circle-off"] = "rbxassetid://134955643890328",
	["message-circle-plus"] = "rbxassetid://106562979649273",
	["message-circle-question-mark"] = "rbxassetid://107700302759934",
	["message-circle-reply"] = "rbxassetid://137071749508334",
	["message-circle-warning"] = "rbxassetid://119020096067894",
	["message-circle-x"] = "rbxassetid://126843387725536",
	["message-circle"] = "rbxassetid://127255077587058",
	["message-square-code"] = "rbxassetid://110968863152123",
	["message-square-dashed"] = "rbxassetid://107653455516238",
	["message-square-diff"] = "rbxassetid://75472190472625",
	["message-square-dot"] = "rbxassetid://127806382463916",
	["message-square-heart"] = "rbxassetid://75612811742074",
	["message-square-lock"] = "rbxassetid://81268215619563",
	["message-square-more"] = "rbxassetid://120139782405970",
	["message-square-off"] = "rbxassetid://99961019005789",
	["message-square-plus"] = "rbxassetid://76934450256199",
	["message-square-quote"] = "rbxassetid://116670768629340",
	["message-square-reply"] = "rbxassetid://130985622754637",
	["message-square-share"] = "rbxassetid://131017005324026",
	["message-square-text"] = "rbxassetid://94899503194205",
	["message-square-warning"] = "rbxassetid://138432903962261",
	["message-square-x"] = "rbxassetid://137285463279462",
	["message-square"] = "rbxassetid://83881670383280",
	["messages-square"] = "rbxassetid://97532166733358",
	["mic-off"] = "rbxassetid://82123034444822",
	["mic-vocal"] = "rbxassetid://99082286164362",
	["mic"] = "rbxassetid://89640799126523",
	["microchip"] = "rbxassetid://73937907669903",
	["microscope"] = "rbxassetid://116875530102782",
	["microwave"] = "rbxassetid://108411735353008",
	["milestone"] = "rbxassetid://101618292325920",
	["milk-off"] = "rbxassetid://72388480962742",
	["milk"] = "rbxassetid://96221903896918",
	["minimize-2"] = "rbxassetid://116269596042539",
	["minimize"] = "rbxassetid://121304296213645",
	["minus"] = "rbxassetid://118026365011536",
	["monitor-check"] = "rbxassetid://86651948439229",
	["monitor-cloud"] = "rbxassetid://85931096038318",
	["monitor-cog"] = "rbxassetid://94345128715799",
	["monitor-dot"] = "rbxassetid://130394010063680",
	["monitor-down"] = "rbxassetid://97466933743423",
	["monitor-off"] = "rbxassetid://74395526657953",
	["monitor-pause"] = "rbxassetid://76002184067562",
	["monitor-play"] = "rbxassetid://133018824306217",
	["monitor-smartphone"] = "rbxassetid://84335680433378",
	["monitor-speaker"] = "rbxassetid://81744810060380",
	["monitor-stop"] = "rbxassetid://98708958984757",
	["monitor-up"] = "rbxassetid://96035360858377",
	["monitor-x"] = "rbxassetid://126265210441423",
	["monitor"] = "rbxassetid://72664649203050",
	["moon-star"] = "rbxassetid://82782200506348",
	["moon"] = "rbxassetid://83380517901735",
	["motorbike"] = "rbxassetid://94580787368233",
	["mountain-snow"] = "rbxassetid://105315495740588",
	["mountain"] = "rbxassetid://73269957566415",
	["mouse-off"] = "rbxassetid://75267871697595",
	["mouse-pointer-2-off"] = "rbxassetid://104701076865632",
	["mouse-pointer-2"] = "rbxassetid://117093892862228",
	["mouse-pointer-ban"] = "rbxassetid://106849413057133",
	["mouse-pointer-click"] = "rbxassetid://107150227368485",
	["mouse-pointer"] = "rbxassetid://72322454962935",
	["mouse"] = "rbxassetid://73096068864710",
	["move-3d"] = "rbxassetid://103365982054003",
	["move-diagonal-2"] = "rbxassetid://117298577948096",
	["move-diagonal"] = "rbxassetid://101433481954184",
	["move-down-left"] = "rbxassetid://102819433534567",
	["move-down-right"] = "rbxassetid://101479760041877",
	["move-down"] = "rbxassetid://70510115135583",
	["move-horizontal"] = "rbxassetid://88513523439149",
	["move-left"] = "rbxassetid://137614740247980",
	["move-right"] = "rbxassetid://132455779472989",
	["move-up-left"] = "rbxassetid://139079815540148",
	["move-up-right"] = "rbxassetid://105885140592646",
	["move-up"] = "rbxassetid://84505444262658",
	["move-vertical"] = "rbxassetid://86234730730899",
	["move"] = "rbxassetid://116138709011735",
	["music-2"] = "rbxassetid://134397426600888",
	["music-3"] = "rbxassetid://94466120066498",
	["music-4"] = "rbxassetid://132459323665838",
	["music"] = "rbxassetid://113343203848535",
	["navigation-2-off"] = "rbxassetid://116569611780763",
	["navigation-2"] = "rbxassetid://81889066747907",
	["navigation-off"] = "rbxassetid://87003270290777",
	["navigation"] = "rbxassetid://79308213542922",
	["network"] = "rbxassetid://127410729922644",
	["newspaper"] = "rbxassetid://123479530460544",
	["nfc"] = "rbxassetid://76822396542242",
	["non-binary"] = "rbxassetid://78442360386235",
	["notebook-pen"] = "rbxassetid://140380614761023",
	["notebook-tabs"] = "rbxassetid://127371085570083",
	["notebook-text"] = "rbxassetid://93061585217270",
	["notebook"] = "rbxassetid://136132108664987",
	["notepad-text-dashed"] = "rbxassetid://135793446376219",
	["notepad-text"] = "rbxassetid://93404682958966",
	["nut-off"] = "rbxassetid://78795397311573",
	["nut"] = "rbxassetid://127146410705656",
	["octagon-alert"] = "rbxassetid://140438367956051",
	["octagon-minus"] = "rbxassetid://74720436795421",
	["octagon-pause"] = "rbxassetid://103161463909039",
	["octagon-x"] = "rbxassetid://90498161006311",
	["octagon"] = "rbxassetid://120803515514852",
	["omega"] = "rbxassetid://70414080018786",
	["option"] = "rbxassetid://100776883894054",
	["orbit"] = "rbxassetid://108926136860562",
	["origami"] = "rbxassetid://136020626667101",
	["package-2"] = "rbxassetid://70394974762575",
	["package-check"] = "rbxassetid://102374216055130",
	["package-minus"] = "rbxassetid://114492858789692",
	["package-open"] = "rbxassetid://132890233237818",
	["package-plus"] = "rbxassetid://129261988138366",
	["package-search"] = "rbxassetid://95465120894145",
	["package-x"] = "rbxassetid://70818501607442",
	["package"] = "rbxassetid://97261141732706",
	["paint-bucket"] = "rbxassetid://124275586663284",
	["paint-roller"] = "rbxassetid://115248074358348",
	["paintbrush-vertical"] = "rbxassetid://105151296591292",
	["paintbrush"] = "rbxassetid://125572663700289",
	["palette"] = "rbxassetid://86350350950064",
	["panda"] = "rbxassetid://132509022802512",
	["panel-bottom-close"] = "rbxassetid://74287004071159",
	["panel-bottom-dashed"] = "rbxassetid://131084651621603",
	["panel-bottom-open"] = "rbxassetid://107768659586540",
	["panel-bottom"] = "rbxassetid://132127145048511",
	["panel-left-close"] = "rbxassetid://126579818823552",
	["panel-left-dashed"] = "rbxassetid://75536606374585",
	["panel-left-open"] = "rbxassetid://111075816195767",
	["panel-left-right-dashed"] = "rbxassetid://110100707973959",
	["panel-left"] = "rbxassetid://97419752870313",
	["panel-right-close"] = "rbxassetid://139528655524132",
	["panel-right-dashed"] = "rbxassetid://94959793877311",
	["panel-right-open"] = "rbxassetid://118114419142794",
	["panel-right"] = "rbxassetid://116365035443156",
	["panel-top-bottom-dashed"] = "rbxassetid://134737235653344",
	["panel-top-close"] = "rbxassetid://83578325777808",
	["panel-top-dashed"] = "rbxassetid://70522913169237",
	["panel-top-open"] = "rbxassetid://137959875507454",
	["panel-top"] = "rbxassetid://75838479462875",
	["panels-left-bottom"] = "rbxassetid://72996856149149",
	["panels-right-bottom"] = "rbxassetid://90659068960726",
	["panels-top-left"] = "rbxassetid://79858853850600",
	["paperclip"] = "rbxassetid://92088291163453",
	["parentheses"] = "rbxassetid://78950955173096",
	["parking-meter"] = "rbxassetid://84652733960568",
	["party-popper"] = "rbxassetid://111626795712193",
	["pause"] = "rbxassetid://74873705394436",
	["paw-print"] = "rbxassetid://112218825427601",
	["pc-case"] = "rbxassetid://122978648019101",
	["pen-line"] = "rbxassetid://109108135755303",
	["pen-off"] = "rbxassetid://84807123119438",
	["pen-tool"] = "rbxassetid://106145404953445",
	["pen"] = "rbxassetid://72037878096321",
	["pencil-line"] = "rbxassetid://88392917053533",
	["pencil-off"] = "rbxassetid://103330927652832",
	["pencil-ruler"] = "rbxassetid://110120288284597",
	["pencil"] = "rbxassetid://137986121120732",
	["pentagon"] = "rbxassetid://79184802179890",
	["percent"] = "rbxassetid://130155041032013",
	["person-standing"] = "rbxassetid://125020872044147",
	["philippine-peso"] = "rbxassetid://91173798254675",
	["phone-call"] = "rbxassetid://70555587592860",
	["phone-forwarded"] = "rbxassetid://113269614319737",
	["phone-incoming"] = "rbxassetid://82863576359288",
	["phone-missed"] = "rbxassetid://130156165198376",
	["phone-off"] = "rbxassetid://133318623553383",
	["phone-outgoing"] = "rbxassetid://104576478735825",
	["phone"] = "rbxassetid://128804946640049",
	["pi"] = "rbxassetid://74936036243146",
	["piano"] = "rbxassetid://85008880789520",
	["pickaxe"] = "rbxassetid://105888023317688",
	["picture-in-picture-2"] = "rbxassetid://112803319544468",
	["picture-in-picture"] = "rbxassetid://80579597835123",
	["piggy-bank"] = "rbxassetid://79498575790721",
	["pilcrow-left"] = "rbxassetid://103803000849583",
	["pilcrow-right"] = "rbxassetid://104881733911870",
	["pilcrow"] = "rbxassetid://139512780392871",
	["pill-bottle"] = "rbxassetid://118394692404597",
	["pill"] = "rbxassetid://73280534813448",
	["pin-off"] = "rbxassetid://127696372451750",
	["pin"] = "rbxassetid://120978111007514",
	["pipette"] = "rbxassetid://133167932934404",
	["pizza"] = "rbxassetid://126964453193501",
	["plane-landing"] = "rbxassetid://122555692211889",
	["plane-takeoff"] = "rbxassetid://117179478829575",
	["plane"] = "rbxassetid://126985561580989",
	["play"] = "rbxassetid://135609604299893",
	["plug-2"] = "rbxassetid://97912386476366",
	["plug-zap"] = "rbxassetid://74506269884055",
	["plug"] = "rbxassetid://99782373064495",
	["plus"] = "rbxassetid://111774323017047",
	["pocket-knife"] = "rbxassetid://134075428063965",
	["pocket"] = "rbxassetid://136686762542964",
	["podcast"] = "rbxassetid://109577075549215",
	["pointer-off"] = "rbxassetid://95488389312794",
	["pointer"] = "rbxassetid://92615117311099",
	["popcorn"] = "rbxassetid://139446511232750",
	["popsicle"] = "rbxassetid://112696318077073",
	["pound-sterling"] = "rbxassetid://127482649469130",
	["power-off"] = "rbxassetid://118768311012214",
	["power"] = "rbxassetid://96479131758775",
	["presentation"] = "rbxassetid://106134583757890",
	["printer-check"] = "rbxassetid://130273549443689",
	["printer"] = "rbxassetid://76080649734247",
	["projector"] = "rbxassetid://103281856385283",
	["proportions"] = "rbxassetid://130046855997237",
	["puzzle"] = "rbxassetid://136837798892463",
	["pyramid"] = "rbxassetid://107811442374127",
	["qr-code"] = "rbxassetid://105329945723350",
	["quote"] = "rbxassetid://103271711590001",
	["rabbit"] = "rbxassetid://98580518804206",
	["radar"] = "rbxassetid://138528222906635",
	["radiation"] = "rbxassetid://104499586848433",
	["radical"] = "rbxassetid://132758286926047",
	["radio-receiver"] = "rbxassetid://129598303378835",
	["radio-tower"] = "rbxassetid://93958663130054",
	["radio"] = "rbxassetid://85611589536956",
	["radius"] = "rbxassetid://89814505307129",
	["rail-symbol"] = "rbxassetid://134295386306962",
	["rainbow"] = "rbxassetid://132488862841895",
	["rat"] = "rbxassetid://127400975953159",
	["ratio"] = "rbxassetid://126369423897295",
	["receipt-cent"] = "rbxassetid://91557573925201",
	["receipt-euro"] = "rbxassetid://94015722210295",
	["receipt-indian-rupee"] = "rbxassetid://89718170439990",
	["receipt-japanese-yen"] = "rbxassetid://132472560758851",
	["receipt-pound-sterling"] = "rbxassetid://73934967569625",
	["receipt-russian-ruble"] = "rbxassetid://105164576936853",
	["receipt-swiss-franc"] = "rbxassetid://72503668620116",
	["receipt-text"] = "rbxassetid://138483536013737",
	["receipt-turkish-lira"] = "rbxassetid://91950765836342",
	["receipt"] = "rbxassetid://77877895901792",
	["rectangle-circle"] = "rbxassetid://100642423153903",
	["rectangle-ellipsis"] = "rbxassetid://112919953980965",
	["rectangle-goggles"] = "rbxassetid://98605436666727",
	["rectangle-horizontal"] = "rbxassetid://90224199814966",
	["rectangle-vertical"] = "rbxassetid://117277050590967",
	["recycle"] = "rbxassetid://140417023381961",
	["redo-2"] = "rbxassetid://70451039017914",
	["redo-dot"] = "rbxassetid://94252981719732",
	["redo"] = "rbxassetid://116150342119054",
	["refresh-ccw-dot"] = "rbxassetid://106702246753270",
	["refresh-ccw"] = "rbxassetid://117913330389477",
	["refresh-cw-off"] = "rbxassetid://140179498843054",
	["refresh-cw"] = "rbxassetid://138133190015277",
	["refrigerator"] = "rbxassetid://102614042652753",
	["regex"] = "rbxassetid://100727200791841",
	["remove-formatting"] = "rbxassetid://112833162022628",
	["repeat-1"] = "rbxassetid://130144534857095",
	["repeat-2"] = "rbxassetid://85927537182704",
	["repeat"] = "rbxassetid://121886242955173",
	["replace-all"] = "rbxassetid://127862728198635",
	["replace"] = "rbxassetid://128404082279430",
	["reply-all"] = "rbxassetid://71723137343562",
	["reply"] = "rbxassetid://109788633497028",
	["rewind"] = "rbxassetid://95205297521988",
	["ribbon"] = "rbxassetid://94265331526851",
	["rocket"] = "rbxassetid://87412317685854",
	["rocking-chair"] = "rbxassetid://110420269495360",
	["roller-coaster"] = "rbxassetid://112426178972099",
	["rose"] = "rbxassetid://126336840238769",
	["rotate-3d"] = "rbxassetid://76300551576392",
	["rotate-ccw-key"] = "rbxassetid://74976035240976",
	["rotate-ccw-square"] = "rbxassetid://90515853170424",
	["rotate-ccw"] = "rbxassetid://110116685948665",
	["rotate-cw-square"] = "rbxassetid://77095448159303",
	["rotate-cw"] = "rbxassetid://84183336178654",
	["route-off"] = "rbxassetid://106350402024079",
	["route"] = "rbxassetid://89968303228953",
	["router"] = "rbxassetid://102130331994471",
	["rows-2"] = "rbxassetid://112556185960101",
	["rows-3"] = "rbxassetid://117215586961375",
	["rows-4"] = "rbxassetid://125646021959055",
	["rss"] = "rbxassetid://131789058984793",
	["ruler-dimension-line"] = "rbxassetid://70673861371412",
	["ruler"] = "rbxassetid://81432445547423",
	["russian-ruble"] = "rbxassetid://126357936542156",
	["sailboat"] = "rbxassetid://87110567187540",
	["salad"] = "rbxassetid://128864507821603",
	["sandwich"] = "rbxassetid://104573187458917",
	["satellite-dish"] = "rbxassetid://136742443888305",
	["satellite"] = "rbxassetid://134967053164645",
	["saudi-riyal"] = "rbxassetid://102282769104635",
	["save-all"] = "rbxassetid://116946975799440",
	["save-off"] = "rbxassetid://87085435778560",
	["save"] = "rbxassetid://126116963775616",
	["scale-3d"] = "rbxassetid://72414199620352",
	["scale"] = "rbxassetid://108203682317477",
	["scaling"] = "rbxassetid://122360365318466",
	["scan-barcode"] = "rbxassetid://96889457154761",
	["scan-eye"] = "rbxassetid://99244790601968",
	["scan-face"] = "rbxassetid://109959345069668",
	["scan-heart"] = "rbxassetid://106280819776142",
	["scan-line"] = "rbxassetid://126544908146540",
	["scan-qr-code"] = "rbxassetid://105409149549927",
	["scan-search"] = "rbxassetid://80009010551347",
	["scan-text"] = "rbxassetid://73702396787766",
	["scan"] = "rbxassetid://123104789658180",
	["school"] = "rbxassetid://76351530290068",
	["scissors-line-dashed"] = "rbxassetid://122237447974173",
	["scissors"] = "rbxassetid://118665510911274",
	["screen-share-off"] = "rbxassetid://107677572669805",
	["screen-share"] = "rbxassetid://85137895705653",
	["scroll-text"] = "rbxassetid://97321022666868",
	["scroll"] = "rbxassetid://74072101474951",
	["search-check"] = "rbxassetid://75442076191356",
	["search-code"] = "rbxassetid://117114794592802",
	["search-slash"] = "rbxassetid://96483932261041",
	["search-x"] = "rbxassetid://137319957522951",
	["search"] = "rbxassetid://121018724060431",
	["section"] = "rbxassetid://91732188298948",
	["send-horizontal"] = "rbxassetid://111734392411664",
	["send-to-back"] = "rbxassetid://75340312862253",
	["send"] = "rbxassetid://127751956873796",
	["separator-horizontal"] = "rbxassetid://84864453699927",
	["separator-vertical"] = "rbxassetid://84031801478581",
	["server-cog"] = "rbxassetid://138470287250966",
	["server-crash"] = "rbxassetid://132810618000212",
	["server-off"] = "rbxassetid://114048751507723",
	["server"] = "rbxassetid://92188766517878",
	["settings-2"] = "rbxassetid://135684703553372",
	["settings"] = "rbxassetid://80758916183665",
	["shapes"] = "rbxassetid://129989433311409",
	["share-2"] = "rbxassetid://71210767962065",
	["share"] = "rbxassetid://87340985053299",
	["sheet"] = "rbxassetid://134902122480171",
	["shell"] = "rbxassetid://140212943563599",
	["shield-alert"] = "rbxassetid://114995877719925",
	["shield-ban"] = "rbxassetid://108765041044649",
	["shield-check"] = "rbxassetid://87354736164608",
	["shield-ellipsis"] = "rbxassetid://114794739892123",
	["shield-half"] = "rbxassetid://117842634172647",
	["shield-minus"] = "rbxassetid://89965059528921",
	["shield-off"] = "rbxassetid://133426959132690",
	["shield-plus"] = "rbxassetid://100664857995498",
	["shield-question-mark"] = "rbxassetid://135722075265150",
	["shield-user"] = "rbxassetid://124832775645347",
	["shield-x"] = "rbxassetid://73370117343811",
	["shield"] = "rbxassetid://110987169760162",
	["ship-wheel"] = "rbxassetid://130797795829448",
	["ship"] = "rbxassetid://83995100553930",
	["shirt"] = "rbxassetid://106579555405966",
	["shopping-bag"] = "rbxassetid://71885477293226",
	["shopping-basket"] = "rbxassetid://138646411956433",
	["shopping-cart"] = "rbxassetid://128420521375441",
	["shovel"] = "rbxassetid://102465000512056",
	["shower-head"] = "rbxassetid://75884944024117",
	["shredder"] = "rbxassetid://122125164414463",
	["shrimp"] = "rbxassetid://102625900815307",
	["shrink"] = "rbxassetid://90953687918880",
	["shrub"] = "rbxassetid://127326280714343",
	["shuffle"] = "rbxassetid://132382786975101",
	["sigma"] = "rbxassetid://126884244870899",
	["signal-high"] = "rbxassetid://130436670012270",
	["signal-low"] = "rbxassetid://73674683500458",
	["signal-medium"] = "rbxassetid://125003021367019",
	["signal-zero"] = "rbxassetid://130045332414754",
	["signal"] = "rbxassetid://78424889355261",
	["signature"] = "rbxassetid://114402748013000",
	["signpost-big"] = "rbxassetid://115780185675001",
	["signpost"] = "rbxassetid://106584743791433",
	["siren"] = "rbxassetid://134210267818039",
	["skip-back"] = "rbxassetid://70466132711334",
	["skip-forward"] = "rbxassetid://124844823753990",
	["skull"] = "rbxassetid://137726256442333",
	["slack"] = "rbxassetid://96089719516736",
	["slash"] = "rbxassetid://117792185664263",
	["slice"] = "rbxassetid://95810504278179",
	["sliders-horizontal"] = "rbxassetid://85538382643347",
	["sliders-vertical"] = "rbxassetid://101190569086853",
	["smartphone-charging"] = "rbxassetid://102837532613995",
	["smartphone-nfc"] = "rbxassetid://82326425754446",
	["smartphone"] = "rbxassetid://96623008834511",
	["smile-plus"] = "rbxassetid://131981881472144",
	["smile"] = "rbxassetid://105880397565283",
	["snail"] = "rbxassetid://70904536548363",
	["snowflake"] = "rbxassetid://101235206534566",
	["soap-dispenser-droplet"] = "rbxassetid://77258480479465",
	["sofa"] = "rbxassetid://114427687218324",
	["solar-panel"] = "rbxassetid://132448188047921",
	["soup"] = "rbxassetid://115092551871618",
	["space"] = "rbxassetid://87072088914178",
	["spade"] = "rbxassetid://131444449466462",
	["sparkle"] = "rbxassetid://111044800239623",
	["sparkles"] = "rbxassetid://138635884129147",
	["speaker"] = "rbxassetid://96227183003618",
	["speech"] = "rbxassetid://87013139446349",
	["spell-check-2"] = "rbxassetid://81556731785534",
	["spell-check"] = "rbxassetid://91913483031334",
	["spline-pointer"] = "rbxassetid://84842840956804",
	["spline"] = "rbxassetid://129406685807412",
	["split"] = "rbxassetid://105112438805988",
	["spool"] = "rbxassetid://124541981347743",
	["spotlight"] = "rbxassetid://77571742539344",
	["spray-can"] = "rbxassetid://128372039366326",
	["sprout"] = "rbxassetid://100091687832508",
	["square-activity"] = "rbxassetid://89496630185293",
	["square-arrow-down-left"] = "rbxassetid://108194680296901",
	["square-arrow-down-right"] = "rbxassetid://99403846801050",
	["square-arrow-down"] = "rbxassetid://135962519626588",
	["square-arrow-left"] = "rbxassetid://111671474549238",
	["square-arrow-out-down-left"] = "rbxassetid://125714881756353",
	["square-arrow-out-down-right"] = "rbxassetid://89971003001390",
	["square-arrow-out-up-left"] = "rbxassetid://103759986579087",
	["square-arrow-out-up-right"] = "rbxassetid://91221896066807",
	["square-arrow-right"] = "rbxassetid://113920471701361",
	["square-arrow-up-left"] = "rbxassetid://112424670290693",
	["square-arrow-up-right"] = "rbxassetid://76602291406940",
	["square-arrow-up"] = "rbxassetid://106998604646718",
	["square-asterisk"] = "rbxassetid://89186832353625",
	["square-bottom-dashed-scissors"] = "rbxassetid://79076980104803",
	["square-chart-gantt"] = "rbxassetid://104034017316411",
	["square-check-big"] = "rbxassetid://115320390907184",
	["square-check"] = "rbxassetid://134682053539509",
	["square-chevron-down"] = "rbxassetid://91032307924592",
	["square-chevron-left"] = "rbxassetid://73143404829510",
	["square-chevron-right"] = "rbxassetid://90612077729930",
	["square-chevron-up"] = "rbxassetid://85565910197337",
	["square-code"] = "rbxassetid://81604576616881",
	["square-dashed-bottom-code"] = "rbxassetid://100354801563230",
	["square-dashed-bottom"] = "rbxassetid://101102319625624",
	["square-dashed-kanban"] = "rbxassetid://90388067649847",
	["square-dashed-mouse-pointer"] = "rbxassetid://121016142178467",
	["square-dashed-top-solid"] = "rbxassetid://117157577548540",
	["square-dashed"] = "rbxassetid://136905537847606",
	["square-divide"] = "rbxassetid://99894657101970",
	["square-dot"] = "rbxassetid://116613421354866",
	["square-equal"] = "rbxassetid://110283363706707",
	["square-function"] = "rbxassetid://86075219551088",
	["square-kanban"] = "rbxassetid://114537101260131",
	["square-library"] = "rbxassetid://73810931222081",
	["square-m"] = "rbxassetid://117662700410577",
	["square-menu"] = "rbxassetid://104067089444415",
	["square-minus"] = "rbxassetid://116764432015770",
	["square-mouse-pointer"] = "rbxassetid://76141850603920",
	["square-parking-off"] = "rbxassetid://100857293535141",
	["square-parking"] = "rbxassetid://133116656122387",
	["square-pause"] = "rbxassetid://86608552787615",
	["square-pen"] = "rbxassetid://120239476110475",
	["square-percent"] = "rbxassetid://87111930314567",
	["square-pi"] = "rbxassetid://75383328781618",
	["square-pilcrow"] = "rbxassetid://131854284699367",
	["square-play"] = "rbxassetid://108186325238481",
	["square-plus"] = "rbxassetid://114713264461873",
	["square-power"] = "rbxassetid://129240437805187",
	["square-radical"] = "rbxassetid://132645931868292",
	["square-round-corner"] = "rbxassetid://104592745113567",
	["square-scissors"] = "rbxassetid://110601255612411",
	["square-sigma"] = "rbxassetid://113231244246816",
	["square-slash"] = "rbxassetid://105477013908757",
	["square-split-horizontal"] = "rbxassetid://76095370148660",
	["square-split-vertical"] = "rbxassetid://88589192032058",
	["square-square"] = "rbxassetid://136555087357875",
	["square-stack"] = "rbxassetid://100463396619394",
	["square-star"] = "rbxassetid://94506958703720",
	["square-stop"] = "rbxassetid://80018708472943",
	["square-terminal"] = "rbxassetid://83969264476798",
	["square-user-round"] = "rbxassetid://86484997229302",
	["square-user"] = "rbxassetid://70771214183445",
	["square-x"] = "rbxassetid://125136183850190",
	["square"] = "rbxassetid://86304921356806",
	["squares-exclude"] = "rbxassetid://102345385822324",
	["squares-intersect"] = "rbxassetid://120869602570119",
	["squares-subtract"] = "rbxassetid://131484650948795",
	["squares-unite"] = "rbxassetid://96673080107843",
	["squircle-dashed"] = "rbxassetid://129936702532522",
	["squircle"] = "rbxassetid://82426632573807",
	["squirrel"] = "rbxassetid://112864252085343",
	["stamp"] = "rbxassetid://92370779813368",
	["star-half"] = "rbxassetid://117449275562979",
	["star-off"] = "rbxassetid://75742832732503",
	["star"] = "rbxassetid://136141469398409",
	["step-back"] = "rbxassetid://108672750005121",
	["step-forward"] = "rbxassetid://126131872136145",
	["stethoscope"] = "rbxassetid://122331031702148",
	["sticker"] = "rbxassetid://79938203791608",
	["sticky-note"] = "rbxassetid://111894074643919",
	["store"] = "rbxassetid://90338129673705",
	["stretch-horizontal"] = "rbxassetid://87665042192343",
	["stretch-vertical"] = "rbxassetid://95265463417122",
	["strikethrough"] = "rbxassetid://103417324549613",
	["subscript"] = "rbxassetid://74553514785183",
	["sun-dim"] = "rbxassetid://129141645592715",
	["sun-medium"] = "rbxassetid://130278807964710",
	["sun-moon"] = "rbxassetid://75752898854559",
	["sun-snow"] = "rbxassetid://112791898014579",
	["sun"] = "rbxassetid://110150589884127",
	["sunrise"] = "rbxassetid://134705665494098",
	["sunset"] = "rbxassetid://75904872203588",
	["superscript"] = "rbxassetid://96887696590118",
	["swatch-book"] = "rbxassetid://126786244872453",
	["swiss-franc"] = "rbxassetid://113497920041625",
	["switch-camera"] = "rbxassetid://76841154349737",
	["sword"] = "rbxassetid://124448418211665",
	["swords"] = "rbxassetid://81872698913435",
	["syringe"] = "rbxassetid://123891270479254",
	["table-2"] = "rbxassetid://95751552281545",
	["table-cells-merge"] = "rbxassetid://95363715175258",
	["table-cells-split"] = "rbxassetid://114799086088649",
	["table-columns-split"] = "rbxassetid://111011625447949",
	["table-of-contents"] = "rbxassetid://135044763275414",
	["table-properties"] = "rbxassetid://125062886015372",
	["table-rows-split"] = "rbxassetid://96443733673997",
	["table"] = "rbxassetid://109109148250737",
	["tablet-smartphone"] = "rbxassetid://133680859813404",
	["tablet"] = "rbxassetid://128403991264386",
	["tablets"] = "rbxassetid://80835787970735",
	["tag"] = "rbxassetid://129104970103940",
	["tags"] = "rbxassetid://107179263080798",
	["tally-1"] = "rbxassetid://115301298241643",
	["tally-2"] = "rbxassetid://110363186864027",
	["tally-3"] = "rbxassetid://97655344572540",
	["tally-4"] = "rbxassetid://102633494371890",
	["tally-5"] = "rbxassetid://88031817475886",
	["tangent"] = "rbxassetid://123263132981724",
	["target"] = "rbxassetid://87563802520297",
	["telescope"] = "rbxassetid://91755049143647",
	["tent-tree"] = "rbxassetid://76698322463977",
	["tent"] = "rbxassetid://109779587826330",
	["terminal"] = "rbxassetid://106783148545356",
	["test-tube-diagonal"] = "rbxassetid://75662704378840",
	["test-tube"] = "rbxassetid://98801015650164",
	["test-tubes"] = "rbxassetid://92555361447433",
	["text-align-center"] = "rbxassetid://84051028246390",
	["text-align-end"] = "rbxassetid://130041738343555",
	["text-align-justify"] = "rbxassetid://80279880143030",
	["text-align-start"] = "rbxassetid://134489585487649",
	["text-cursor-input"] = "rbxassetid://107551944047171",
	["text-cursor"] = "rbxassetid://115984654447300",
	["text-initial"] = "rbxassetid://129458097472087",
	["text-quote"] = "rbxassetid://139278366448736",
	["text-search"] = "rbxassetid://92345384671606",
	["text-select"] = "rbxassetid://117087320884956",
	["text-wrap"] = "rbxassetid://114804318314018",
	["theater"] = "rbxassetid://108558145549163",
	["thermometer-snowflake"] = "rbxassetid://121876188028425",
	["thermometer-sun"] = "rbxassetid://106693240074310",
	["thermometer"] = "rbxassetid://106546011492311",
	["thumbs-down"] = "rbxassetid://87794009914015",
	["thumbs-up"] = "rbxassetid://111137070767020",
	["ticket-check"] = "rbxassetid://105428777212507",
	["ticket-minus"] = "rbxassetid://78966299769328",
	["ticket-percent"] = "rbxassetid://80834774406405",
	["ticket-plus"] = "rbxassetid://110086734392189",
	["ticket-slash"] = "rbxassetid://89045681172265",
	["ticket-x"] = "rbxassetid://88674114109926",
	["ticket"] = "rbxassetid://126527071492145",
	["tickets-plane"] = "rbxassetid://100367018248695",
	["tickets"] = "rbxassetid://135268612687833",
	["timer-off"] = "rbxassetid://110916370767271",
	["timer-reset"] = "rbxassetid://110052125369932",
	["timer"] = "rbxassetid://85473888890506",
	["toggle-left"] = "rbxassetid://85887872573050",
	["toggle-right"] = "rbxassetid://90411952142550",
	["toilet"] = "rbxassetid://80930782432931",
	["tool-case"] = "rbxassetid://87533537832522",
	["tornado"] = "rbxassetid://88358291515768",
	["torus"] = "rbxassetid://70855707283051",
	["touchpad-off"] = "rbxassetid://78784008075456",
	["touchpad"] = "rbxassetid://74882354908014",
	["tower-control"] = "rbxassetid://95937619060532",
	["toy-brick"] = "rbxassetid://86293483924633",
	["tractor"] = "rbxassetid://103376704722051",
	["traffic-cone"] = "rbxassetid://74110220470369",
	["train-front-tunnel"] = "rbxassetid://105194827005114",
	["train-front"] = "rbxassetid://125237934215370",
	["train-track"] = "rbxassetid://77451032453723",
	["tram-front"] = "rbxassetid://93315182364998",
	["transgender"] = "rbxassetid://135530817673639",
	["trash-2"] = "rbxassetid://109843431391323",
	["trash"] = "rbxassetid://106723740584310",
	["tree-deciduous"] = "rbxassetid://123124389219004",
	["tree-palm"] = "rbxassetid://103846705893963",
	["tree-pine"] = "rbxassetid://124662547202594",
	["trees"] = "rbxassetid://121203841375919",
	["trello"] = "rbxassetid://130987241149527",
	["trending-down"] = "rbxassetid://139309232226438",
	["trending-up-down"] = "rbxassetid://85083293981691",
	["trending-up"] = "rbxassetid://81819858538839",
	["triangle-alert"] = "rbxassetid://125920361880643",
	["triangle-dashed"] = "rbxassetid://124324079103935",
	["triangle-right"] = "rbxassetid://116930791412791",
	["triangle"] = "rbxassetid://126330486745540",
	["trophy"] = "rbxassetid://131545003268773",
	["truck-electric"] = "rbxassetid://111873446387359",
	["truck"] = "rbxassetid://86662707764771",
	["turkish-lira"] = "rbxassetid://114589876174070",
	["turntable"] = "rbxassetid://129870346487856",
	["turtle"] = "rbxassetid://118295081560334",
	["tv-minimal-play"] = "rbxassetid://99201833426972",
	["tv-minimal"] = "rbxassetid://100382201729427",
	["tv"] = "rbxassetid://135687724791776",
	["twitch"] = "rbxassetid://71383308134888",
	["twitter"] = "rbxassetid://88791703276842",
	["type-outline"] = "rbxassetid://80108627791690",
	["type"] = "rbxassetid://133543553793564",
	["umbrella-off"] = "rbxassetid://72395143739955",
	["umbrella"] = "rbxassetid://127502210274589",
	["underline"] = "rbxassetid://123709229216544",
	["undo-2"] = "rbxassetid://113885292059932",
	["undo-dot"] = "rbxassetid://132055277744844",
	["undo"] = "rbxassetid://111258459077271",
	["unfold-horizontal"] = "rbxassetid://117128358526398",
	["unfold-vertical"] = "rbxassetid://116593025265499",
	["ungroup"] = "rbxassetid://106674800451003",
	["university"] = "rbxassetid://84652528263642",
	["unlink-2"] = "rbxassetid://128131898892572",
	["unlink"] = "rbxassetid://139835795227752",
	["unplug"] = "rbxassetid://90171381619874",
	["upload"] = "rbxassetid://138212042425501",
	["usb"] = "rbxassetid://117230058949613",
	["user-check"] = "rbxassetid://81775205032725",
	["user-cog"] = "rbxassetid://92795491530865",
	["user-lock"] = "rbxassetid://78892639693821",
	["user-minus"] = "rbxassetid://126976941957511",
	["user-pen"] = "rbxassetid://87445472574836",
	["user-plus"] = "rbxassetid://118514469915884",
	["user-round-check"] = "rbxassetid://118794737621941",
	["user-round-cog"] = "rbxassetid://78239503290053",
	["user-round-minus"] = "rbxassetid://98944176636447",
	["user-round-pen"] = "rbxassetid://108155244324878",
	["user-round-plus"] = "rbxassetid://113301899567470",
	["user-round-search"] = "rbxassetid://71565774381870",
	["user-round-x"] = "rbxassetid://122367980560930",
	["user-round"] = "rbxassetid://136485052187963",
	["user-search"] = "rbxassetid://101335649828115",
	["user-star"] = "rbxassetid://98777846316000",
	["user-x"] = "rbxassetid://139748155894754",
	["user"] = "rbxassetid://81589895647169",
	["users-round"] = "rbxassetid://103005444008339",
	["users"] = "rbxassetid://115398113982385",
	["utensils-crossed"] = "rbxassetid://109520762270383",
	["utensils"] = "rbxassetid://139952569804235",
	["utility-pole"] = "rbxassetid://101965541238242",
	["variable"] = "rbxassetid://104743088438151",
	["vault"] = "rbxassetid://108049164599845",
	["vector-square"] = "rbxassetid://86713728565344",
	["vegan"] = "rbxassetid://119489190688082",
	["venetian-mask"] = "rbxassetid://102636443033920",
	["venus-and-mars"] = "rbxassetid://120227752103771",
	["venus"] = "rbxassetid://82891342220859",
	["vibrate-off"] = "rbxassetid://113446447326246",
	["vibrate"] = "rbxassetid://108330910738733",
	["video-off"] = "rbxassetid://132239189859305",
	["video"] = "rbxassetid://107587444636945",
	["videotape"] = "rbxassetid://114816894323398",
	["view"] = "rbxassetid://118717253976805",
	["voicemail"] = "rbxassetid://134313454010227",
	["volleyball"] = "rbxassetid://83889351124153",
	["volume-1"] = "rbxassetid://98514588731639",
	["volume-2"] = "rbxassetid://89344380902620",
	["volume-off"] = "rbxassetid://103047478058767",
	["volume-x"] = "rbxassetid://139252359189540",
	["volume"] = "rbxassetid://103236289817396",
	["vote"] = "rbxassetid://89409762851246",
	["wallet-cards"] = "rbxassetid://129728715308337",
	["wallet-minimal"] = "rbxassetid://137800448816116",
	["wallet"] = "rbxassetid://132331555762628",
	["wallpaper"] = "rbxassetid://74682121235494",
	["wand-sparkles"] = "rbxassetid://82546429942392",
	["wand"] = "rbxassetid://114580617777835",
	["warehouse"] = "rbxassetid://78388887451080",
	["washing-machine"] = "rbxassetid://104194127573858",
	["watch"] = "rbxassetid://130544621618405",
	["waves-ladder"] = "rbxassetid://101808619355514",
	["waves"] = "rbxassetid://96340135183647",
	["waypoints"] = "rbxassetid://102450133666017",
	["webcam"] = "rbxassetid://104148487911129",
	["webhook-off"] = "rbxassetid://96370548093471",
	["webhook"] = "rbxassetid://112812457747322",
	["weight"] = "rbxassetid://103860559844854",
	["wheat-off"] = "rbxassetid://133294844612307",
	["wheat"] = "rbxassetid://85261952080359",
	["whole-word"] = "rbxassetid://90111083954485",
	["wifi-cog"] = "rbxassetid://110500263326209",
	["wifi-high"] = "rbxassetid://81954601342139",
	["wifi-low"] = "rbxassetid://138217335635913",
	["wifi-off"] = "rbxassetid://74113634330106",
	["wifi-pen"] = "rbxassetid://91290205064712",
	["wifi-sync"] = "rbxassetid://84043971055177",
	["wifi-zero"] = "rbxassetid://124286465246123",
	["wifi"] = "rbxassetid://104669375183960",
	["wind-arrow-down"] = "rbxassetid://127753987414870",
	["wind"] = "rbxassetid://114551690399915",
	["wine-off"] = "rbxassetid://108294164302317",
	["wine"] = "rbxassetid://115743721332829",
	["workflow"] = "rbxassetid://99186544029189",
	["worm"] = "rbxassetid://115752311548091",
	["wrench"] = "rbxassetid://112148279212860",
	["x"] = "rbxassetid://110786993356448",
	["youtube"] = "rbxassetid://123663668456341",
	["zap-off"] = "rbxassetid://81385483183652",
	["zap"] = "rbxassetid://130551565616516",
	["zoom-in"] = "rbxassetid://127956924984803",
	["zoom-out"] = "rbxassetid://108334162607319",
	["balloon"] = "rbxassetid://97489111621526",
	["beef-off"] = "rbxassetid://99869959725200",
	["book-search"] = "rbxassetid://132585409504950",
	["calendars"] = "rbxassetid://130944763042289",
	["cannabis-off"] = "rbxassetid://101938500363812",
	["cctv-off"] = "rbxassetid://75925370187295",
	["cigarette"] = "rbxassetid://137149549886852",
	["circle-pile"] = "rbxassetid://116353155251541",
	["cloud-backup"] = "rbxassetid://111649579696132",
	["cloud-sync"] = "rbxassetid://79393911188593",
	["database-search"] = "rbxassetid://92017137080138",
	["ellipse"] = "rbxassetid://71559658267482",
	["fingerprint-pattern"] = "rbxassetid://80934710831288",
	["fishing-hook"] = "rbxassetid://121038780855899",
	["fishing-rod"] = "rbxassetid://71754848048049",
	["form"] = "rbxassetid://72999643971000",
	["git-merge-conflict"] = "rbxassetid://85677801675703",
	["globe-off"] = "rbxassetid://77775243585824",
	["globe-x"] = "rbxassetid://109268097029296",
	["hd"] = "rbxassetid://71682790698278",
	["image"] = "rbxassetid://112751259236831",
	["layers-plus"] = "rbxassetid://77587765623057",
	["lens-concave"] = "rbxassetid://94819631937027",
	["lens-convex"] = "rbxassetid://74736504195474",
	["line-dot-right-horizontal"] = "rbxassetid://104718593155221",
	["line-style"] = "rbxassetid://90176717785772",
	["map-pin-search"] = "rbxassetid://89065012915078",
	["message-circle-check"] = "rbxassetid://132772297689418",
	["message-square-check"] = "rbxassetid://125789987055668",
	["metronome"] = "rbxassetid://101991829345965",
	["mirror-rectangular"] = "rbxassetid://109046769760336",
	["mirror-round"] = "rbxassetid://121534049429097",
	["mouse-left"] = "rbxassetid://99144293708743",
	["mouse-right"] = "rbxassetid://88331710212594",
	["printer-x"] = "rbxassetid://103002721801548",
	["radio-off"] = "rbxassetid://80359258046586",
	["road"] = "rbxassetid://120251329173530",
	["scooter"] = "rbxassetid://100035452787934",
	["search-alert"] = "rbxassetid://127597984617505",
	["shelving-unit"] = "rbxassetid://80116568514793",
	["shield-cog-corner"] = "rbxassetid://111694066132698",
	["shield-cog"] = "rbxassetid://129235695057857",
	["sport-shoe"] = "rbxassetid://120495992692630",
	["square-arrow-right-enter"] = "rbxassetid://138867831495334",
	["square-arrow-right-exit"] = "rbxassetid://133688575845430",
	["square-centerline-dashed-horizontal"] = "rbxassetid://77780104374341",
	["square-centerline-dashed-vertical"] = "rbxassetid://107878435803525",
	["stone"] = "rbxassetid://135161057497830",
	["toolbox"] = "rbxassetid://85341033903792",
	["towel-rack"] = "rbxassetid://125223915620991",
	["user-key"] = "rbxassetid://105403041782190",
	["user-round-key"] = "rbxassetid://124547549008939",
	["van"] = "rbxassetid://122066377022942",
	["waves-arrow-down"] = "rbxassetid://129215220911792",
	["waves-arrow-up"] = "rbxassetid://102314705716217",
	["weight-tilde"] = "rbxassetid://112081212176951",
	["x-line-top"] = "rbxassetid://140592656289509",
	["zodiac-aquarius"] = "rbxassetid://74560047770362",
	["zodiac-aries"] = "rbxassetid://73255859670234",
	["zodiac-cancer"] = "rbxassetid://131985162532947",
	["zodiac-capricorn"] = "rbxassetid://97859568140652",
	["zodiac-gemini"] = "rbxassetid://80997588122992",
	["zodiac-leo"] = "rbxassetid://75509406718106",
	["zodiac-libra"] = "rbxassetid://113222735060218",
	["zodiac-ophiuchus"] = "rbxassetid://129180108892480",
	["zodiac-pisces"] = "rbxassetid://95845819440327",
	["zodiac-sagittarius"] = "rbxassetid://82651026742181",
	["zodiac-scorpio"] = "rbxassetid://113640924054631",
	["zodiac-taurus"] = "rbxassetid://123053219704400",
	["zodiac-virgo"] = "rbxassetid://99462994613661",
}

local ValorLIB = {}
ValorLIB.__index = ValorLIB
ValorLIB.Version = "3.0"
ValorLIB.WatermarkCredit = "made by developer Valor"
ValorLIB.ColorAnimations = false
ValorLIB.Flags = {}
ValorLIB.Controls = {}
ValorLIB.Configs = {}
ValorLIB.Connections = {}
ValorLIB.ThemeBindings = {}
ValorLIB.ThemeRefreshCallbacks = {}
ValorLIB.MenuKeybind = Enum.KeyCode.RightShift
ValorLIB.UserScale = 1
ValorLIB.Unloaded = false

-- Weak-keyed active tween cache to prevent RAM pileup during rapid animations
local ActiveTweens = setmetatable({}, { __mode = "k" })

-- ============================================================================
-- HIGH-CONTRAST OBSIDIAN x CRIMSON LIQUID-GLASS THEME PRESETS
-- ============================================================================
ValorLIB.ThemePresets = {
    ["Crimson Valor"] = {
        Background = Color3.fromRGB(9, 6, 9),
        Section = Color3.fromRGB(16, 10, 14),
        Element = Color3.fromRGB(27, 17, 23),
        Hover = Color3.fromRGB(44, 24, 34),
        Input = Color3.fromRGB(7, 4, 7),
        Border = Color3.fromRGB(196, 52, 86),
        ShadowGlow = Color3.fromRGB(255, 28, 72),
        Text = Color3.fromRGB(252, 248, 250),
        DimText = Color3.fromRGB(168, 148, 158),
        Accent = Color3.fromRGB(255, 32, 78),
        AccentDeep = Color3.fromRGB(178, 12, 50),
        AccentSoft = Color3.fromRGB(255, 124, 154),
    },
    ["Ocean Blue"] = {
        Background = Color3.fromRGB(7, 10, 17),
        Section = Color3.fromRGB(13, 19, 30),
        Element = Color3.fromRGB(21, 31, 48),
        Hover = Color3.fromRGB(32, 46, 72),
        Input = Color3.fromRGB(5, 8, 14),
        Border = Color3.fromRGB(66, 134, 224),
        ShadowGlow = Color3.fromRGB(46, 138, 255),
        Text = Color3.fromRGB(244, 248, 255),
        DimText = Color3.fromRGB(142, 160, 186),
        Accent = Color3.fromRGB(56, 140, 255),
        AccentDeep = Color3.fromRGB(24, 82, 194),
        AccentSoft = Color3.fromRGB(132, 190, 255),
    },
    ["Emerald"] = {
        Background = Color3.fromRGB(6, 13, 10),
        Section = Color3.fromRGB(11, 22, 18),
        Element = Color3.fromRGB(19, 36, 29),
        Hover = Color3.fromRGB(29, 54, 43),
        Input = Color3.fromRGB(5, 10, 8),
        Border = Color3.fromRGB(46, 168, 114),
        ShadowGlow = Color3.fromRGB(38, 214, 136),
        Text = Color3.fromRGB(242, 252, 246),
        DimText = Color3.fromRGB(136, 170, 154),
        Accent = Color3.fromRGB(40, 214, 136),
        AccentDeep = Color3.fromRGB(16, 138, 84),
        AccentSoft = Color3.fromRGB(124, 244, 186),
    },
    ["Violet"] = {
        Background = Color3.fromRGB(10, 8, 18),
        Section = Color3.fromRGB(18, 15, 30),
        Element = Color3.fromRGB(29, 24, 48),
        Hover = Color3.fromRGB(44, 36, 70),
        Input = Color3.fromRGB(8, 6, 14),
        Border = Color3.fromRGB(142, 110, 224),
        ShadowGlow = Color3.fromRGB(152, 120, 255),
        Text = Color3.fromRGB(248, 246, 255),
        DimText = Color3.fromRGB(160, 152, 188),
        Accent = Color3.fromRGB(152, 124, 255),
        AccentDeep = Color3.fromRGB(96, 66, 204),
        AccentSoft = Color3.fromRGB(206, 192, 255),
    },
    ["Cyan"] = {
        Background = Color3.fromRGB(6, 12, 16),
        Section = Color3.fromRGB(11, 21, 27),
        Element = Color3.fromRGB(19, 34, 42),
        Hover = Color3.fromRGB(28, 50, 62),
        Input = Color3.fromRGB(5, 9, 12),
        Border = Color3.fromRGB(44, 164, 186),
        ShadowGlow = Color3.fromRGB(42, 204, 224),
        Text = Color3.fromRGB(242, 250, 252),
        DimText = Color3.fromRGB(138, 166, 176),
        Accent = Color3.fromRGB(42, 204, 224),
        AccentDeep = Color3.fromRGB(16, 132, 154),
        AccentSoft = Color3.fromRGB(130, 234, 246),
    },
}

ValorLIB.CurrentThemeName = "Crimson Valor"
ValorLIB.Theme = {}
for k, v in pairs(ValorLIB.ThemePresets["Crimson Valor"]) do
    ValorLIB.Theme[k] = v
end

-- ============================================================================
-- ZERO-RAM-LEAK TWEEN & OBSIDIAN EDGE/SHADOW PRIMITIVES
-- ============================================================================
local function TrackConn(conn)
    table.insert(ValorLIB.Connections, conn)
    return conn
end

local function Tween(obj, props, duration, style, dir)
    if not obj or not obj.Parent then
        return nil
    end
    local prev = ActiveTweens[obj]
    if prev then
        pcall(function()
            prev:Cancel()
        end)
    end
    local info = TweenInfo.new(
        duration or 0.24,
        style or Enum.EasingStyle.Quint,
        dir or Enum.EasingDirection.Out
    )
    local tw = TweenService:Create(obj, info, props)
    ActiveTweens[obj] = tw
    tw:Play()
    return tw
end

local function ApplyColor(obj, props, duration)
    if not obj or not obj.Parent then
        return nil
    end
    if ValorLIB.ColorAnimations then
        return Tween(obj, props, duration or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    else
        for k, v in pairs(props) do
            obj[k] = v
        end
        return nil
    end
end

function ValorLIB:SetColorAnimations(enabled)
    self.ColorAnimations = enabled and true or false
end

local function ResolveIcon(icon)
    if type(icon) == "number" then
        return "rbxassetid://" .. tostring(icon)
    end
    if type(icon) ~= "string" or icon == "" then
        return ""
    end
    if string.sub(icon, 1, 13) == "rbxassetid://" or string.sub(icon, 1, 11) == "rbxasset://" then
        return icon
    end
    if string.match(icon, "^%d+$") then
        return "rbxassetid://" .. icon
    end
    local key = string.lower(icon)
    return LucideIcons[key] or ""
end

local function BindTheme(instance, property, themeKey)
    if not instance then
        return
    end
    instance[property] = ValorLIB.Theme[themeKey]
    table.insert(ValorLIB.ThemeBindings, {
        Instance = instance,
        Property = property,
        Key = themeKey,
    })
end

function ValorLIB:SetTheme(presetName)
    local preset = self.ThemePresets[presetName]
    if not preset then
        return
    end
    self.CurrentThemeName = presetName
    for k, v in pairs(preset) do
        self.Theme[k] = v
    end
    for i = #self.ThemeBindings, 1, -1 do
        local b = self.ThemeBindings[i]
        if b.Instance and b.Instance.Parent then
            ApplyColor(b.Instance, { [b.Property] = self.Theme[b.Key] }, 0.2)
        else
            table.remove(self.ThemeBindings, i)
        end
    end
    for i = #self.ThemeRefreshCallbacks, 1, -1 do
        local ok = pcall(self.ThemeRefreshCallbacks[i])
        if not ok then
            table.remove(self.ThemeRefreshCallbacks, i)
        end
    end
end

local function AddCorner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 12)
    c.Parent = parent
    return c
end

-- Obsidian-Inspired Double-Stroke Edge Outline (Vivid Inner Edge + Crisp Outer Dark Halo)
local function AddObsidianOutline(parent, thickness, transparency, accentLit)
    local darkHalo = Instance.new("UIStroke")
    darkHalo.Name = "OuterShadowStroke"
    darkHalo.Color = Color3.fromRGB(0, 0, 0)
    darkHalo.Thickness = (thickness or 1.4) + 1.8
    darkHalo.Transparency = 0.42
    darkHalo.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    darkHalo.LineJoinMode = Enum.LineJoinMode.Round
    darkHalo.ZIndex = 1
    darkHalo.Parent = parent

    local innerStroke = Instance.new("UIStroke")
    innerStroke.Name = "VividEdgeStroke"
    innerStroke.Thickness = thickness or 1.4
    innerStroke.Transparency = transparency or 0.24
    innerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    innerStroke.LineJoinMode = Enum.LineJoinMode.Round
    innerStroke.ZIndex = 2
    innerStroke.Parent = parent
    BindTheme(innerStroke, "Color", accentLit and "Accent" or "Border")

    return innerStroke, darkHalo
end

-- Real 9-Slice Soft Drop Shadow + Subtle Tinted Outer Glow (Zero Corner Artifacts!)
local function AddSoftShadow(parent, spread, transparency, tinted)
    local holder = Instance.new("Frame")
    holder.Name = "SoftShadowHolder"
    holder.BackgroundTransparency = 1
    holder.Size = UDim2.new(1, 0, 1, 0)
    holder.ZIndex = math.max(1, (parent.ZIndex or 10) - 1)
    holder.Parent = parent

    local shadow = Instance.new("ImageLabel")
    shadow.Name = "DropShadow"
    shadow.BackgroundTransparency = 1
    shadow.AnchorPoint = Vector2.new(0.5, 0.5)
    shadow.Position = UDim2.new(0.5, 0, 0.5, 3)
    shadow.Size = UDim2.new(1, spread or 44, 1, spread or 44)
    shadow.Image = "rbxassetid://6014261993"
    shadow.ScaleType = Enum.ScaleType.Slice
    shadow.SliceCenter = Rect.new(49, 49, 450, 450)
    shadow.ImageTransparency = transparency or 0.32
    shadow.ZIndex = holder.ZIndex
    shadow.Parent = holder

    if tinted then
        BindTheme(shadow, "ImageColor3", "ShadowGlow")
    else
        shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    end
    return shadow
end

local function AddAccentGradient(parent)
    local g = Instance.new("UIGradient")
    g.Rotation = 120
    g.Parent = parent
    local function sync()
        g.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ValorLIB.Theme.AccentSoft),
            ColorSequenceKeypoint.new(0.45, ValorLIB.Theme.Accent),
            ColorSequenceKeypoint.new(1, ValorLIB.Theme.AccentDeep),
        })
    end
    sync()
    table.insert(ValorLIB.ThemeRefreshCallbacks, sync)
    return g
end

local function CreateIcon(parent, iconName, sizePx, themeKey, pos, anchor)
    local img = Instance.new("ImageLabel")
    img.BackgroundTransparency = 1
    img.Size = UDim2.fromOffset(sizePx or 18, sizePx or 18)
    img.Position = pos or UDim2.new(0, 0, 0, 0)
    img.AnchorPoint = anchor or Vector2.new(0, 0)
    img.Image = ResolveIcon(iconName)
    img.ScaleType = Enum.ScaleType.Fit
    img.Parent = parent
    if themeKey then
        BindTheme(img, "ImageColor3", themeKey)
    else
        img.ImageColor3 = Color3.new(1, 1, 1)
    end
    return img
end

local function CreateLabel(parent, props)
    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Text = props.Text or ""
    lbl.TextSize = props.TextSize or 14
    lbl.FontFace = props.Font or Font.fromEnum(Enum.Font.GothamMedium)
    lbl.TextXAlignment = props.Align or Enum.TextXAlignment.Left
    lbl.TextYAlignment = props.VAlign or Enum.TextYAlignment.Center
    lbl.TextWrapped = props.Wrapped or false
    lbl.TextTruncate = props.Wrapped and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd
    lbl.Size = props.Size or UDim2.new(1, 0, 1, 0)
    lbl.Position = props.Pos or UDim2.new(0, 0, 0, 0)
    lbl.AnchorPoint = props.Anchor or Vector2.new(0, 0)
    lbl.ZIndex = props.Z or 2
    lbl.Parent = parent
    if props.RawColor then
        lbl.TextColor3 = props.RawColor
    else
        BindTheme(lbl, "TextColor3", props.Color or "Text")
    end
    return lbl
end

local function RoundNumber(val, decimals)
    local mult = 10 ^ (decimals or 0)
    return math.floor(val * mult + 0.5) / mult
end

local function FormatJoinedDate(accountAgeDays)
    local days = tonumber(accountAgeDays) or 0
    local joinedEpoch = math.max(0, os.time() - days * 86400)
    local ok, formatted = pcall(function()
        return os.date("%b %d, %Y", joinedEpoch)
    end)
    return (ok and formatted) or "Unknown"
end

-- ============================================================================
-- ROOT SCREENGUI (NO BOTTOM-RIGHT WATERMARK - TOP BAR ONLY)
-- ============================================================================
local function GetGuiParent()
    if LocalPlayer then
        local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5)
        if pg then
            return pg
        end
    end
    return game:GetService("CoreGui")
end

function ValorLIB:_EnsureRoot()
    if self.ScreenGui and self.ScreenGui.Parent then
        return self.ScreenGui
    end

    local parent = GetGuiParent()
    local old = parent:FindFirstChild("ValorLIB_Root")
    if old then
        old:Destroy()
    end

    local gui = Instance.new("ScreenGui")
    gui.Name = "ValorLIB_Root"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.DisplayOrder = 100
    gui.Parent = parent
    self.ScreenGui = gui

    local notifHolder = Instance.new("Frame")
    notifHolder.Name = "Notifications"
    notifHolder.BackgroundTransparency = 1
    notifHolder.AnchorPoint = Vector2.new(1, 0)
    notifHolder.Position = UDim2.new(1, -22, 0, 68)
    notifHolder.Size = UDim2.fromOffset(344, 520)
    notifHolder.ZIndex = 90
    notifHolder.Parent = gui

    local nl = Instance.new("UIListLayout")
    nl.SortOrder = Enum.SortOrder.LayoutOrder
    nl.Padding = UDim.new(0, 10)
    nl.HorizontalAlignment = Enum.HorizontalAlignment.Right
    nl.VerticalAlignment = Enum.VerticalAlignment.Top
    nl.Parent = notifHolder
    self.NotifHolder = notifHolder

    return gui
end

-- ============================================================================
-- NATIVE 3D VIEWPORTFRAME VALOR LOADING SCREEN (PURE FADE-OUT, 0 MB LEFTOVER)
-- ============================================================================
function ValorLIB:_Play3DLoadScreen(durationSec, spriteAsset)
    durationSec = durationSec or 6
    if durationSec <= 0 then
        return
    end

    local gui = self:_EnsureRoot()
    local userUpper = string.upper((LocalPlayer and LocalPlayer.DisplayName) or "USER")

    local overlay = Instance.new("Frame")
    overlay.Name = "Valor3DLoadOverlay"
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundColor3 = Color3.fromRGB(5, 2, 4)
    overlay.BackgroundTransparency = 0
    overlay.ZIndex = 200
    overlay.Parent = gui

    -- Subtle radial crimson vignette glow behind 3D logo
    local glowImg = Instance.new("ImageLabel")
    glowImg.AnchorPoint = Vector2.new(0.5, 0.5)
    glowImg.Position = UDim2.new(0.5, 0, 0.44, 0)
    glowImg.Size = UDim2.fromOffset(620, 620)
    glowImg.BackgroundTransparency = 1
    glowImg.Image = "rbxassetid://6014261993"
    glowImg.ImageColor3 = self.Theme.Accent
    glowImg.ImageTransparency = 0.72
    glowImg.ZIndex = 201
    glowImg.Parent = overlay

    -- Optional Sprite Sheet OR Native Real-Time 3D ViewportFrame VALOR Emblem
    local spriteImg, vp, worldModel, cam, leftArm, rightArm
    if type(spriteAsset) == "string" and spriteAsset ~= "" then
        spriteImg = Instance.new("ImageLabel")
        spriteImg.AnchorPoint = Vector2.new(0.5, 0.5)
        spriteImg.Position = UDim2.new(0.5, 0, 0.43, 0)
        spriteImg.Size = UDim2.fromOffset(300, 300)
        spriteImg.BackgroundTransparency = 1
        spriteImg.Image = spriteAsset
        spriteImg.ImageRectSize = Vector2.new(170, 170)
        spriteImg.ZIndex = 202
        spriteImg.Parent = overlay
    else
        vp = Instance.new("ViewportFrame")
        vp.AnchorPoint = Vector2.new(0.5, 0.5)
        vp.Position = UDim2.new(0.5, 0, 0.42, 0)
        vp.Size = UDim2.fromOffset(320, 240)
        vp.BackgroundTransparency = 1
        vp.LightColor = Color3.fromRGB(255, 245, 248)
        vp.Ambient = Color3.fromRGB(210, 195, 202)
        vp.LightDirection = Vector3.new(-0.4, -0.7, -0.9)
        vp.ZIndex = 202
        vp.Parent = overlay

        worldModel = Instance.new("WorldModel")
        worldModel.Parent = vp

        cam = Instance.new("Camera")
        cam.FieldOfView = 34
        cam.CFrame = CFrame.new(Vector3.new(0, 0, 10.5), Vector3.zero)
        cam.Parent = vp
        vp.CurrentCamera = cam

        -- Left 3D Crimson Prism Arm of "V"
        leftArm = Instance.new("Part")
        leftArm.Anchored = true
        leftArm.Material = Enum.Material.Neon
        leftArm.Color = self.Theme.Accent
        leftArm.Size = Vector3.new(0.95, 3.1, 0.72)
        leftArm.CFrame = CFrame.new(0, 0, 0)
        leftArm.Parent = worldModel

        -- Right 3D Solid Crisp White Arm of "V" (Zero ghosting!)
        rightArm = Instance.new("Part")
        rightArm.Anchored = true
        rightArm.Material = Enum.Material.SmoothPlastic
        rightArm.Color = Color3.fromRGB(255, 255, 255)
        rightArm.Size = Vector3.new(0.9, 3.1, 0.68)
        rightArm.Transparency = 1
        rightArm.CFrame = CFrame.new(0, 0, 0)
        rightArm.Parent = worldModel
    end

    -- Bold tight "ALOR" wordmark appearing right beside 3D "V"
    local alorLbl = CreateLabel(overlay, {
        Text = "ALOR",
        TextSize = 62,
        Font = Font.fromEnum(Enum.Font.GothamBlack),
        Align = Enum.TextXAlignment.Left,
        Anchor = Vector2.new(0, 0.5),
        Pos = UDim2.new(0.5, -52, 0.42, 2),
        Size = UDim2.fromOffset(260, 74),
        RawColor = Color3.fromRGB(255, 255, 255),
        Z = 203,
    })
    alorLbl.TextTransparency = 1

    -- Hero Greeting: WELCOME (USER) TO VALOR VIP
    local heroLbl = CreateLabel(overlay, {
        Text = "WELCOME " .. userUpper .. " TO VALOR VIP",
        TextSize = 18,
        Font = Font.fromEnum(Enum.Font.GothamBold),
        Align = Enum.TextXAlignment.Center,
        Anchor = Vector2.new(0.5, 0),
        Pos = UDim2.new(0.5, 0, 0.65, 0),
        Size = UDim2.fromOffset(520, 26),
        Color = "Text",
        Z = 203,
    })

    local track = Instance.new("Frame")
    track.AnchorPoint = Vector2.new(0.5, 0)
    track.Position = UDim2.new(0.5, 0, 0.71, 0)
    track.Size = UDim2.fromOffset(420, 8)
    track.BackgroundColor3 = Color3.fromRGB(22, 13, 18)
    track.ClipsDescendants = true
    track.ZIndex = 203
    track.Parent = overlay
    AddCorner(track, 99)
    AddObsidianOutline(track, 1, 0.45, false)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BorderSizePixel = 0
    fill.BackgroundColor3 = Color3.new(1, 1, 1)
    fill.ZIndex = 204
    fill.Parent = track
    AddCorner(fill, 99)
    AddAccentGradient(fill)

    local statusLbl = CreateLabel(overlay, {
        Text = "Loading ValorLIB Core Scripts...",
        TextSize = 12,
        Font = Font.fromEnum(Enum.Font.RobotoMono),
        Anchor = Vector2.new(0.5, 0),
        Pos = UDim2.new(0.5, -60, 0.745, 0),
        Size = UDim2.fromOffset(300, 18),
        Color = "DimText",
        Z = 203,
    })

    local pctLbl = CreateLabel(overlay, {
        Text = "0%",
        TextSize = 12,
        Font = Font.fromEnum(Enum.Font.RobotoMono),
        Align = Enum.TextXAlignment.Right,
        Anchor = Vector2.new(0.5, 0),
        Pos = UDim2.new(0.5, 160, 0.745, 0),
        Size = UDim2.fromOffset(100, 18),
        Color = "AccentSoft",
        Z = 203,
    })

    local function seg(p, a, b)
        return math.clamp((p - a) / (b - a), 0, 1)
    end
    local function easeOutQuint(t)
        return 1 - (1 - t) ^ 5
    end
    local function easeInOutQuart(t)
        return t < 0.5 and (8 * t ^ 4) or (1 - ((-2 * t + 2) ^ 4) / 2)
    end

    local startT = os.clock()
    local animDur = math.max(0.8, durationSec - 0.55)
    while true do
        local elapsed = os.clock() - startT
        local p = math.clamp(elapsed / animDur, 0, 1)

        fill.Size = UDim2.new(p, 0, 1, 0)
        local pct = math.floor(p * 100 + 0.5)
        pctLbl.Text = tostring(pct) .. "%"

        if pct < 26 then
            statusLbl.Text = "Loading ValorLIB Core Scripts..."
        elseif pct < 56 then
            statusLbl.Text = "Compiling Lucide Icons & Shaders..."
        elseif pct < 86 then
            statusLbl.Text = "Mounting Liquid-Glass UI..."
        else
            statusLbl.Text = "Launching Valor VIP..."
        end

        if spriteImg then
            local idx = math.min(35, math.floor(p * 36))
            spriteImg.ImageRectOffset = Vector2.new((idx % 6) * 170, math.floor(idx / 6) * 170)
        elseif vp and leftArm and rightArm and cam then
            local s1 = easeOutQuint(seg(p, 0.0, 0.28))
            local s2 = easeInOutQuart(seg(p, 0.22, 0.50))
            local s3 = easeInOutQuart(seg(p, 0.48, 0.72))

            -- Camera smooth dolly-in
            cam.CFrame = CFrame.new(Vector3.new(0, 0, 11.2 - 1.4 * easeOutQuint(seg(p, 0, 0.65))), Vector3.zero)

            local spinY = (1 - easeOutQuint(seg(p, 0.0, 0.36))) * math.rad(165) + math.sin(s2 * math.pi) * math.rad(22)
            local spinX = (1 - easeOutQuint(seg(p, 0.0, 0.34))) * math.rad(34)
            local rootCF = CFrame.Angles(spinX, spinY, 0)

            -- Stretch cube -> pillar -> left diagonal arm of V
            local hScale = 0.38 + 0.62 * easeInOutQuart(seg(p, 0.1, 0.3))
            leftArm.Size = Vector3.new(0.92, 3.05 * hScale, 0.68)
            leftArm.CFrame = rootCF * CFrame.new(-0.56 * s2, 0, 0) * CFrame.Angles(0, 0, math.rad(21 * s2))

            -- Solid white right arm swings smoothly into V right stroke
            local armVis = seg(p, 0.22, 0.30)
            rightArm.Transparency = 1 - armVis
            local swing = easeOutQuint(seg(p, 0.24, 0.52))
            rightArm.CFrame = rootCF * CFrame.new(0.56 * swing, 0, 0) * CFrame.Angles(0, 0, math.rad(21 * (1 - swing) - 21 * swing))

            -- Slide 3D V smoothly left & reveal tight "ALOR" wordmark
            vp.Position = UDim2.new(0.5, math.floor(-118 * s3), 0.42, 0)
            vp.Size = UDim2.fromOffset(math.floor(320 - 95 * s3), math.floor(240 - 70 * s3))

            local textT = easeOutQuint(seg(p, 0.52, 0.74))
            alorLbl.TextTransparency = 1 - textT
            alorLbl.Position = UDim2.new(0.5, math.floor(-58 + (1 - textT) * -20), 0.42, 2)
        end

        if p >= 1 then
            break
        end
        RunService.RenderStepped:Wait()
    end

    -- Pure fade-out directly into UI (ZERO Replay card, 100% RAM freed!)
    Tween(overlay, { BackgroundTransparency = 1 }, 0.48, Enum.EasingStyle.Quint)
    Tween(glowImg, { ImageTransparency = 1 }, 0.4)
    Tween(heroLbl, { TextTransparency = 1 }, 0.36)
    Tween(alorLbl, { TextTransparency = 1 }, 0.36)
    Tween(statusLbl, { TextTransparency = 1 }, 0.32)
    Tween(pctLbl, { TextTransparency = 1 }, 0.32)
    Tween(track, { BackgroundTransparency = 1 }, 0.36)
    Tween(fill, { BackgroundTransparency = 1 }, 0.36)
    if vp then
        Tween(vp, { ImageTransparency = 1 }, 0.4)
    end
    if spriteImg then
        Tween(spriteImg, { ImageTransparency = 1 }, 0.4)
    end

    task.wait(0.52)
    overlay:Destroy()
end

-- ============================================================================
-- SONNER / OBSIDIAN STACKED GLASS TOAST NOTIFICATIONS (WITH SOFT SHADOW)
-- ============================================================================
function ValorLIB:Notify(params)
    params = params or {}
    self:_EnsureRoot()

    local title = params.Title or "ValorLIB"
    local desc = params.Description or ""
    local icon = params.Icon or "sparkles"
    local duration = params.Duration or 3.6
    local cardHeight = (desc ~= "" and #desc > 42) and 86 or 74

    local slot = Instance.new("Frame")
    slot.Name = "ToastSlot"
    slot.BackgroundTransparency = 1
    slot.Size = UDim2.fromOffset(336, cardHeight)
    slot.ZIndex = 91
    slot.Parent = self.NotifHolder

    local card = Instance.new("Frame")
    card.Name = "ToastCard"
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Position = UDim2.new(0.5, 90, 0.5, 0)
    card.Size = UDim2.new(1, 0, 1, 0)
    card.BackgroundTransparency = 0.05
    card.ZIndex = 92
    card.Parent = slot
    BindTheme(card, "BackgroundColor3", "Section")
    AddCorner(card, 14)
    local stroke = AddObsidianOutline(card, 1.4, 0.18, true)
    AddSoftShadow(card, 34, 0.42, false)

    local cardScale = Instance.new("UIScale")
    cardScale.Scale = 0.92
    cardScale.Parent = card

    local accentStripe = Instance.new("Frame")
    accentStripe.Position = UDim2.fromOffset(0, 10)
    accentStripe.Size = UDim2.new(0, 3, 1, -20)
    accentStripe.BorderSizePixel = 0
    accentStripe.ZIndex = 94
    accentStripe.Parent = card
    BindTheme(accentStripe, "BackgroundColor3", "Accent")
    AddCorner(accentStripe, 99)

    local iconBadge = Instance.new("Frame")
    iconBadge.Position = UDim2.new(0, 16, 0.5, -3)
    iconBadge.AnchorPoint = Vector2.new(0, 0.5)
    iconBadge.Size = UDim2.fromOffset(36, 36)
    iconBadge.BackgroundTransparency = 0.78
    iconBadge.ZIndex = 93
    iconBadge.Parent = card
    BindTheme(iconBadge, "BackgroundColor3", "Accent")
    AddCorner(iconBadge, 11)
    AddObsidianOutline(iconBadge, 1, 0.35, true)
    CreateIcon(iconBadge, icon, 18, "AccentSoft", UDim2.new(0.5, 0, 0.5, 0), Vector2.new(0.5, 0.5)).ZIndex = 94

    CreateLabel(card, {
        Text = title,
        TextSize = 14,
        Font = Font.fromEnum(Enum.Font.GothamBold),
        Pos = UDim2.fromOffset(64, 12),
        Size = UDim2.new(1, -104, 0, 18),
        Color = "Text",
        Z = 94,
    })
    CreateLabel(card, {
        Text = desc,
        TextSize = 12,
        Wrapped = true,
        VAlign = Enum.TextYAlignment.Top,
        Pos = UDim2.fromOffset(64, 32),
        Size = UDim2.new(1, -80, 0, cardHeight - 46),
        Color = "DimText",
        Z = 94,
    })

    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = ""
    closeBtn.AutoButtonColor = false
    closeBtn.BackgroundTransparency = 1
    closeBtn.AnchorPoint = Vector2.new(1, 0)
    closeBtn.Position = UDim2.new(1, -10, 0, 10)
    closeBtn.Size = UDim2.fromOffset(24, 24)
    closeBtn.ZIndex = 96
    closeBtn.Parent = card
    AddCorner(closeBtn, 7)
    local closeIcon = CreateIcon(closeBtn, "x", 13, "DimText", UDim2.new(0.5, 0, 0.5, 0), Vector2.new(0.5, 0.5))
    closeIcon.ZIndex = 97

    local barBg = Instance.new("Frame")
    barBg.AnchorPoint = Vector2.new(0.5, 1)
    barBg.Position = UDim2.new(0.5, 0, 1, -7)
    barBg.Size = UDim2.new(1, -28, 0, 3)
    barBg.BackgroundTransparency = 0.65
    barBg.BorderSizePixel = 0
    barBg.ClipsDescendants = true
    barBg.ZIndex = 94
    barBg.Parent = card
    BindTheme(barBg, "BackgroundColor3", "Input")
    AddCorner(barBg, 99)

    local barFill = Instance.new("Frame")
    barFill.Size = UDim2.new(1, 0, 1, 0)
    barFill.BorderSizePixel = 0
    barFill.BackgroundColor3 = Color3.new(1, 1, 1)
    barFill.ZIndex = 95
    barFill.Parent = barBg
    AddCorner(barFill, 99)
    AddAccentGradient(barFill)

    local dismissed = false
    local function dismiss()
        if dismissed or not slot.Parent then
            return
        end
        dismissed = true
        Tween(card, { Position = UDim2.new(0.5, 120, 0.5, 0), BackgroundTransparency = 1 }, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        Tween(cardScale, { Scale = 0.88 }, 0.22)
        Tween(stroke, { Transparency = 1 }, 0.2)
        Tween(slot, { Size = UDim2.fromOffset(336, 0) }, 0.28, Enum.EasingStyle.Quint)
        task.delay(0.3, function()
            if slot and slot.Parent then
                slot:Destroy()
            end
        end)
    end

    TrackConn(closeBtn.MouseEnter:Connect(function()
        ApplyColor(closeBtn, { BackgroundColor3 = ValorLIB.Theme.Hover, BackgroundTransparency = 0.25 }, 0.14)
        ApplyColor(closeIcon, { ImageColor3 = ValorLIB.Theme.Text }, 0.14)
    end))
    TrackConn(closeBtn.MouseLeave:Connect(function()
        ApplyColor(closeBtn, { BackgroundTransparency = 1 }, 0.14)
        ApplyColor(closeIcon, { ImageColor3 = ValorLIB.Theme.DimText }, 0.14)
    end))
    TrackConn(closeBtn.MouseButton1Click:Connect(dismiss))

    Tween(card, { Position = UDim2.new(0.5, 0, 0.5, 0) }, 0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    Tween(cardScale, { Scale = 1 }, 0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    Tween(barFill, { Size = UDim2.new(0, 0, 1, 0) }, duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)

    task.delay(duration, dismiss)
end

-- ============================================================================
-- COMPACT TOP FLOATING WATERMARK BAR (OBSIDIAN EDGE + SHADOW, ZERO STRETCH)
-- ============================================================================
function ValorLIB:Watermark(params)
    params = params or {}
    self:_EnsureRoot()

    if self.WatermarkBar and self.WatermarkBar.Parent then
        return self.WatermarkBar
    end

    local bar = Instance.new("Frame")
    bar.Name = "WatermarkBar"
    bar.AnchorPoint = Vector2.new(0.5, 0)
    bar.Position = UDim2.new(0.5, 0, 0, 12)
    bar.Size = UDim2.fromOffset(480, 36)
    bar.BackgroundTransparency = 0.05
    bar.ZIndex = 80
    bar.Parent = self.ScreenGui
    BindTheme(bar, "BackgroundColor3", "Section")
    AddCorner(bar, 12)
    AddObsidianOutline(bar, 1.4, 0.2, true)
    AddSoftShadow(bar, 32, 0.45, false)

    local innerRow = Instance.new("Frame")
    innerRow.BackgroundTransparency = 1
    innerRow.Size = UDim2.new(1, 0, 1, 0)
    innerRow.ClipsDescendants = true
    innerRow.ZIndex = 81
    innerRow.Parent = bar

    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    layout.VerticalAlignment = Enum.VerticalAlignment.Center
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 11)
    layout.Parent = innerRow

    local function syncWidth()
        if bar and bar.Parent then
            local w = math.clamp(layout.AbsoluteContentSize.X + 34, 240, 760)
            bar.Size = UDim2.fromOffset(w, 36)
        end
    end
    TrackConn(layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(syncWidth))

    local order = 0
    local function nextOrder()
        order += 1
        return order
    end

    local function addSep()
        local sep = Instance.new("Frame")
        sep.Size = UDim2.fromOffset(1, 14)
        sep.BorderSizePixel = 0
        sep.BackgroundTransparency = 0.45
        sep.LayoutOrder = nextOrder()
        sep.ZIndex = 82
        sep.Parent = innerRow
        BindTheme(sep, "BackgroundColor3", "Border")
    end

    local function addStat(text, colorKey, fontEnum)
        local l = CreateLabel(innerRow, {
            Text = text,
            TextSize = 13,
            Font = Font.fromEnum(fontEnum or Enum.Font.GothamMedium),
            Size = UDim2.fromOffset(0, 18),
            Color = colorKey or "DimText",
            Z = 82,
        })
        l.AutomaticSize = Enum.AutomaticSize.X
        l.LayoutOrder = nextOrder()
        return l
    end

    local logoIcon = CreateIcon(innerRow, params.Icon or "layers", 18, "Accent")
    logoIcon.ZIndex = 82
    logoIcon.LayoutOrder = nextOrder()
    addStat(params.Name or "ValorLIB", "Text", Enum.Font.GothamBold)
    addSep()
    addStat(self.WatermarkCredit, "AccentSoft", Enum.Font.GothamBold)
    addSep()
    local gameStat = addStat("Roblox Studio", "DimText", Enum.Font.GothamMedium)
    addSep()
    local fpsStat = addStat("60 fps", "Text", Enum.Font.RobotoMono)
    addSep()
    local pingStat = addStat("24 ms", "Text", Enum.Font.RobotoMono)
    addSep()
    local timeStat = addStat(os.date("%I:%M %p"), "DimText", Enum.Font.RobotoMono)

    task.defer(syncWidth)

    task.spawn(function()
        if game.PlaceId and game.PlaceId > 0 then
            local ok, info = pcall(function()
                return MarketplaceService:GetProductInfo(game.PlaceId)
            end)
            if ok and info and info.Name and gameStat.Parent then
                gameStat.Text = info.Name
                syncWidth()
            end
        end
    end)

    -- Lightweight FPS accumulator (updated inside shared heartbeat timer)
    self._WatermarkStats = {
        Frames = 0,
        FpsLbl = fpsStat,
        PingLbl = pingStat,
        TimeLbl = timeStat,
        SyncWidth = syncWidth,
        Bar = bar,
    }

    task.spawn(function()
        while bar and bar.Parent and not self.Unloaded do
            task.wait(0.5)
            if not bar.Parent then
                break
            end
            fpsStat.Text = tostring(self._WatermarkStats.Frames * 2) .. " fps"
            self._WatermarkStats.Frames = 0
            local ping = 0
            pcall(function()
                ping = math.floor(StatsService.Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            pingStat.Text = tostring(ping) .. " ms"
            timeStat.Text = os.date("%I:%M %p")
            syncWidth()
        end
    end)

    self.WatermarkBar = bar
    return bar
end

-- ============================================================================
-- MAIN WINDOW (OBSIDIAN EDGES + 9-SLICE SHADOW + SINGLE RENDERSTEPPED LOOP)
-- ============================================================================
function ValorLIB:Window(params)
    params = params or {}
    local gui = self:_EnsureRoot()

    if params.Theme and self.ThemePresets[params.Theme] then
        self:SetTheme(params.Theme)
    end

    local loadDuration = params.LoadDuration
    if loadDuration == nil then
        loadDuration = 6
    end
    if loadDuration > 0 then
        self:_Play3DLoadScreen(loadDuration, params.LoadSpriteAsset)
    end

    local W = params.Width or 760
    local MinH = params.MinHeight or 250
    local MaxH = params.MaxHeight or 560
    local InitialH = math.clamp(params.Height or 420, MinH, MaxH)
    local TopH = 56
    local Gap = 14
    local RailW = 64
    local SubH = 50
    local MainX = RailW + Gap
    local RootW = MainX + W

    local Window = {
        Name = params.Name or "ValorLIB",
        Icon = params.Icon or "layers",
        Tabs = {},
        CurrentTab = nil,
        IsOpen = true,
        Searchables = {},
        Width = W,
        Height = InitialH,
        MinHeight = MinH,
        MaxHeight = MaxH,
        ColW = math.floor((W - 54) / 2),
    }

    local root = Instance.new("Frame")
    root.Name = "ValorWindowRoot"
    root.BackgroundTransparency = 1
    root.AnchorPoint = Vector2.new(0.5, 0.5)
    root.Position = UDim2.new(0.5, 0, 0.5, 10)
    root.Size = UDim2.fromOffset(RootW, InitialH + math.floor(SubH / 2))
    root.ZIndex = 10
    root.Parent = gui

    local uiScale = Instance.new("UIScale")
    uiScale.Scale = 0.9
    uiScale.Parent = root
    Window.Scale = uiScale

    -- 1. DETACHED FLOATING LEFT ICON RAIL (OBSIDIAN OUTLINE + SOFT SHADOW)
    local rail = Instance.new("Frame")
    rail.Name = "LeftIconRail"
    rail.Position = UDim2.fromOffset(0, math.floor((InitialH - 280) / 2))
    rail.Size = UDim2.fromOffset(RailW, 280)
    rail.BackgroundTransparency = 0.04
    rail.ZIndex = 12
    rail.Parent = root
    BindTheme(rail, "BackgroundColor3", "Section")
    AddCorner(rail, 16)
    AddObsidianOutline(rail, 1.4, 0.22, false)
    AddSoftShadow(rail, 38, 0.36, false)

    local railIndicator = Instance.new("Frame")
    railIndicator.Name = "ActivePill"
    railIndicator.Position = UDim2.fromOffset(9, 9)
    railIndicator.Size = UDim2.fromOffset(46, 46)
    railIndicator.BackgroundColor3 = Color3.new(1, 1, 1)
    railIndicator.ZIndex = 13
    railIndicator.Visible = false
    railIndicator.Parent = rail
    AddCorner(railIndicator, 12)
    AddAccentGradient(railIndicator)
    AddObsidianOutline(railIndicator, 1.2, 0.15, true)

    -- 2. MAIN WINDOW (OBSIDIAN DOUBLE-OUTLINE + SOFT DROP SHADOW + TINTED GLOW)
    local main = Instance.new("Frame")
    main.Name = "MainFrame"
    main.Position = UDim2.fromOffset(MainX, 0)
    main.Size = UDim2.fromOffset(W, InitialH)
    main.BackgroundTransparency = 0.03
    main.ZIndex = 12
    main.Parent = root
    BindTheme(main, "BackgroundColor3", "Background")
    AddCorner(main, 18)
    local mainStroke = AddObsidianOutline(main, 1.6, 0.16, false)
    AddSoftShadow(main, 56, 0.28, false)
    AddSoftShadow(main, 38, 0.78, true)

    -- Seamless Inner Clipping Container (so shadows never clip at corners!)
    local mainInner = Instance.new("Frame")
    mainInner.Name = "MainInner"
    mainInner.BackgroundTransparency = 1
    mainInner.Size = UDim2.new(1, 0, 1, 0)
    mainInner.ClipsDescendants = true
    mainInner.ZIndex = 13
    mainInner.Parent = main
    AddCorner(mainInner, 18)

    -- TOP BAR (seamless blend with rounded MainFrame corners)
    local topBar = Instance.new("Frame")
    topBar.Name = "TopBar"
    topBar.Size = UDim2.new(1, 0, 0, TopH)
    topBar.BackgroundTransparency = 1
    topBar.ZIndex = 15
    topBar.Parent = mainInner

    local topLine = Instance.new("Frame")
    topLine.Position = UDim2.fromOffset(16, TopH)
    topLine.Size = UDim2.new(1, -32, 0, 1)
    topLine.BorderSizePixel = 0
    topLine.BackgroundTransparency = 0.45
    topLine.ZIndex = 16
    topLine.Parent = mainInner
    BindTheme(topLine, "BackgroundColor3", "Border")

    CreateIcon(topBar, Window.Icon, 22, "Accent", UDim2.new(0, 18, 0.5, 0), Vector2.new(0, 0.5))
    CreateLabel(topBar, {
        Text = Window.Name,
        TextSize = 18,
        Font = Font.fromEnum(Enum.Font.GothamBold),
        Pos = UDim2.new(0, 48, 0, 0),
        Size = UDim2.fromOffset(118, TopH),
        Color = "Text",
        Z = 16,
    })

    -- Global Search Box
    local searchFrame = Instance.new("Frame")
    searchFrame.Position = UDim2.new(0, 170, 0.5, 0)
    searchFrame.AnchorPoint = Vector2.new(0, 0.5)
    searchFrame.Size = UDim2.fromOffset(264, 34)
    searchFrame.BackgroundTransparency = 0.08
    searchFrame.ZIndex = 16
    searchFrame.Parent = topBar
    BindTheme(searchFrame, "BackgroundColor3", "Input")
    AddCorner(searchFrame, 9)
    local searchStroke = AddObsidianOutline(searchFrame, 1.2, 0.38, false)

    CreateIcon(searchFrame, "search", 15, "DimText", UDim2.new(0, 11, 0.5, 0), Vector2.new(0, 0.5))

    local searchBox = Instance.new("TextBox")
    searchBox.BackgroundTransparency = 1
    searchBox.Position = UDim2.fromOffset(34, 0)
    searchBox.Size = UDim2.new(1, -42, 1, 0)
    searchBox.FontFace = Font.fromEnum(Enum.Font.GothamMedium)
    searchBox.TextSize = 13
    searchBox.Text = ""
    searchBox.PlaceholderText = "search modules..."
    searchBox.TextXAlignment = Enum.TextXAlignment.Left
    searchBox.ClearTextOnFocus = false
    searchBox.ZIndex = 17
    searchBox.Parent = searchFrame
    BindTheme(searchBox, "TextColor3", "Text")
    BindTheme(searchBox, "PlaceholderColor3", "DimText")

    TrackConn(searchBox.Focused:Connect(function()
        ApplyColor(searchStroke, { Color = ValorLIB.Theme.Accent, Transparency = 0.08 }, 0.14)
    end))
    TrackConn(searchBox.FocusLost:Connect(function()
        ApplyColor(searchStroke, { Color = ValorLIB.Theme.Border, Transparency = 0.38 }, 0.16)
    end))

    local displayName = (LocalPlayer and LocalPlayer.DisplayName) or "Developer"
    local userName = (LocalPlayer and LocalPlayer.Name) or "Valor"
    local userId = (LocalPlayer and LocalPlayer.UserId) or 0
    local accountAge = (LocalPlayer and LocalPlayer.AccountAge) or 0
    local joinedDateStr = FormatJoinedDate(accountAge)

    CreateLabel(topBar, {
        Text = displayName,
        TextSize = 13,
        Font = Font.fromEnum(Enum.Font.GothamBold),
        Anchor = Vector2.new(1, 0.5),
        Pos = UDim2.new(1, -110, 0.5, 0),
        Size = UDim2.fromOffset(145, 20),
        Align = Enum.TextXAlignment.Right,
        Color = "Text",
        Z = 16,
    })

    local vipBadge = Instance.new("Frame")
    vipBadge.AnchorPoint = Vector2.new(1, 0.5)
    vipBadge.Position = UDim2.new(1, -56, 0.5, 0)
    vipBadge.Size = UDim2.fromOffset(46, 22)
    vipBadge.BackgroundTransparency = 0.72
    vipBadge.ZIndex = 16
    vipBadge.Parent = topBar
    BindTheme(vipBadge, "BackgroundColor3", "Accent")
    AddCorner(vipBadge, 6)
    AddObsidianOutline(vipBadge, 1.1, 0.25, true)
    CreateLabel(vipBadge, {
        Text = "VIP",
        TextSize = 11,
        Font = Font.fromEnum(Enum.Font.GothamBold),
        Align = Enum.TextXAlignment.Center,
        Color = "AccentSoft",
        Z = 17,
    })

    local avatarBtn = Instance.new("ImageButton")
    avatarBtn.AnchorPoint = Vector2.new(1, 0.5)
    avatarBtn.Position = UDim2.new(1, -14, 0.5, 0)
    avatarBtn.Size = UDim2.fromOffset(34, 34)
    avatarBtn.AutoButtonColor = false
    avatarBtn.ZIndex = 17
    avatarBtn.Parent = topBar
    BindTheme(avatarBtn, "BackgroundColor3", "Element")
    AddCorner(avatarBtn, 99)
    AddObsidianOutline(avatarBtn, 1.5, 0.15, true)
    if userId > 0 then
        avatarBtn.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(userId) .. "&w=100&h=100"
    end

    -- Profile Popover Card
    local profileOpen = false
    local profileCard = Instance.new("Frame")
    profileCard.Name = "ProfilePopover"
    profileCard.AnchorPoint = Vector2.new(1, 0)
    profileCard.Position = UDim2.new(1, -14, 0, TopH + 8)
    profileCard.Size = UDim2.fromOffset(244, 232)
    profileCard.BackgroundTransparency = 0.04
    profileCard.Visible = false
    profileCard.ZIndex = 65
    profileCard.Parent = main
    BindTheme(profileCard, "BackgroundColor3", "Section")
    AddCorner(profileCard, 14)
    AddObsidianOutline(profileCard, 1.4, 0.18, true)
    AddSoftShadow(profileCard, 34, 0.35, false)

    CreateLabel(profileCard, {
        Text = displayName,
        TextSize = 15,
        Font = Font.fromEnum(Enum.Font.GothamBold),
        Pos = UDim2.fromOffset(16, 12),
        Size = UDim2.fromOffset(212, 18),
        Z = 66,
    })
    CreateLabel(profileCard, {
        Text = "@" .. userName .. "  |  Joined " .. joinedDateStr,
        TextSize = 11,
        Pos = UDim2.fromOffset(16, 32),
        Size = UDim2.fromOffset(212, 16),
        Color = "DimText",
        Z = 66,
    })
    CreateLabel(profileCard, {
        Text = "User ID: " .. tostring(userId),
        TextSize = 11,
        Font = Font.fromEnum(Enum.Font.RobotoMono),
        Pos = UDim2.fromOffset(16, 54),
        Size = UDim2.fromOffset(212, 16),
        Color = "AccentSoft",
        Z = 66,
    })

    local scaleLbl = CreateLabel(profileCard, {
        Text = "Interface Scale: 100%",
        TextSize = 12,
        Pos = UDim2.fromOffset(16, 84),
        Size = UDim2.fromOffset(212, 18),
        Color = "Text",
        Z = 66,
    })
    local scaleTrack = Instance.new("TextButton")
    scaleTrack.Text = ""
    scaleTrack.AutoButtonColor = false
    scaleTrack.Position = UDim2.fromOffset(16, 108)
    scaleTrack.Size = UDim2.fromOffset(212, 8)
    scaleTrack.ZIndex = 66
    scaleTrack.Parent = profileCard
    BindTheme(scaleTrack, "BackgroundColor3", "Input")
    AddCorner(scaleTrack, 99)

    local scaleFill = Instance.new("Frame")
    scaleFill.Size = UDim2.new(0.5, 0, 1, 0)
    scaleFill.BorderSizePixel = 0
    scaleFill.BackgroundColor3 = Color3.new(1, 1, 1)
    scaleFill.ZIndex = 67
    scaleFill.Parent = scaleTrack
    AddCorner(scaleFill, 99)
    AddAccentGradient(scaleFill)

    local scaleDragging = false
    local function updateScaleFromX(xPos)
        local frac = math.clamp((xPos - scaleTrack.AbsolutePosition.X) / math.max(1, scaleTrack.AbsoluteSize.X), 0, 1)
        local pct = math.floor(50 + frac * 100 + 0.5)
        scaleFill.Size = UDim2.new(frac, 0, 1, 0)
        scaleLbl.Text = "Interface Scale: " .. tostring(pct) .. "%"
        ValorLIB.UserScale = pct / 100
        Tween(uiScale, { Scale = ValorLIB.UserScale }, 0.12)
    end
    TrackConn(scaleTrack.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            scaleDragging = true
            updateScaleFromX(inp.Position.X)
        end
    end))
    TrackConn(UserInputService.InputChanged:Connect(function(inp)
        if scaleDragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            updateScaleFromX(inp.Position.X)
        end
    end))
    TrackConn(UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            scaleDragging = false
        end
    end))

    CreateLabel(profileCard, {
        Text = "Toggle Key: RightShift",
        TextSize = 12,
        Font = Font.fromEnum(Enum.Font.RobotoMono),
        Pos = UDim2.fromOffset(16, 136),
        Size = UDim2.fromOffset(212, 18),
        Color = "DimText",
        Z = 66,
    })

    local unloadBtn = Instance.new("TextButton")
    unloadBtn.Text = "Unload ValorLIB"
    unloadBtn.FontFace = Font.fromEnum(Enum.Font.GothamBold)
    unloadBtn.TextSize = 13
    unloadBtn.AutoButtonColor = false
    unloadBtn.Position = UDim2.fromOffset(16, 178)
    unloadBtn.Size = UDim2.fromOffset(212, 36)
    unloadBtn.ZIndex = 67
    unloadBtn.Parent = profileCard
    BindTheme(unloadBtn, "BackgroundColor3", "Element")
    BindTheme(unloadBtn, "TextColor3", "AccentSoft")
    AddCorner(unloadBtn, 9)
    AddObsidianOutline(unloadBtn, 1.2, 0.28, true)

    TrackConn(unloadBtn.MouseEnter:Connect(function()
        ApplyColor(unloadBtn, { BackgroundColor3 = ValorLIB.Theme.Accent, TextColor3 = Color3.new(1, 1, 1) }, 0.14)
    end))
    TrackConn(unloadBtn.MouseLeave:Connect(function()
        ApplyColor(unloadBtn, { BackgroundColor3 = ValorLIB.Theme.Element, TextColor3 = ValorLIB.Theme.AccentSoft }, 0.14)
    end))
    TrackConn(unloadBtn.MouseButton1Click:Connect(function()
        ValorLIB:Unload()
    end))

    TrackConn(avatarBtn.MouseButton1Click:Connect(function()
        profileOpen = not profileOpen
        profileCard.Visible = profileOpen
    end))

    -- CONTENT AREA
    local content = Instance.new("Frame")
    content.Name = "ContentArea"
    content.BackgroundTransparency = 1
    content.Position = UDim2.fromOffset(20, TopH + 14)
    content.Size = UDim2.fromOffset(W - 40, InitialH - TopH - 46)
    content.ClipsDescendants = true
    content.ZIndex = 14
    content.Parent = mainInner

    -- 3. DETACHED FLOATING BOTTOM SUBTAB BAR (OBSIDIAN OUTLINE + SOFT SHADOW)
    local subBar = Instance.new("Frame")
    subBar.Name = "FloatingSubBar"
    subBar.AnchorPoint = Vector2.new(0.5, 0.5)
    subBar.Position = UDim2.fromOffset(MainX + math.floor(W / 2), InitialH)
    subBar.Size = UDim2.fromOffset(220, SubH)
    subBar.BackgroundTransparency = 0.04
    subBar.ZIndex = 30
    subBar.Parent = root
    BindTheme(subBar, "BackgroundColor3", "Section")
    AddCorner(subBar, 14)
    AddObsidianOutline(subBar, 1.4, 0.2, false)
    AddSoftShadow(subBar, 34, 0.38, false)

    -- DYNAMIC AUTO-RESIZING HEIGHT ENGINE
    local baseRailY = math.floor((InitialH - 280) / 2)
    local baseSubY = InitialH
    local railHeightCurrent = 280

    function Window:RecalculateHeight(instant)
        local tab = self.CurrentTab
        if not tab or not tab.CurrentSub then
            return
        end
        local sub = tab.CurrentSub
        local measuredH = 180
        if sub.MeasureHeight then
            measuredH = sub.MeasureHeight()
        else
            measuredH = math.max(sub.ColLayouts[1].AbsoluteContentSize.Y, sub.ColLayouts[2].AbsoluteContentSize.Y)
        end

        local desiredH = math.clamp(TopH + 54 + measuredH, self.MinHeight, self.MaxHeight)
        self.Height = desiredH
        baseRailY = math.floor((desiredH - railHeightCurrent) / 2)
        baseSubY = desiredH

        local dur = instant and 0 or 0.32
        Tween(root, { Size = UDim2.fromOffset(RootW, desiredH + math.floor(SubH / 2)) }, dur, Enum.EasingStyle.Quart)
        Tween(main, { Size = UDim2.fromOffset(W, desiredH) }, dur, Enum.EasingStyle.Quart)
        Tween(content, { Size = UDim2.fromOffset(W - 40, desiredH - TopH - 46) }, dur, Enum.EasingStyle.Quart)
        Tween(subBar, { Position = UDim2.fromOffset(MainX + math.floor(W / 2), baseSubY) }, dur, Enum.EasingStyle.Quart)
        Tween(rail, { Position = UDim2.fromOffset(0, baseRailY) }, dur, Enum.EasingStyle.Quart)
    end

    TrackConn(searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        local q = string.lower(searchBox.Text)
        for _, item in ipairs(Window.Searchables) do
            if item.Row and item.Row.Parent then
                item.Row.Visible = (q == "" or string.find(string.lower(item.Name), q, 1, true) ~= nil)
            end
        end
        task.defer(function()
            Window:RecalculateHeight(false)
        end)
    end))

    -- SINGLE UNIFIED RENDERSTEPPED LOOP (DRAG PHYSICS + WATERMARK FPS COUNTER)
    local dragging = false
    local dragStartMouse = Vector2.zero
    local dragStartPos = Vector2.zero
    local targetX, targetY = 0, 0
    local curX, curY = 0, 0
    local initializedDrag = false

    local function syncBasePos()
        if not initializedDrag then
            local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
            curX, curY = vp.X * 0.5, vp.Y * 0.5 + 10
            targetX, targetY = curX, curY
            root.AnchorPoint = Vector2.new(0.5, 0.5)
            root.Position = UDim2.fromOffset(curX, curY)
            initializedDrag = true
        end
    end

    local function beginDrag(inp)
        if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        syncBasePos()
        dragging = true
        dragStartMouse = Vector2.new(inp.Position.X, inp.Position.Y)
        dragStartPos = Vector2.new(targetX, targetY)
        ApplyColor(mainStroke, { Color = ValorLIB.Theme.Accent, Transparency = 0.02 }, 0.14)
    end

    TrackConn(topBar.InputBegan:Connect(beginDrag))
    TrackConn(rail.InputBegan:Connect(beginDrag))

    TrackConn(UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            local delta = Vector2.new(inp.Position.X, inp.Position.Y) - dragStartMouse
            targetX = dragStartPos.X + delta.X
            targetY = dragStartPos.Y + delta.Y
        end
    end))

    TrackConn(UserInputService.InputEnded:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            ApplyColor(mainStroke, { Color = ValorLIB.Theme.Border, Transparency = 0.16 }, 0.2)
        end
    end))

    TrackConn(RunService.RenderStepped:Connect(function(dt)
        if ValorLIB._WatermarkStats then
            ValorLIB._WatermarkStats.Frames += 1
        end
        if not initializedDrag or not root.Parent then
            return
        end
        local dx, dy = targetX - curX, targetY - curY
        if math.abs(dx) < 0.05 and math.abs(dy) < 0.05 then
            return
        end
        local alpha = 1 - math.exp(-16 * math.min(dt, 0.05))
        local vx, vy = dx * alpha, dy * alpha
        curX += vx
        curY += vy
        root.Position = UDim2.fromOffset(curX, curY)

        local lagX = math.clamp(-vx * 0.42, -10, 10)
        local lagY = math.clamp(-vy * 0.42, -10, 10)
        rail.Position = UDim2.fromOffset(lagX, baseRailY + lagY)
        subBar.Position = UDim2.fromOffset(MainX + math.floor(W / 2) + lagX * 1.15, baseSubY + lagY * 0.85)
    end))

    Tween(uiScale, { Scale = ValorLIB.UserScale }, 0.38, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    function Window:SetOpen(state)
        self.IsOpen = state
        if state then
            root.Visible = true
            Tween(uiScale, { Scale = ValorLIB.UserScale }, 0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        else
            Tween(uiScale, { Scale = 0.86 }, 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            task.delay(0.2, function()
                if not self.IsOpen and root.Parent then
                    root.Visible = false
                end
            end)
        end
    end

    TrackConn(UserInputService.InputBegan:Connect(function(inp, gpe)
        if not gpe and inp.KeyCode == ValorLIB.MenuKeybind then
            Window:SetOpen(not Window.IsOpen)
        end
    end))

    local function updateRailLayout()
        local count = #Window.Tabs
        railHeightCurrent = math.max(64, count * 54 + 14)
        baseRailY = math.floor((Window.Height - railHeightCurrent) / 2)
        Tween(rail, { Size = UDim2.fromOffset(RailW, railHeightCurrent), Position = UDim2.fromOffset(0, baseRailY) }, 0.24)
    end

    local function fitSubBar(tab)
        if not tab or not tab.SubRow then
            return
        end
        local targetW = math.clamp(tab.SubLayout.AbsoluteContentSize.X + 24, 150, W - 80)
        Tween(subBar, { Size = UDim2.fromOffset(targetW, SubH) }, 0.26, Enum.EasingStyle.Quart)
    end

    -- ========================================================================
    -- TAB API
    -- ========================================================================
    function Window:Tab(tParams)
        tParams = tParams or {}
        local idx = #Window.Tabs + 1
        local Tab = {
            Name = tParams.Name or ("Tab " .. tostring(idx)),
            Icon = tParams.Icon or "home",
            Index = idx,
            SubTabs = {},
            CurrentSub = nil,
            Window = Window,
        }

        local btn = Instance.new("TextButton")
        btn.Name = "RailTab_" .. Tab.Name
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.BackgroundTransparency = 1
        btn.Position = UDim2.fromOffset(9, 9 + (idx - 1) * 54)
        btn.Size = UDim2.fromOffset(46, 46)
        btn.ZIndex = 15
        btn.Parent = rail
        AddCorner(btn, 12)

        local iconImg = CreateIcon(btn, Tab.Icon, 22, "DimText", UDim2.new(0.5, 0, 0.5, 0), Vector2.new(0.5, 0.5))
        iconImg.ZIndex = 16
        Tab.Button = btn
        Tab.IconImg = iconImg

        local subRow = Instance.new("Frame")
        subRow.BackgroundTransparency = 1
        subRow.Size = UDim2.new(1, 0, 1, 0)
        subRow.Visible = false
        subRow.ZIndex = 31
        subRow.Parent = subBar

        local subLayout = Instance.new("UIListLayout")
        subLayout.FillDirection = Enum.FillDirection.Horizontal
        subLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        subLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        subLayout.Padding = UDim.new(0, 6)
        subLayout.Parent = subRow

        Tab.SubRow = subRow
        Tab.SubLayout = subLayout

        TrackConn(btn.MouseEnter:Connect(function()
            if Window.CurrentTab ~= Tab then
                ApplyColor(btn, { BackgroundColor3 = ValorLIB.Theme.Hover, BackgroundTransparency = 0.28 }, 0.14)
                Tween(iconImg, { Size = UDim2.fromOffset(24, 24) }, 0.14)
                ApplyColor(iconImg, { ImageColor3 = ValorLIB.Theme.Text }, 0.14)
            end
        end))
        TrackConn(btn.MouseLeave:Connect(function()
            if Window.CurrentTab ~= Tab then
                ApplyColor(btn, { BackgroundTransparency = 1 }, 0.15)
                Tween(iconImg, { Size = UDim2.fromOffset(22, 22) }, 0.15)
                ApplyColor(iconImg, { ImageColor3 = ValorLIB.Theme.DimText }, 0.15)
            end
        end))

        function Tab:Select()
            if Window.CurrentTab == Tab then
                return
            end
            local prev = Window.CurrentTab
            if prev then
                ApplyColor(prev.IconImg, { ImageColor3 = ValorLIB.Theme.DimText }, 0.16)
                prev.SubRow.Visible = false
                if prev.CurrentSub then
                    prev.CurrentSub:Hide()
                end
            end

            Window.CurrentTab = Tab
            railIndicator.Visible = true
            Tween(railIndicator, { Position = UDim2.fromOffset(9, 9 + (Tab.Index - 1) * 54) }, 0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            ApplyColor(btn, { BackgroundTransparency = 1 }, 0.14)
            ApplyColor(iconImg, { ImageColor3 = Color3.new(1, 1, 1) }, 0.16)

            subRow.Visible = true
            task.defer(function()
                fitSubBar(Tab)
            end)

            if Tab.CurrentSub then
                Tab.CurrentSub:Show()
            elseif Tab.SubTabs[1] then
                Tab.SubTabs[1]:Select()
            end

            task.defer(function()
                Window:RecalculateHeight(false)
            end)
        end

        TrackConn(btn.MouseButton1Click:Connect(function()
            Tab:Select()
        end))

        -- ====================================================================
        -- SUBTAB API
        -- ====================================================================
        function Tab:SubTab(sParams)
            sParams = sParams or {}
            local SubTab = {
                Name = sParams.Name or "General",
                Icon = sParams.Icon,
                Tab = Tab,
                Window = Window,
            }

            local sBtn = Instance.new("TextButton")
            sBtn.Text = ""
            sBtn.AutoButtonColor = false
            sBtn.BackgroundTransparency = 1
            sBtn.Size = UDim2.fromOffset(0, 36)
            sBtn.AutomaticSize = Enum.AutomaticSize.X
            sBtn.ZIndex = 32
            sBtn.Parent = subRow
            AddCorner(sBtn, 10)

            local sPad = Instance.new("UIPadding")
            sPad.PaddingLeft = UDim.new(0, 15)
            sPad.PaddingRight = UDim.new(0, 15)
            sPad.Parent = sBtn

            local sInnerLayout = Instance.new("UIListLayout")
            sInnerLayout.FillDirection = Enum.FillDirection.Horizontal
            sInnerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
            sInnerLayout.Padding = UDim.new(0, 7)
            sInnerLayout.Parent = sBtn

            local sIcon
            if SubTab.Icon then
                sIcon = CreateIcon(sBtn, SubTab.Icon, 15, "DimText")
                sIcon.ZIndex = 33
            end

            local sLbl = CreateLabel(sBtn, {
                Text = SubTab.Name,
                TextSize = 13,
                Font = Font.fromEnum(Enum.Font.GothamBold),
                Size = UDim2.fromOffset(0, 18),
                Color = "DimText",
                Z = 33,
            })
            sLbl.AutomaticSize = Enum.AutomaticSize.X

            local page = Instance.new("Frame")
            page.BackgroundTransparency = 1
            page.Size = UDim2.new(1, 0, 1, 0)
            page.Position = UDim2.fromOffset(0, 16)
            page.Visible = false
            page.ZIndex = 15
            page.Parent = content

            local colLayouts = {}
            local function makeCol(xPos)
                local sc = Instance.new("ScrollingFrame")
                sc.BackgroundTransparency = 1
                sc.BorderSizePixel = 0
                sc.Position = UDim2.fromOffset(xPos, 0)
                sc.Size = UDim2.new(0, Window.ColW, 1, 0)
                sc.CanvasSize = UDim2.new(0, 0, 0, 0)
                sc.AutomaticCanvasSize = Enum.AutomaticSize.Y
                sc.ScrollBarThickness = 3
                sc.ScrollBarImageTransparency = 0.35
                sc.ZIndex = 16
                sc.Parent = page
                BindTheme(sc, "ScrollBarImageColor3", "Accent")

                local cl = Instance.new("UIListLayout")
                cl.Padding = UDim.new(0, 14)
                cl.SortOrder = Enum.SortOrder.LayoutOrder
                cl.Parent = sc

                local cp = Instance.new("UIPadding")
                cp.PaddingTop = UDim.new(0, 2)
                cp.PaddingBottom = UDim.new(0, 18)
                cp.Parent = sc

                TrackConn(cl:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                    if Window.CurrentTab == Tab and Tab.CurrentSub == SubTab then
                        Window:RecalculateHeight(false)
                    end
                end))

                table.insert(colLayouts, cl)
                return sc
            end

            SubTab.Page = page
            SubTab.Columns = { makeCol(0), makeCol(Window.ColW + 14) }
            SubTab.ColLayouts = colLayouts

            local function refreshSubVisual()
                if not sBtn or not sBtn.Parent then
                    return
                end
                if Tab.CurrentSub == SubTab then
                    ApplyColor(sBtn, { BackgroundColor3 = ValorLIB.Theme.Accent, BackgroundTransparency = 0 }, 0.18)
                    ApplyColor(sLbl, { TextColor3 = Color3.new(1, 1, 1) }, 0.16)
                    if sIcon then
                        ApplyColor(sIcon, { ImageColor3 = Color3.new(1, 1, 1) }, 0.16)
                    end
                else
                    ApplyColor(sBtn, { BackgroundTransparency = 1 }, 0.15)
                    ApplyColor(sLbl, { TextColor3 = ValorLIB.Theme.DimText }, 0.15)
                    if sIcon then
                        ApplyColor(sIcon, { ImageColor3 = ValorLIB.Theme.DimText }, 0.15)
                    end
                end
            end
            table.insert(ValorLIB.ThemeRefreshCallbacks, refreshSubVisual)
            SubTab.RefreshVisual = refreshSubVisual

            TrackConn(sBtn.MouseEnter:Connect(function()
                if Tab.CurrentSub ~= SubTab then
                    ApplyColor(sBtn, { BackgroundColor3 = ValorLIB.Theme.Hover, BackgroundTransparency = 0.35 }, 0.14)
                    ApplyColor(sLbl, { TextColor3 = ValorLIB.Theme.Text }, 0.14)
                end
            end))
            TrackConn(sBtn.MouseLeave:Connect(function()
                if Tab.CurrentSub ~= SubTab then
                    ApplyColor(sBtn, { BackgroundTransparency = 1 }, 0.15)
                    ApplyColor(sLbl, { TextColor3 = ValorLIB.Theme.DimText }, 0.15)
                end
            end))

            function SubTab:Show()
                page.Visible = true
                page.Position = UDim2.fromOffset(0, 16)
                Tween(page, { Position = UDim2.fromOffset(0, 0) }, 0.26, Enum.EasingStyle.Quint)
                task.defer(function()
                    Window:RecalculateHeight(false)
                end)
            end

            function SubTab:Hide()
                page.Visible = false
            end

            function SubTab:Select()
                local prev = Tab.CurrentSub
                Tab.CurrentSub = SubTab
                if prev and prev ~= SubTab then
                    prev:Hide()
                    if prev.RefreshVisual then
                        prev.RefreshVisual()
                    end
                end
                refreshSubVisual()
                if Window.CurrentTab == Tab then
                    SubTab:Show()
                end
            end

            TrackConn(sBtn.MouseButton1Click:Connect(function()
                SubTab:Select()
            end))

            -- ================================================================
            -- BUILT-IN ACCOUNT / PROFILE OVERVIEW PAGE (DEFAULT MENU)
            -- ================================================================
            function SubTab:AccountOverviewPage()
                SubTab.Columns[1].Visible = false
                SubTab.Columns[2].Visible = false

                local wrap = Instance.new("Frame")
                wrap.BackgroundTransparency = 1
                wrap.Size = UDim2.new(1, 0, 0, 0)
                wrap.AutomaticSize = Enum.AutomaticSize.Y
                wrap.ZIndex = 16
                wrap.Parent = page

                local wl = Instance.new("UIListLayout")
                wl.Padding = UDim.new(0, 14)
                wl.SortOrder = Enum.SortOrder.LayoutOrder
                wl.Parent = wrap

                local hero = Instance.new("Frame")
                hero.Size = UDim2.new(1, 0, 0, 114)
                hero.BackgroundTransparency = 0.05
                hero.ZIndex = 17
                hero.Parent = wrap
                BindTheme(hero, "BackgroundColor3", "Section")
                AddCorner(hero, 14)
                AddObsidianOutline(hero, 1.4, 0.22, true)

                local av = Instance.new("ImageLabel")
                av.Position = UDim2.new(0, 20, 0.5, 0)
                av.AnchorPoint = Vector2.new(0, 0.5)
                av.Size = UDim2.fromOffset(72, 72)
                av.ZIndex = 18
                av.Parent = hero
                BindTheme(av, "BackgroundColor3", "Element")
                AddCorner(av, 99)
                AddObsidianOutline(av, 2, 0.12, true)
                if userId > 0 then
                    av.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(userId) .. "&w=150&h=150"
                end

                CreateLabel(hero, {
                    Text = displayName,
                    TextSize = 22,
                    Font = Font.fromEnum(Enum.Font.GothamBold),
                    Pos = UDim2.fromOffset(110, 22),
                    Size = UDim2.new(1, -240, 0, 28),
                    Color = "Text",
                    Z = 18,
                })
                CreateLabel(hero, {
                    Text = "@" .. userName .. "  •  Valor VIP Access",
                    TextSize = 13,
                    Pos = UDim2.fromOffset(110, 52),
                    Size = UDim2.new(1, -240, 0, 18),
                    Color = "AccentSoft",
                    Z = 18,
                })
                CreateLabel(hero, {
                    Text = "Joined " .. joinedDateStr .. "  (" .. tostring(accountAge) .. " days ago)",
                    TextSize = 12,
                    Font = Font.fromEnum(Enum.Font.RobotoMono),
                    Pos = UDim2.fromOffset(110, 74),
                    Size = UDim2.new(1, -240, 0, 18),
                    Color = "DimText",
                    Z = 18,
                })

                local statusPill = Instance.new("Frame")
                statusPill.AnchorPoint = Vector2.new(1, 0.5)
                statusPill.Position = UDim2.new(1, -20, 0.5, 0)
                statusPill.Size = UDim2.fromOffset(114, 34)
                statusPill.BackgroundTransparency = 0.72
                statusPill.ZIndex = 18
                statusPill.Parent = hero
                BindTheme(statusPill, "BackgroundColor3", "Accent")
                AddCorner(statusPill, 10)
                AddObsidianOutline(statusPill, 1.2, 0.25, true)
                CreateIcon(statusPill, "crown", 16, "AccentSoft", UDim2.new(0, 12, 0.5, 0), Vector2.new(0, 0.5)).ZIndex = 19
                CreateLabel(statusPill, {
                    Text = "VALOR VIP",
                    TextSize = 12,
                    Font = Font.fromEnum(Enum.Font.GothamBold),
                    Pos = UDim2.fromOffset(34, 0),
                    Size = UDim2.new(1, -40, 1, 0),
                    Color = "Text",
                    Z = 19,
                })

                local statsRow = Instance.new("Frame")
                statsRow.BackgroundTransparency = 1
                statsRow.Size = UDim2.new(1, 0, 0, 82)
                statsRow.ZIndex = 17
                statsRow.Parent = wrap

                local sl = Instance.new("UIListLayout")
                sl.FillDirection = Enum.FillDirection.Horizontal
                sl.Padding = UDim.new(0, 12)
                sl.Parent = statsRow

                local function makeStatCard(iconName, titleTxt, valueTxt)
                    local sc = Instance.new("Frame")
                    sc.Size = UDim2.new(1 / 3, -8, 1, 0)
                    sc.BackgroundTransparency = 0.06
                    sc.ZIndex = 18
                    sc.Parent = statsRow
                    BindTheme(sc, "BackgroundColor3", "Section")
                    AddCorner(sc, 12)
                    AddObsidianOutline(sc, 1.3, 0.26, false)

                    CreateIcon(sc, iconName, 17, "AccentSoft", UDim2.fromOffset(14, 14)).ZIndex = 19
                    CreateLabel(sc, {
                        Text = titleTxt,
                        TextSize = 12,
                        Pos = UDim2.fromOffset(38, 13),
                        Size = UDim2.new(1, -48, 0, 18),
                        Color = "DimText",
                        Z = 19,
                    })
                    return CreateLabel(sc, {
                        Text = valueTxt,
                        TextSize = 16,
                        Font = Font.fromEnum(Enum.Font.GothamBold),
                        Pos = UDim2.fromOffset(14, 42),
                        Size = UDim2.new(1, -28, 0, 24),
                        Color = "Text",
                        Z = 19,
                    })
                end

                makeStatCard("fingerprint", "User ID", tostring(userId))
                makeStatCard("calendar", "Joined Date", joinedDateStr)
                local sessionLbl = makeStatCard("clock", "Session Uptime", "00:00:00")

                local sessionStart = os.clock()
                task.spawn(function()
                    while sessionLbl and sessionLbl.Parent and not ValorLIB.Unloaded do
                        local sec = math.floor(os.clock() - sessionStart)
                        sessionLbl.Text = string.format("%02d:%02d:%02d", math.floor(sec / 3600), math.floor((sec % 3600) / 60), sec % 60)
                        task.wait(1)
                    end
                end)

                local actionRow = Instance.new("Frame")
                actionRow.BackgroundTransparency = 1
                actionRow.Size = UDim2.new(1, 0, 0, 40)
                actionRow.ZIndex = 17
                actionRow.Parent = wrap

                local al = Instance.new("UIListLayout")
                al.FillDirection = Enum.FillDirection.Horizontal
                al.Padding = UDim.new(0, 12)
                al.Parent = actionRow

                local function quickBtn(text, iconName, cb)
                    local qb = Instance.new("TextButton")
                    qb.Text = ""
                    qb.AutoButtonColor = false
                    qb.Size = UDim2.new(0.5, -6, 1, 0)
                    qb.ZIndex = 18
                    qb.Parent = actionRow
                    BindTheme(qb, "BackgroundColor3", "Element")
                    AddCorner(qb, 10)
                    local qs = AddObsidianOutline(qb, 1.3, 0.28, false)

                    local inner = Instance.new("Frame")
                    inner.BackgroundTransparency = 1
                    inner.Size = UDim2.new(1, 0, 1, 0)
                    inner.ZIndex = 19
                    inner.Parent = qb
                    local il = Instance.new("UIListLayout")
                    il.FillDirection = Enum.FillDirection.Horizontal
                    il.HorizontalAlignment = Enum.HorizontalAlignment.Center
                    il.VerticalAlignment = Enum.VerticalAlignment.Center
                    il.Padding = UDim.new(0, 8)
                    il.Parent = inner

                    CreateIcon(inner, iconName, 16, "AccentSoft").ZIndex = 20
                    local ql = CreateLabel(inner, {
                        Text = text,
                        TextSize = 13,
                        Font = Font.fromEnum(Enum.Font.GothamBold),
                        Size = UDim2.fromOffset(0, 18),
                        Color = "Text",
                        Z = 20,
                    })
                    ql.AutomaticSize = Enum.AutomaticSize.X

                    TrackConn(qb.MouseEnter:Connect(function()
                        ApplyColor(qb, { BackgroundColor3 = ValorLIB.Theme.Hover }, 0.14)
                        ApplyColor(qs, { Color = ValorLIB.Theme.Accent, Transparency = 0.08 }, 0.14)
                    end))
                    TrackConn(qb.MouseLeave:Connect(function()
                        ApplyColor(qb, { BackgroundColor3 = ValorLIB.Theme.Element }, 0.15)
                        ApplyColor(qs, { Color = ValorLIB.Theme.Border, Transparency = 0.28 }, 0.15)
                    end))
                    TrackConn(qb.MouseButton1Click:Connect(cb))
                end

                quickBtn("Test Notification", "bell", function()
                    ValorLIB:Notify({
                        Title = "Valor VIP Active",
                        Description = "Welcome back, " .. displayName .. "! Obsidian edges & shadows live.",
                        Icon = "sparkles",
                        Duration = 3.5,
                    })
                end)

                quickBtn("Cycle Theme Preset", "palette", function()
                    local order = { "Crimson Valor", "Ocean Blue", "Emerald", "Violet", "Cyan" }
                    local nextIdx = 1
                    for i, n in ipairs(order) do
                        if n == ValorLIB.CurrentThemeName then
                            nextIdx = (i % #order) + 1
                            break
                        end
                    end
                    local nextTheme = order[nextIdx]
                    ValorLIB:SetTheme(nextTheme)
                    ValorLIB:Notify({
                        Title = "Theme Updated",
                        Description = "Switched active theme to " .. nextTheme,
                        Icon = "palette",
                        Duration = 2.6,
                    })
                end)

                SubTab.MeasureHeight = function()
                    return wl.AbsoluteContentSize.Y + 14
                end

                task.defer(function()
                    if Window.CurrentTab == Tab and Tab.CurrentSub == SubTab then
                        Window:RecalculateHeight(true)
                    end
                end)
            end

            -- ================================================================
            -- SECTION API (FOLDER-TABBED OBSIDIAN CARD)
            -- ================================================================
            function SubTab:Section(secParams)
                secParams = secParams or {}
                local sideIdx = (secParams.Side == "Right" or secParams.Side == 2) and 2 or 1
                local col = SubTab.Columns[sideIdx]
                local Section = { Name = secParams.Name or "Section", Icon = secParams.Icon }

                local holder = Instance.new("Frame")
                holder.BackgroundTransparency = 1
                holder.Size = UDim2.new(1, -4, 0, 0)
                holder.AutomaticSize = Enum.AutomaticSize.Y
                holder.ZIndex = 17
                holder.Parent = col

                local header = Instance.new("Frame")
                header.Position = UDim2.fromOffset(0, 0)
                header.Size = UDim2.fromOffset(0, 28)
                header.AutomaticSize = Enum.AutomaticSize.X
                header.BackgroundTransparency = 0.05
                header.ZIndex = 19
                header.Parent = holder
                BindTheme(header, "BackgroundColor3", "Section")
                AddCorner(header, 10)
                AddObsidianOutline(header, 1.3, 0.25, false)

                local hPad = Instance.new("UIPadding")
                hPad.PaddingLeft = UDim.new(0, 12)
                hPad.PaddingRight = UDim.new(0, 13)
                hPad.Parent = header

                local hLayout = Instance.new("UIListLayout")
                hLayout.FillDirection = Enum.FillDirection.Horizontal
                hLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                hLayout.Padding = UDim.new(0, 7)
                hLayout.Parent = header

                if Section.Icon then
                    CreateIcon(header, Section.Icon, 14, "AccentSoft").ZIndex = 20
                end

                local hLbl = CreateLabel(header, {
                    Text = Section.Name,
                    TextSize = 13,
                    Font = Font.fromEnum(Enum.Font.GothamBold),
                    Size = UDim2.fromOffset(0, 18),
                    Color = "Text",
                    Z = 20,
                })
                hLbl.AutomaticSize = Enum.AutomaticSize.X

                local body = Instance.new("Frame")
                body.Position = UDim2.fromOffset(0, 26)
                body.Size = UDim2.new(1, 0, 0, 0)
                body.AutomaticSize = Enum.AutomaticSize.Y
                body.BackgroundTransparency = 0.05
                body.ZIndex = 18
                body.Parent = holder
                BindTheme(body, "BackgroundColor3", "Section")
                AddCorner(body, 13)
                AddObsidianOutline(body, 1.4, 0.24, false)

                local bPad = Instance.new("UIPadding")
                bPad.PaddingTop = UDim.new(0, 12)
                bPad.PaddingBottom = UDim.new(0, 12)
                bPad.PaddingLeft = UDim.new(0, 13)
                bPad.PaddingRight = UDim.new(0, 13)
                bPad.Parent = body

                local bLayout = Instance.new("UIListLayout")
                bLayout.Padding = UDim.new(0, 9)
                bLayout.SortOrder = Enum.SortOrder.LayoutOrder
                bLayout.Parent = body

                local function registerRow(row, searchName)
                    if searchName then
                        table.insert(Window.Searchables, { Row = row, Name = searchName })
                    end
                    return row
                end

                function Section:Toggle(p)
                    p = p or {}
                    local state = p.Default == true
                    local flag = p.Flag or p.Name
                    local cb = p.Callback or function() end

                    local row = Instance.new("TextButton")
                    row.Text = ""
                    row.AutoButtonColor = false
                    row.Size = UDim2.new(1, 0, 0, 34)
                    row.BackgroundTransparency = 1
                    row.ZIndex = 19
                    row.Parent = body
                    AddCorner(row, 9)
                    registerRow(row, p.Name)

                    local lbl = CreateLabel(row, {
                        Text = p.Name or "Toggle",
                        TextSize = 13,
                        Pos = UDim2.fromOffset(6, 0),
                        Size = UDim2.new(1, -64, 1, 0),
                        Color = state and "Text" or "DimText",
                        Z = 20,
                    })

                    local track = Instance.new("Frame")
                    track.AnchorPoint = Vector2.new(1, 0.5)
                    track.Position = UDim2.new(1, -4, 0.5, 0)
                    track.Size = UDim2.fromOffset(42, 22)
                    track.ZIndex = 20
                    track.Parent = row
                    BindTheme(track, "BackgroundColor3", "Element")
                    AddCorner(track, 99)
                    local tStroke = AddObsidianOutline(track, 1.2, 0.35, false)

                    local knob = Instance.new("Frame")
                    knob.AnchorPoint = Vector2.new(0, 0.5)
                    knob.Position = UDim2.new(0, 3, 0.5, 0)
                    knob.Size = UDim2.fromOffset(16, 16)
                    knob.ZIndex = 21
                    knob.Parent = track
                    AddCorner(knob, 99)

                    local obj = {}
                    function obj:Set(val, silent)
                        state = val and true or false
                        if flag then
                            ValorLIB.Flags[flag] = state
                        end
                        Tween(knob, { Position = state and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) }, 0.2, Enum.EasingStyle.Back)
                        ApplyColor(knob, { BackgroundColor3 = state and Color3.new(1, 1, 1) or ValorLIB.Theme.DimText }, 0.16)
                        ApplyColor(track, { BackgroundColor3 = state and ValorLIB.Theme.Accent or ValorLIB.Theme.Element }, 0.18)
                        ApplyColor(tStroke, { Color = state and ValorLIB.Theme.AccentSoft or ValorLIB.Theme.Border, Transparency = state and 0.1 or 0.35 }, 0.18)
                        ApplyColor(lbl, { TextColor3 = state and ValorLIB.Theme.Text or ValorLIB.Theme.DimText }, 0.16)
                        if not silent then
                            task.spawn(cb, state)
                        end
                    end
                    function obj:Get()
                        return state
                    end

                    table.insert(ValorLIB.ThemeRefreshCallbacks, function()
                        if track.Parent then
                            obj:Set(state, true)
                        end
                    end)

                    TrackConn(row.MouseEnter:Connect(function()
                        ApplyColor(row, { BackgroundColor3 = ValorLIB.Theme.Hover, BackgroundTransparency = 0.45 }, 0.14)
                    end))
                    TrackConn(row.MouseLeave:Connect(function()
                        ApplyColor(row, { BackgroundTransparency = 1 }, 0.15)
                    end))
                    TrackConn(row.MouseButton1Click:Connect(function()
                        obj:Set(not state)
                    end))

                    if flag then
                        ValorLIB.Controls[flag] = obj
                    end
                    obj:Set(state, true)
                    return obj
                end

                function Section:Slider(p)
                    p = p or {}
                    local minV, maxV = p.Min or 0, p.Max or 100
                    local val = math.clamp(p.Default or minV, minV, maxV)
                    local suffix = p.Suffix or ""
                    local decimals = p.Decimals or 0
                    local flag = p.Flag or p.Name
                    local cb = p.Callback or function() end

                    local row = Instance.new("Frame")
                    row.Size = UDim2.new(1, 0, 0, 48)
                    row.BackgroundTransparency = 1
                    row.ZIndex = 19
                    row.Parent = body
                    registerRow(row, p.Name)

                    CreateLabel(row, {
                        Text = p.Name or "Slider",
                        TextSize = 13,
                        Pos = UDim2.fromOffset(6, 2),
                        Size = UDim2.new(0.7, 0, 0, 18),
                        Color = "Text",
                        Z = 20,
                    })

                    local valLbl = CreateLabel(row, {
                        Text = tostring(val) .. suffix,
                        TextSize = 13,
                        Font = Font.fromEnum(Enum.Font.RobotoMono),
                        Anchor = Vector2.new(1, 0),
                        Pos = UDim2.new(1, -6, 0, 2),
                        Size = UDim2.fromOffset(90, 18),
                        Align = Enum.TextXAlignment.Right,
                        Color = "AccentSoft",
                        Z = 20,
                    })

                    local hit = Instance.new("TextButton")
                    hit.Text = ""
                    hit.AutoButtonColor = false
                    hit.BackgroundTransparency = 1
                    hit.Position = UDim2.fromOffset(6, 24)
                    hit.Size = UDim2.new(1, -12, 0, 20)
                    hit.ZIndex = 21
                    hit.Parent = row

                    local track = Instance.new("Frame")
                    track.AnchorPoint = Vector2.new(0, 0.5)
                    track.Position = UDim2.new(0, 0, 0.5, 0)
                    track.Size = UDim2.new(1, 0, 0, 8)
                    track.ZIndex = 20
                    track.Parent = hit
                    BindTheme(track, "BackgroundColor3", "Input")
                    AddCorner(track, 99)
                    AddObsidianOutline(track, 1, 0.45, false)

                    local fill = Instance.new("Frame")
                    fill.Size = UDim2.new(0, 0, 1, 0)
                    fill.BorderSizePixel = 0
                    fill.BackgroundColor3 = Color3.new(1, 1, 1)
                    fill.ZIndex = 21
                    fill.Parent = track
                    AddCorner(fill, 99)
                    AddAccentGradient(fill)

                    local knob = Instance.new("Frame")
                    knob.AnchorPoint = Vector2.new(0.5, 0.5)
                    knob.Position = UDim2.new(0, 0, 0.5, 0)
                    knob.Size = UDim2.fromOffset(16, 16)
                    knob.BackgroundColor3 = Color3.new(1, 1, 1)
                    knob.ZIndex = 22
                    knob.Parent = track
                    AddCorner(knob, 99)
                    local kStroke = Instance.new("UIStroke")
                    kStroke.Thickness = 2.2
                    kStroke.Parent = knob
                    BindTheme(kStroke, "Color", "Accent")

                    local obj = {}
                    function obj:Set(v, silent)
                        val = RoundNumber(math.clamp(tonumber(v) or minV, minV, maxV), decimals)
                        if flag then
                            ValorLIB.Flags[flag] = val
                        end
                        local frac = (maxV == minV) and 0 or ((val - minV) / (maxV - minV))
                        fill.Size = UDim2.new(frac, 0, 1, 0)
                        knob.Position = UDim2.new(frac, 0, 0.5, 0)
                        valLbl.Text = tostring(val) .. suffix
                        if not silent then
                            task.spawn(cb, val)
                        end
                    end
                    function obj:Get()
                        return val
                    end

                    local grabbing = false
                    local function applyX(xPos)
                        local frac = math.clamp((xPos - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
                        obj:Set(minV + frac * (maxV - minV))
                    end

                    TrackConn(hit.InputBegan:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                            grabbing = true
                            Tween(knob, { Size = UDim2.fromOffset(19, 19) }, 0.12)
                            applyX(inp.Position.X)
                        end
                    end))
                    TrackConn(UserInputService.InputChanged:Connect(function(inp)
                        if grabbing and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                            applyX(inp.Position.X)
                        end
                    end))
                    TrackConn(UserInputService.InputEnded:Connect(function(inp)
                        if grabbing and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                            grabbing = false
                            Tween(knob, { Size = UDim2.fromOffset(16, 16) }, 0.14)
                        end
                    end))

                    if flag then
                        ValorLIB.Controls[flag] = obj
                    end
                    obj:Set(val, true)
                    return obj
                end

                function Section:Dropdown(p)
                    p = p or {}
                    local options = p.Options or { "Option 1", "Option 2" }
                    local selected = p.Default or options[1]
                    local flag = p.Flag or p.Name
                    local cb = p.Callback or function() end
                    local expanded = false

                    local wrapper = Instance.new("Frame")
                    wrapper.BackgroundTransparency = 1
                    wrapper.Size = UDim2.new(1, 0, 0, 38)
                    wrapper.AutomaticSize = Enum.AutomaticSize.Y
                    wrapper.ZIndex = 19
                    wrapper.Parent = body
                    registerRow(wrapper, p.Name)

                    local wLayout = Instance.new("UIListLayout")
                    wLayout.Padding = UDim.new(0, 5)
                    wLayout.SortOrder = Enum.SortOrder.LayoutOrder
                    wLayout.Parent = wrapper

                    local head = Instance.new("TextButton")
                    head.Text = ""
                    head.AutoButtonColor = false
                    head.Size = UDim2.new(1, 0, 0, 36)
                    head.ZIndex = 20
                    head.Parent = wrapper
                    BindTheme(head, "BackgroundColor3", "Input")
                    AddCorner(head, 9)
                    local hStroke = AddObsidianOutline(head, 1.3, 0.34, false)

                    CreateLabel(head, {
                        Text = p.Name or "Dropdown",
                        TextSize = 13,
                        Pos = UDim2.fromOffset(12, 0),
                        Size = UDim2.new(0.55, 0, 1, 0),
                        Color = "DimText",
                        Z = 21,
                    })

                    local selLbl = CreateLabel(head, {
                        Text = tostring(selected),
                        TextSize = 13,
                        Font = Font.fromEnum(Enum.Font.GothamBold),
                        Anchor = Vector2.new(1, 0),
                        Pos = UDim2.new(1, -30, 0, 0),
                        Size = UDim2.new(0.45, -18, 1, 0),
                        Align = Enum.TextXAlignment.Right,
                        Color = "Text",
                        Z = 21,
                    })

                    local chevron = CreateIcon(head, "chevron-down", 15, "DimText", UDim2.new(1, -11, 0.5, 0), Vector2.new(1, 0.5))
                    chevron.ZIndex = 21

                    local listFrame = Instance.new("Frame")
                    listFrame.Size = UDim2.new(1, 0, 0, 0)
                    listFrame.AutomaticSize = Enum.AutomaticSize.Y
                    listFrame.Visible = false
                    listFrame.ZIndex = 20
                    listFrame.Parent = wrapper
                    BindTheme(listFrame, "BackgroundColor3", "Element")
                    AddCorner(listFrame, 9)
                    AddObsidianOutline(listFrame, 1.2, 0.3, false)

                    local lPad = Instance.new("UIPadding")
                    lPad.PaddingTop = UDim.new(0, 5)
                    lPad.PaddingBottom = UDim.new(0, 5)
                    lPad.PaddingLeft = UDim.new(0, 5)
                    lPad.PaddingRight = UDim.new(0, 5)
                    lPad.Parent = listFrame

                    local lLayout = Instance.new("UIListLayout")
                    lLayout.Padding = UDim.new(0, 4)
                    lLayout.Parent = listFrame

                    local obj = {}
                    local function rebuild()
                        for _, c in ipairs(listFrame:GetChildren()) do
                            if c:IsA("TextButton") then
                                c:Destroy()
                            end
                        end
                        for _, opt in ipairs(options) do
                            local ob = Instance.new("TextButton")
                            ob.Text = tostring(opt)
                            ob.FontFace = Font.fromEnum(Enum.Font.GothamMedium)
                            ob.TextSize = 13
                            ob.TextXAlignment = Enum.TextXAlignment.Left
                            ob.AutoButtonColor = false
                            ob.Size = UDim2.new(1, 0, 0, 30)
                            ob.BackgroundTransparency = (opt == selected) and 0.65 or 1
                            ob.ZIndex = 21
                            ob.Parent = listFrame
                            BindTheme(ob, "BackgroundColor3", "Accent")
                            BindTheme(ob, "TextColor3", (opt == selected) and "AccentSoft" or "Text")
                            AddCorner(ob, 7)

                            local op = Instance.new("UIPadding")
                            op.PaddingLeft = UDim.new(0, 10)
                            op.Parent = ob

                            TrackConn(ob.MouseEnter:Connect(function()
                                ApplyColor(ob, { BackgroundTransparency = 0.55 }, 0.12)
                            end))
                            TrackConn(ob.MouseLeave:Connect(function()
                                ApplyColor(ob, { BackgroundTransparency = (opt == selected) and 0.65 or 1 }, 0.14)
                            end))
                            TrackConn(ob.MouseButton1Click:Connect(function()
                                obj:Set(opt)
                                expanded = false
                                listFrame.Visible = false
                                Tween(chevron, { Rotation = 0 }, 0.18)
                                ApplyColor(hStroke, { Color = ValorLIB.Theme.Border, Transparency = 0.34 }, 0.16)
                                task.defer(function()
                                    Window:RecalculateHeight(false)
                                end)
                            end))
                        end
                    end

                    function obj:Set(val, silent)
                        selected = val
                        if flag then
                            ValorLIB.Flags[flag] = val
                        end
                        selLbl.Text = tostring(val)
                        rebuild()
                        if not silent then
                            task.spawn(cb, val)
                        end
                    end
                    function obj:Get()
                        return selected
                    end

                    TrackConn(head.MouseButton1Click:Connect(function()
                        expanded = not expanded
                        listFrame.Visible = expanded
                        Tween(chevron, { Rotation = expanded and 180 or 0 }, 0.2)
                        ApplyColor(hStroke, { Color = expanded and ValorLIB.Theme.Accent or ValorLIB.Theme.Border, Transparency = expanded and 0.1 or 0.34 }, 0.16)
                        task.defer(function()
                            Window:RecalculateHeight(false)
                        end)
                    end))

                    if flag then
                        ValorLIB.Controls[flag] = obj
                    end
                    obj:Set(selected, true)
                    return obj
                end

                function Section:Colorpicker(p)
                    p = p or {}
                    local color = p.Default or ValorLIB.Theme.Accent
                    local flag = p.Flag or p.Name
                    local cb = p.Callback or function() end
                    local expanded = false
                    local h, s, v = Color3.toHSV(color)

                    local wrapper = Instance.new("Frame")
                    wrapper.BackgroundTransparency = 1
                    wrapper.Size = UDim2.new(1, 0, 0, 34)
                    wrapper.AutomaticSize = Enum.AutomaticSize.Y
                    wrapper.ZIndex = 19
                    wrapper.Parent = body
                    registerRow(wrapper, p.Name)

                    local wl = Instance.new("UIListLayout")
                    wl.Padding = UDim.new(0, 6)
                    wl.Parent = wrapper

                    local head = Instance.new("TextButton")
                    head.Text = ""
                    head.AutoButtonColor = false
                    head.BackgroundTransparency = 1
                    head.Size = UDim2.new(1, 0, 0, 34)
                    head.ZIndex = 20
                    head.Parent = wrapper
                    AddCorner(head, 8)

                    CreateLabel(head, {
                        Text = p.Name or "Color",
                        TextSize = 13,
                        Pos = UDim2.fromOffset(6, 0),
                        Size = UDim2.new(1, -64, 1, 0),
                        Color = "Text",
                        Z = 21,
                    })

                    local swatch = Instance.new("Frame")
                    swatch.AnchorPoint = Vector2.new(1, 0.5)
                    swatch.Position = UDim2.new(1, -4, 0.5, 0)
                    swatch.Size = UDim2.fromOffset(36, 20)
                    swatch.BackgroundColor3 = color
                    swatch.ZIndex = 21
                    swatch.Parent = head
                    AddCorner(swatch, 6)
                    AddObsidianOutline(swatch, 1.2, 0.2, false)

                    local picker = Instance.new("Frame")
                    picker.Size = UDim2.new(1, 0, 0, 126)
                    picker.Visible = false
                    picker.ZIndex = 20
                    picker.Parent = wrapper
                    BindTheme(picker, "BackgroundColor3", "Input")
                    AddCorner(picker, 10)
                    AddObsidianOutline(picker, 1.2, 0.3, false)

                    local svBox = Instance.new("TextButton")
                    svBox.Text = ""
                    svBox.AutoButtonColor = false
                    svBox.Position = UDim2.fromOffset(10, 10)
                    svBox.Size = UDim2.new(1, -20, 0, 82)
                    svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                    svBox.ZIndex = 21
                    svBox.Parent = picker
                    AddCorner(svBox, 7)

                    local whiteGrad = Instance.new("Frame")
                    whiteGrad.Size = UDim2.new(1, 0, 1, 0)
                    whiteGrad.BackgroundColor3 = Color3.new(1, 1, 1)
                    whiteGrad.BorderSizePixel = 0
                    whiteGrad.ZIndex = 22
                    whiteGrad.Parent = svBox
                    AddCorner(whiteGrad, 7)
                    local wg = Instance.new("UIGradient")
                    wg.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
                    wg.Parent = whiteGrad

                    local blackGrad = Instance.new("Frame")
                    blackGrad.Size = UDim2.new(1, 0, 1, 0)
                    blackGrad.BackgroundColor3 = Color3.new(0, 0, 0)
                    blackGrad.BorderSizePixel = 0
                    blackGrad.ZIndex = 23
                    blackGrad.Parent = svBox
                    AddCorner(blackGrad, 7)
                    local bg = Instance.new("UIGradient")
                    bg.Rotation = 90
                    bg.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
                    bg.Parent = blackGrad

                    local svKnob = Instance.new("Frame")
                    svKnob.AnchorPoint = Vector2.new(0.5, 0.5)
                    svKnob.Size = UDim2.fromOffset(12, 12)
                    svKnob.BackgroundColor3 = Color3.new(1, 1, 1)
                    svKnob.ZIndex = 24
                    svKnob.Parent = svBox
                    AddCorner(svKnob, 99)

                    local hueBar = Instance.new("TextButton")
                    hueBar.Text = ""
                    hueBar.AutoButtonColor = false
                    hueBar.Position = UDim2.fromOffset(10, 102)
                    hueBar.Size = UDim2.new(1, -20, 0, 12)
                    hueBar.BackgroundColor3 = Color3.new(1, 1, 1)
                    hueBar.ZIndex = 21
                    hueBar.Parent = picker
                    AddCorner(hueBar, 99)

                    local hg = Instance.new("UIGradient")
                    hg.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
                    })
                    hg.Parent = hueBar

                    local obj = {}
                    local function applyHSV(silent)
                        color = Color3.fromHSV(h, s, v)
                        swatch.BackgroundColor3 = color
                        svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                        svKnob.Position = UDim2.new(s, 0, 1 - v, 0)
                        if flag then
                            ValorLIB.Flags[flag] = { R = color.R, G = color.G, B = color.B }
                        end
                        if not silent then
                            task.spawn(cb, color)
                        end
                    end

                    function obj:Set(c, silent)
                        if typeof(c) == "Color3" then
                            h, s, v = Color3.toHSV(c)
                        elseif type(c) == "table" and c.R and c.G and c.B then
                            h, s, v = Color3.toHSV(Color3.new(c.R, c.G, c.B))
                        end
                        applyHSV(silent)
                    end
                    function obj:Get()
                        return color
                    end

                    local dragSV, dragH = false, false
                    TrackConn(svBox.InputBegan:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
                            dragSV = true
                            s = math.clamp((inp.Position.X - svBox.AbsolutePosition.X) / math.max(1, svBox.AbsoluteSize.X), 0, 1)
                            v = 1 - math.clamp((inp.Position.Y - svBox.AbsolutePosition.Y) / math.max(1, svBox.AbsoluteSize.Y), 0, 1)
                            applyHSV(false)
                        end
                    end))
                    TrackConn(hueBar.InputBegan:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
                            dragH = true
                            h = math.clamp((inp.Position.X - hueBar.AbsolutePosition.X) / math.max(1, hueBar.AbsoluteSize.X), 0, 1)
                            applyHSV(false)
                        end
                    end))
                    TrackConn(UserInputService.InputChanged:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseMovement then
                            if dragSV then
                                s = math.clamp((inp.Position.X - svBox.AbsolutePosition.X) / math.max(1, svBox.AbsoluteSize.X), 0, 1)
                                v = 1 - math.clamp((inp.Position.Y - svBox.AbsolutePosition.Y) / math.max(1, svBox.AbsoluteSize.Y), 0, 1)
                                applyHSV(false)
                            elseif dragH then
                                h = math.clamp((inp.Position.X - hueBar.AbsolutePosition.X) / math.max(1, hueBar.AbsoluteSize.X), 0, 1)
                                applyHSV(false)
                            end
                        end
                    end))
                    TrackConn(UserInputService.InputEnded:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
                            dragSV, dragH = false, false
                        end
                    end))

                    TrackConn(head.MouseButton1Click:Connect(function()
                        expanded = not expanded
                        picker.Visible = expanded
                        task.defer(function()
                            Window:RecalculateHeight(false)
                        end)
                    end))

                    if flag then
                        ValorLIB.Controls[flag] = obj
                    end
                    applyHSV(true)
                    return obj
                end

                function Section:Button(p)
                    p = p or {}
                    local cb = p.Callback or function() end

                    local btn = Instance.new("TextButton")
                    btn.Text = ""
                    btn.AutoButtonColor = false
                    btn.Size = UDim2.new(1, 0, 0, 38)
                    btn.ZIndex = 20
                    btn.Parent = body
                    BindTheme(btn, "BackgroundColor3", "Element")
                    AddCorner(btn, 9)
                    local bStroke = AddObsidianOutline(btn, 1.3, 0.3, false)
                    registerRow(btn, p.Name)

                    local inner = Instance.new("Frame")
                    inner.BackgroundTransparency = 1
                    inner.Size = UDim2.new(1, 0, 1, 0)
                    inner.ZIndex = 21
                    inner.Parent = btn

                    local il = Instance.new("UIListLayout")
                    il.FillDirection = Enum.FillDirection.Horizontal
                    il.HorizontalAlignment = Enum.HorizontalAlignment.Center
                    il.VerticalAlignment = Enum.VerticalAlignment.Center
                    il.Padding = UDim.new(0, 8)
                    il.Parent = inner

                    if p.Icon then
                        CreateIcon(inner, p.Icon, 16, "AccentSoft").ZIndex = 22
                    end

                    local bl = CreateLabel(inner, {
                        Text = p.Name or "Button",
                        TextSize = 13,
                        Font = Font.fromEnum(Enum.Font.GothamBold),
                        Size = UDim2.fromOffset(0, 18),
                        Color = "Text",
                        Z = 22,
                    })
                    bl.AutomaticSize = Enum.AutomaticSize.X

                    TrackConn(btn.MouseEnter:Connect(function()
                        ApplyColor(btn, { BackgroundColor3 = ValorLIB.Theme.Hover }, 0.14)
                        ApplyColor(bStroke, { Color = ValorLIB.Theme.Accent, Transparency = 0.08 }, 0.14)
                    end))
                    TrackConn(btn.MouseLeave:Connect(function()
                        ApplyColor(btn, { BackgroundColor3 = ValorLIB.Theme.Element }, 0.15)
                        ApplyColor(bStroke, { Color = ValorLIB.Theme.Border, Transparency = 0.3 }, 0.15)
                    end))
                    TrackConn(btn.MouseButton1Click:Connect(function()
                        ApplyColor(btn, { BackgroundColor3 = ValorLIB.Theme.Accent }, 0.08)
                        task.delay(0.11, function()
                            if btn.Parent then
                                ApplyColor(btn, { BackgroundColor3 = ValorLIB.Theme.Hover }, 0.14)
                            end
                        end)
                        task.spawn(cb)
                    end))

                    return btn
                end

                function Section:Textbox(p)
                    p = p or {}
                    local flag = p.Flag or p.Name
                    local cb = p.Callback or function() end

                    local boxFrame = Instance.new("Frame")
                    boxFrame.Size = UDim2.new(1, 0, 0, 36)
                    boxFrame.ZIndex = 20
                    boxFrame.Parent = body
                    BindTheme(boxFrame, "BackgroundColor3", "Input")
                    AddCorner(boxFrame, 9)
                    local bs = AddObsidianOutline(boxFrame, 1.3, 0.36, false)
                    registerRow(boxFrame, p.Name)

                    local tb = Instance.new("TextBox")
                    tb.BackgroundTransparency = 1
                    tb.Position = UDim2.fromOffset(12, 0)
                    tb.Size = UDim2.new(1, -24, 1, 0)
                    tb.FontFace = Font.fromEnum(Enum.Font.GothamMedium)
                    tb.TextSize = 13
                    tb.Text = p.Default or ""
                    tb.PlaceholderText = p.Placeholder or p.Name or "Type here..."
                    tb.TextXAlignment = Enum.TextXAlignment.Left
                    tb.ClearTextOnFocus = false
                    tb.ZIndex = 21
                    tb.Parent = boxFrame
                    BindTheme(tb, "TextColor3", "Text")
                    BindTheme(tb, "PlaceholderColor3", "DimText")

                    local obj = {}
                    function obj:Set(val, silent)
                        tb.Text = tostring(val or "")
                        if flag then
                            ValorLIB.Flags[flag] = tb.Text
                        end
                        if not silent then
                            task.spawn(cb, tb.Text, false)
                        end
                    end
                    function obj:Get()
                        return tb.Text
                    end

                    TrackConn(tb.Focused:Connect(function()
                        ApplyColor(bs, { Color = ValorLIB.Theme.Accent, Transparency = 0.08 }, 0.14)
                    end))
                    TrackConn(tb.FocusLost:Connect(function(enterPressed)
                        ApplyColor(bs, { Color = ValorLIB.Theme.Border, Transparency = 0.36 }, 0.15)
                        if flag then
                            ValorLIB.Flags[flag] = tb.Text
                        end
                        task.spawn(cb, tb.Text, enterPressed)
                    end))

                    if flag then
                        ValorLIB.Controls[flag] = obj
                        ValorLIB.Flags[flag] = tb.Text
                    end
                    return obj
                end

                function Section:Keybind(p)
                    p = p or {}
                    local key = p.Default or Enum.KeyCode.Q
                    local flag = p.Flag or p.Name
                    local cb = p.Callback or function() end
                    local binding = false

                    local row = Instance.new("Frame")
                    row.Size = UDim2.new(1, 0, 0, 34)
                    row.BackgroundTransparency = 1
                    row.ZIndex = 19
                    row.Parent = body
                    registerRow(row, p.Name)

                    CreateLabel(row, {
                        Text = p.Name or "Keybind",
                        TextSize = 13,
                        Pos = UDim2.fromOffset(6, 0),
                        Size = UDim2.new(0.65, 0, 1, 0),
                        Color = "Text",
                        Z = 20,
                    })

                    local kBtn = Instance.new("TextButton")
                    kBtn.AnchorPoint = Vector2.new(1, 0.5)
                    kBtn.Position = UDim2.new(1, -4, 0.5, 0)
                    kBtn.Size = UDim2.fromOffset(82, 26)
                    kBtn.AutoButtonColor = false
                    kBtn.Text = key.Name
                    kBtn.FontFace = Font.fromEnum(Enum.Font.RobotoMono)
                    kBtn.TextSize = 12
                    kBtn.ZIndex = 20
                    kBtn.Parent = row
                    BindTheme(kBtn, "BackgroundColor3", "Input")
                    BindTheme(kBtn, "TextColor3", "AccentSoft")
                    AddCorner(kBtn, 7)
                    AddObsidianOutline(kBtn, 1.2, 0.32, false)

                    local obj = {}
                    function obj:Set(kName)
                        if typeof(kName) == "EnumItem" then
                            key = kName
                        elseif type(kName) == "string" and Enum.KeyCode[kName] then
                            key = Enum.KeyCode[kName]
                        end
                        kBtn.Text = key.Name
                        if flag then
                            ValorLIB.Flags[flag] = key.Name
                        end
                    end
                    function obj:Get()
                        return key.Name
                    end

                    TrackConn(kBtn.MouseButton1Click:Connect(function()
                        binding = true
                        kBtn.Text = "..."
                    end))

                    TrackConn(UserInputService.InputBegan:Connect(function(inp, gpe)
                        if binding and inp.UserInputType == Enum.UserInputType.Keyboard then
                            binding = false
                            if inp.KeyCode ~= Enum.KeyCode.Escape then
                                obj:Set(inp.KeyCode)
                            else
                                kBtn.Text = key.Name
                            end
                        elseif not gpe and inp.KeyCode == key then
                            task.spawn(cb, key)
                        end
                    end))

                    if flag then
                        ValorLIB.Controls[flag] = obj
                        ValorLIB.Flags[flag] = key.Name
                    end
                    return obj
                end

                function Section:Label(text)
                    return CreateLabel(body, {
                        Text = text or "",
                        TextSize = 12,
                        Size = UDim2.new(1, -8, 0, 20),
                        Color = "DimText",
                        Z = 20,
                    })
                end

                return Section
            end

            -- ================================================================
            -- BUILT-IN CONFIG & THEME MANAGER
            -- ================================================================
            function SubTab:ConfigThemePage()
                local leftSec = SubTab:Section({ Name = "Config Manager", Icon = "folder-cog", Side = "Left" })
                local rightSec = SubTab:Section({ Name = "Theme Manager", Icon = "palette", Side = "Right" })

                local cfgName = "Legit_Main"
                leftSec:Textbox({
                    Name = "Config Name",
                    Placeholder = "config name...",
                    Default = cfgName,
                    Callback = function(txt)
                        if txt ~= "" then
                            cfgName = txt
                        end
                    end,
                })

                leftSec:Button({
                    Name = "Save Config",
                    Icon = "save",
                    Callback = function()
                        local payload = {}
                        for k, v in pairs(ValorLIB.Flags) do
                            payload[k] = v
                        end
                        ValorLIB.Configs[cfgName] = HttpService:JSONEncode(payload)
                        ValorLIB:Notify({
                            Title = "Config Saved",
                            Description = cfgName .. " saved cleanly.",
                            Icon = "save",
                            Duration = 3,
                        })
                    end,
                })

                leftSec:Button({
                    Name = "Load Config",
                    Icon = "download",
                    Callback = function()
                        local raw = ValorLIB.Configs[cfgName]
                        if not raw then
                            ValorLIB:Notify({
                                Title = "Config Not Found",
                                Description = "Save " .. cfgName .. " first.",
                                Icon = "info",
                                Duration = 2.8,
                            })
                            return
                        end
                        local ok, decoded = pcall(function()
                            return HttpService:JSONDecode(raw)
                        end)
                        if ok and type(decoded) == "table" then
                            local count = 0
                            for flag, value in pairs(decoded) do
                                local ctrl = ValorLIB.Controls[flag]
                                if ctrl and ctrl.Set then
                                    ctrl:Set(value, false)
                                    count += 1
                                end
                            end
                            ValorLIB:Notify({
                                Title = "Config Loaded",
                                Description = cfgName .. " restored (" .. tostring(count) .. " settings).",
                                Icon = "check",
                                Duration = 3,
                            })
                        end
                    end,
                })

                leftSec:Button({
                    Name = "Delete Config",
                    Icon = "trash-2",
                    Callback = function()
                        ValorLIB.Configs[cfgName] = nil
                        ValorLIB:Notify({
                            Title = "Config Deleted",
                            Description = cfgName .. " removed.",
                            Icon = "trash-2",
                            Duration = 2.5,
                        })
                    end,
                })

                rightSec:Toggle({
                    Name = "UI Color Animations",
                    Default = ValorLIB.ColorAnimations,
                    Flag = "UIColorAnimations",
                    Callback = function(v)
                        ValorLIB:SetColorAnimations(v)
                        ValorLIB:Notify({
                            Title = "UI Color Animations",
                            Description = v and "Smooth color transitions ON." or "Instant crisp color mode ON.",
                            Icon = "sparkles",
                            Duration = 2.4,
                        })
                    end,
                })

                local themeOrder = { "Crimson Valor", "Ocean Blue", "Emerald", "Violet", "Cyan" }
                for _, tName in ipairs(themeOrder) do
                    rightSec:Button({
                        Name = tName,
                        Icon = "sparkles",
                        Callback = function()
                            ValorLIB:SetTheme(tName)
                            ValorLIB:Notify({
                                Title = "Theme Applied",
                                Description = "Switched to " .. tName,
                                Icon = "palette",
                                Duration = 2.5,
                            })
                        end,
                    })
                end
            end

            table.insert(Tab.SubTabs, SubTab)
            if #Tab.SubTabs == 1 then
                SubTab:Select()
            end
            if Window.CurrentTab == Tab then
                task.defer(function()
                    fitSubBar(Tab)
                    Window:RecalculateHeight(false)
                end)
            end

            return SubTab
        end

        table.insert(Window.Tabs, Tab)
        updateRailLayout()
        if #Window.Tabs == 1 then
            Tab:Select()
        end

        return Tab
    end

    return Window
end

function ValorLIB:Unload()
    self.Unloaded = true
    for _, tw in pairs(ActiveTweens) do
        pcall(function()
            tw:Cancel()
        end)
    end
    for _, conn in ipairs(self.Connections) do
        pcall(function()
            conn:Disconnect()
        end)
    end
    table.clear(self.Connections)
    table.clear(self.ThemeBindings)
    table.clear(self.ThemeRefreshCallbacks)
    self._WatermarkStats = nil
    if self.ScreenGui and self.ScreenGui.Parent then
        self.ScreenGui:Destroy()
    end
end

return ValorLIB
