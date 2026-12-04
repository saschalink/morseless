'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "d4bb1d7203a10519fd12c2b814e0dc94",
"assets/AssetManifest.bin.json": "8ffbbb0dfbbbd7504b8f4a0d5cecb2d5",
"assets/AssetManifest.json": "a5ac7bf59975310411f6055d2e9a4840",
"assets/assets/audio/chains.wav": "27e75fc1acdc3af329ee486984ac313e",
"assets/assets/audio/heartbeat.wav": "0c01f6f5d5dfa6d2aec5ebce0531e360",
"assets/assets/audio/jumpscare.wav": "ec6f78146340ee420dbda8b2b1d3e47e",
"assets/assets/audio/jumpscare2.wav": "83899df8c1a9af4c49e50d975f663f70",
"assets/assets/audio/jumpscare_1.wav": "f3a368996496a84cf6e5ed04e849fe63",
"assets/assets/audio/walking_in_snow_four.mp3": "132e882c41abf802843e0f1d0d5dbd48",
"assets/assets/audio/walking_in_snow_one.mp3": "a6cef261cbd2e25b45ad99789247cf25",
"assets/assets/audio/walking_in_snow_three.mp3": "23b9e5c5c345f15bd1bde7f312134097",
"assets/assets/audio/walking_in_snow_two.mp3": "1f70323c83766cb0de06c3abff945eda",
"assets/assets/audio/wodd.mp3": "25c9ace92db236a95ebc02112a56ca67",
"assets/assets/images/Adam_head.png": "6e0bd2e204e00744fb81755670c9a81e",
"assets/assets/images/Adam_head.pxo": "0802e4025ec0a7d6978206f2e20df2a2",
"assets/assets/images/alex%2520anim.pxo": "3e1e5f79861cc6c27aebf33cf4a647da",
"assets/assets/images/alex_head.png": "c59015c07deb6c83542a723c15849584",
"assets/assets/images/alex_head.pxo": "7711eeab71dfbf6b662cdc448b160fdf",
"assets/assets/images/bad_person.png": "cc48c50cadbce344e467857a47a43c64",
"assets/assets/images/bad_person.pxo": "ed1cf5dd1c27f4fe1bf9ef62c28f8e6d",
"assets/assets/images/bad_person_head.png": "a7eb8b74dae76190f689ccf6375db7f2",
"assets/assets/images/bad_person_head.pxo": "cfd3119a86db034f367b8b62e9c46475",
"assets/assets/images/banker.png": "cdf9daf69276f465ddd820496066e017",
"assets/assets/images/banker.pxo": "56515c5f641537717b95789011b09350",
"assets/assets/images/banker_head.png": "5f6cb205d5841818bd6faa0ff6025bec",
"assets/assets/images/banker_head.pxo": "30a67e2e409ced93466ed144d1de5d1f",
"assets/assets/images/Chan.png": "f9a6350dd2c671f25ba2534c9a466df5",
"assets/assets/images/Chan.pxo": "2bb695f22563f841e9946ca3a5c3806b",
"assets/assets/images/Chan_head.png": "d0a18f8802bd9722932d1e00bda41308",
"assets/assets/images/Chan_head.pxo": "101fd4887b8ef409b6e7ccd0200468e0",
"assets/assets/images/Characters/Adam_16x16.png": "717a51db4e31c4bae54d2aa38e0ef1e9",
"assets/assets/images/Characters/Adam_idle_16x16.png": "0598fcd89350209a48461f4cbcd1eabc",
"assets/assets/images/Characters/Adam_idle_anim_16x16.png": "6338300b0ae022cbac0797c62cb25303",
"assets/assets/images/Characters/Adam_phone_16x16.png": "b5faf1a7241d9e047b1f71833b3ce183",
"assets/assets/images/Characters/Adam_run_16x16.png": "04d9257b4abd487f04d45fb30059c8ac",
"assets/assets/images/Characters/Adam_sit2_16x16.png": "113fa9f91e4c44a89eaf7c82ff215f1d",
"assets/assets/images/Characters/Adam_sit3_16x16.png": "7582a61ef1c3d12cbb81a6bb2ab3e24a",
"assets/assets/images/Characters/Adam_sit_16x16.png": "ac3cef22db037e8aafd96afc18f7efb0",
"assets/assets/images/Characters/Alex_16x16.png": "7f65c47138af2ada5c348c5b3abf88af",
"assets/assets/images/Characters/Alex_idle_16x16.png": "741f77bea1d0aafee14bf83bf6d40d4a",
"assets/assets/images/Characters/Alex_idle_anim_16x16.png": "030b53d6f71394d3fb1d63ef39191db1",
"assets/assets/images/Characters/Alex_phone_16x16.png": "e7603806a03d5aea7c5ed75bfe5d9a49",
"assets/assets/images/Characters/Alex_run_16x16.png": "db63d9bab7d75250ba842277d501fb91",
"assets/assets/images/Characters/Alex_sit2_16x16.png": "89b7fe7cfd762cc67cf132f96b63fd25",
"assets/assets/images/Characters/Alex_sit3_16x16.png": "20c76d2a411f59df6bc626b79694cabc",
"assets/assets/images/Characters/Alex_sit_16x16.png": "df9745ceb46a79cca100ac3a7058c551",
"assets/assets/images/Characters/Amelia_16x16.png": "63519b87f3eec665d6b92a3463069a32",
"assets/assets/images/Characters/Amelia_idle_16x16.png": "0bbcb3b5f0b861af36e728dbd5c0c46a",
"assets/assets/images/Characters/Amelia_idle_anim_16x16.png": "e964da819bf9ac05f3678ad1265436f8",
"assets/assets/images/Characters/Amelia_phone_16x16.png": "ebe5bceb65fe3e999462e453f233ecc7",
"assets/assets/images/Characters/Amelia_run_16x16.png": "69215d9cee3f3e0c141744840c78ce3f",
"assets/assets/images/Characters/Amelia_sit2_16x16.png": "9c949a9ea7bc28d37d239436889ffff9",
"assets/assets/images/Characters/Amelia_sit3_16x16.png": "1088fd26cf97923c616dc11d5fe2af7c",
"assets/assets/images/Characters/Amelia_sit_16x16.png": "1a8c508d24fff83e8bed910880d9862d",
"assets/assets/images/Characters/Arrow.png": "df6ee0b0912d74339057e34f2430770c",
"assets/assets/images/Characters/attack%2520animation%2520Sheet.png": "30ec79802fc0d2c5d9d259fabe04f822",
"assets/assets/images/Characters/Basic%2520Charakter%2520Actions.png": "99571da736d6cde640d0190a96edfdb7",
"assets/assets/images/Characters/Basic%2520Charakter%2520Spritesheet.png": "743d85f3000ac4c4ecf490c7784cf4fc",
"assets/assets/images/Characters/Bob_16x16.png": "15dad625b69b071ee495d5fd08f2a88f",
"assets/assets/images/Characters/Bob_idle_16x16.png": "298cb0dd693fe569419cd6e7ccb06296",
"assets/assets/images/Characters/Bob_idle_anim_16x16.png": "a02e48940c323d29dd6a47df40e5414e",
"assets/assets/images/Characters/Bob_phone_16x16.png": "2053dddd3f56dc12bb275b1be3ff4179",
"assets/assets/images/Characters/Bob_run_16x16.png": "b04767ddc1c973ce907d57e4cc25510d",
"assets/assets/images/Characters/Bob_sit2_16x16.png": "234f9d4a8598283ecd023c79bb40516d",
"assets/assets/images/Characters/Bob_sit3_16x16.png": "94b95adbbb8bb155740758b2920aaf9e",
"assets/assets/images/Characters/Bob_sit_16x16.png": "8b0b740cbbf54c00e47eddc7821d2e32",
"assets/assets/images/Characters/Bullet.png": "c3922617d4b48ab9b5de286f1f62d567",
"assets/assets/images/Characters/cat%25201.6.png": "d092bbabf31a2dfdb500a67014c2da5b",
"assets/assets/images/Characters/cat%25201.9.png": "ac6e401250c73326e11c605b1977991e",
"assets/assets/images/Characters/cat%25201.png": "2799c719e75edfe119d3db5acdaf9c0a",
"assets/assets/images/Characters/character.png": "bb834c9628e350eadb598744af7e2235",
"assets/assets/images/Characters/character1.png": "bdd026e33c7b0184d32369f08b09f790",
"assets/assets/images/Characters/character2.png": "6691741154570063bdf352d5df0f9328",
"assets/assets/images/Characters/character3.png": "a3e310503200cb2ae40fa35f003f6078",
"assets/assets/images/Characters/char_poke.png": "9506e80f8a94f15ee6797cc1c555939c",
"assets/assets/images/Characters/char_poke_2.png": "1a6505f73c30827d3cb93b6a1afe8809",
"assets/assets/images/Characters/collection%2520-%252032x32.png": "977bc2a239bfdbbadedace044d0745f2",
"assets/assets/images/Characters/complete_tileset.png": "ee457b290ecfd360d097febb83fa90f6",
"assets/assets/images/Characters/Crossbow.png": "cb99f586627266858271fb1637874fee",
"assets/assets/images/Characters/death%2520animation%2520Sheet.png": "4bf99b39d17ef868151863efda8677b0",
"assets/assets/images/Characters/Death.png": "cb38a0cdb1e9e092db37e18838901568",
"assets/assets/images/Characters/Egg_And_Nest.png": "a8a256de8b149a058fb7093887e24d88",
"assets/assets/images/Characters/Free%2520Chicken%2520Sprites.png": "8039a45966594db1f50d8638d1c1eb26",
"assets/assets/images/Characters/Free%2520Cow%2520Sprites.png": "ea42bd84fca6006d2af8bc05f9f88f9e",
"assets/assets/images/Characters/house_tileset.png": "a0b3b5193281ddc723c63e1dc488823f",
"assets/assets/images/Characters/idle%2520animation%2520Sheet.png": "82260ee6df2dd444c4f62684852fa19b",
"assets/assets/images/Characters/Idle.png": "931b1529ffe9bf31dcbb349f9fd5b01e",
"assets/assets/images/Characters/run%2520animation%2520Sheet.png": "d18f698dc9676a109902fc72df238209",
"assets/assets/images/Characters/Shoot.png": "631dfd1d206188e474ba2df95601a85d",
"assets/assets/images/Characters/Sprite-fantasma1.gif": "86f5b4a57a40b8a9c26a9978d907bfce",
"assets/assets/images/Characters/Sprite-fantasma1.png": "16c6add5380807b3a1814ffca9c55e09",
"assets/assets/images/Characters/Sprite-fantasma2.gif": "aabff29756825b66697a0873e0b0c663",
"assets/assets/images/Characters/Sprite-fantasma2.png": "0c4f5103fb8195116a08562d01a96349",
"assets/assets/images/Characters/Sprite-fantasma3.gif": "5e119ca9503cd83893debfab91e51ce5",
"assets/assets/images/Characters/Sprite-fantasma3.png": "4a318a27d8757c8ba5cbb15bea664810",
"assets/assets/images/Characters/Sprite-fantasma4.gif": "ab4b93daa28879ab30adfe9701447d5c",
"assets/assets/images/Characters/Sprite-fantasma4.png": "d59174b5d93a26be22f64c8592ac1e28",
"assets/assets/images/Characters/Sprite-fantasma5.gif": "da03a3495a0a5eb4e4b995de93b0cb71",
"assets/assets/images/Characters/Sprite-fantasma5.png": "58c7ddcf9a2afef5f7cd3d9c2ddef9bc",
"assets/assets/images/Characters/Stab.png": "efa249591368550c6845fdb19946a13c",
"assets/assets/images/Characters/Tools.png": "13222cc619684f811a0d962ad22debb8",
"assets/assets/images/Characters/Top-down%2520Character%2520(32x32,%2520idle-run).png": "e3f334456a0ab61ed6887530ee077951",
"assets/assets/images/Characters/Walk.png": "1cb00d17333dad8b518eadd02ff16247",
"assets/assets/images/cutscenes/another_street.png": "4b703ec5ccbec39e9980b90dde602ef2",
"assets/assets/images/cutscenes/another_street.pxo": "6e18f32ee5e2fb3a6c4a0b1dbaf2509f",
"assets/assets/images/cutscenes/basement_man.png": "53416ca0b1578ade9b1acd496154e63f",
"assets/assets/images/cutscenes/basement_man.pxo": "12dd13ed61d6a4b683596fcae8c76120",
"assets/assets/images/cutscenes/cafe.png": "8ef6f8fbf31cb64c60a064e89400be36",
"assets/assets/images/cutscenes/cafe.png.png": "805d899ceda4b34af500677ab3dec115",
"assets/assets/images/cutscenes/cafe.png.pxo": "6b070d01ae4bfe7cc5fd04fdbabbdf80",
"assets/assets/images/cutscenes/elevator.png": "6d0e7cb47f8cf3f72222417c4e687577",
"assets/assets/images/cutscenes/elevatoranim.png": "64b26f5f93f8464e07388a1bddc307a9",
"assets/assets/images/cutscenes/elevatoranim.pxo": "4cf290848a33bbb9797645eaf7faf200",
"assets/assets/images/cutscenes/office.png": "6802e2958c6c43f06ad252e9b90f2ae4",
"assets/assets/images/cutscenes/office_place.png": "64abba5f9e1f50a9141da7a443ecdf1b",
"assets/assets/images/cutscenes/office_place.pxo": "0e8cb7e16e82e55417c458fa7aab0d04",
"assets/assets/images/cutscenes/office_place1.png": "20d2e6cb6a258419b924eae99d497ca0",
"assets/assets/images/cutscenes/office_place1.pxo": "89f775753891e1fa214956c9f17fd2b4",
"assets/assets/images/cutscenes/office_place12.png": "75e4a3970636240e2eb8fcbca9b9b8b7",
"assets/assets/images/cutscenes/office_place2.png": "20d2e6cb6a258419b924eae99d497ca0",
"assets/assets/images/cutscenes/office_place2.pxo": "c564d4762f5021a197ebd732f3380147",
"assets/assets/images/cutscenes/player_house.png": "016fc2590fb782a8e8d7b32fcbfb86f5",
"assets/assets/images/cutscenes/player_house.png.png": "166d0da64e7610045964a31ed4297331",
"assets/assets/images/cutscenes/player_house.png.pxo": "41dd23a946dd93e21629fd5d3f18abc4",
"assets/assets/images/cutscenes/road_three.png": "9394fd86f5021f3895e1a448b771218a",
"assets/assets/images/cutscenes/shop_one.png": "f26b3903dfbe91715e2e6a892eaa1b02",
"assets/assets/images/cutscenes/shop_one.pxo": "97d82492e9ed872f744cd1df97037ddf",
"assets/assets/images/cutscenes/shop_one1.pxo": "4a2c80d6412bb11afae5f374cdbbb4a5",
"assets/assets/images/cutscenes/sleep.png": "2b420d661580afae5ee246e3a9059db7",
"assets/assets/images/cutscenes/sleep.pxo": "51d88b66c62c9c289030861012ae1c3e",
"assets/assets/images/cutscenes/startscreen.png": "10f2ae5ca1d7db7a16338c8430dcc387",
"assets/assets/images/cutscenes/street.png": "f7e521b76db223858e407096f7935654",
"assets/assets/images/cutscenes/street.pxo": "a63d1756076643251c1d55d77deb4f64",
"assets/assets/images/hadel.png": "ad7e49f076df06e4eb326e8303e42886",
"assets/assets/images/hadel.pxo": "4c83ca5baade8c24c04d46d06e732a1a",
"assets/assets/images/hadel_dead.png": "7bf21b23477337898984ab53ac02b164",
"assets/assets/images/hadel_dead.pxo": "4101cce0cc7b291950aa81b460b68573",
"assets/assets/images/hadel_head.png": "468661d8572611e61becdb239c125119",
"assets/assets/images/hadel_head.pxo": "74497142f1289856b21238b409151268",
"assets/assets/images/hamza_head.png": "e029f106fad1154c27f5fd899ecbb931",
"assets/assets/images/hamza_head.pxo": "a1616d8731bf55bb4125b192130dabd6",
"assets/assets/images/Jumpscare.png": "2b2cfe7230c687e9c17de9c6a8aff52f",
"assets/assets/images/jumpscare2.png": "b6dbfb57aa9b96a2838c74d701fdb36d",
"assets/assets/images/jumpscare2.pxo": "63c17c25cfbfe82689ae7a91a6103bfe",
"assets/assets/images/Mitchell.png": "ed5d51848ef111335cdb07862e04a9b7",
"assets/assets/images/Mitchell.pxo": "00dbfc90ed3a056698ad2714b941eb70",
"assets/assets/images/Mitchell_head.png": "ce0356d4e01c3865e4bdc1693e466629",
"assets/assets/images/Mitchell_head.pxo": "02879e0eb48802541a83dcacff74f08c",
"assets/assets/images/mother.png": "5a7022fca5fd9a2f9dbbc53881796282",
"assets/assets/images/mother.pxo": "a863f8a68922a2d12a45820ad1e332eb",
"assets/assets/images/mother_head.png": "8d1a14cbc83b5fdf3730028f40680f92",
"assets/assets/images/mother_head.pxo": "872241740d941fa690472759e421de1c",
"assets/assets/images/office.png": "6802e2958c6c43f06ad252e9b90f2ae4",
"assets/assets/images/recep.png": "26f17ac344289d873ee85598670bc483",
"assets/assets/images/recep.pxo": "39db05d97e3229a88016377250b5b89e",
"assets/assets/images/reception.png": "f2f198031ed7d134e2be7b965bdbb6b7",
"assets/assets/images/reception.png.png": "0a34154a2ee8a1fdba65722bbb08462d",
"assets/assets/images/reception.png.pxo": "8ccbfec0d70563c626c81217514d4092",
"assets/assets/images/receptiongrid.png": "fb6b4032513c3d5fa89965cbdea1d4a3",
"assets/assets/images/recep_head.png": "80e96772792e4bec0cf568ed1bf075da",
"assets/assets/images/recep_head.pxo": "6dbae5d6c1648413fa8b73cbac5ac0df",
"assets/assets/images/Sara.png": "e5e0ee9c921f0d7bdbbe48767790de92",
"assets/assets/images/Sara.pxo": "496e4fd7857a4807624749b8fc66e3e2",
"assets/assets/images/startscreen.png": "6dc35854ea6ac160742eb5c22d62a3d9",
"assets/assets/images/startscreen.pxo": "c084d3a272f1b514c09c0907d037520a",
"assets/assets/images/Terrain/BIGBRICKS.png": "3efc1f9be85bd37e902d872ee496aaac",
"assets/assets/images/Terrain/BIGLEAVES.png": "28faafe3243905786767536e2281a21e",
"assets/assets/images/Terrain/BIGSQUARES.png": "7556ba68a1b7307394c1cea17a11e57d",
"assets/assets/images/Terrain/BIGTRUNK.png": "19d9a2f3fa606be76731a3beeecb9dad",
"assets/assets/images/Terrain/BIGWINDOW.png": "77206c0b89ac7b92e5c5afd86f18df91",
"assets/assets/images/Terrain/black.png": "ff9683dddc0cd270d6194691bedf72af",
"assets/assets/images/Terrain/BRICKS.png": "c61162a83a528cf216121c7e529dc5c9",
"assets/assets/images/Terrain/BRICKSBOTLEFT.png": "da00e7dad6d5a83242501440f913a9d0",
"assets/assets/images/Terrain/BRICKSBOTMID.png": "32736a8d5b1634331b9491484211f2e8",
"assets/assets/images/Terrain/BRICKSBOTRIGHT.png": "63bacb7c2503b13bdcddec2014529dfd",
"assets/assets/images/Terrain/BRICKSTOPLEFT.png": "5e62392048868be9c2ae5275678490a3",
"assets/assets/images/Terrain/BRICKSTOPRIGHT.png": "5e679fe597016f6869daa81e6b2827fa",
"assets/assets/images/Terrain/Brick_wall.png": "0c5d94debd63a68eb3a347d1a8ad6830",
"assets/assets/images/Terrain/Brick_Wall_Cracked.png": "94df778533e0ac59a7894e700b06afdc",
"assets/assets/images/Terrain/CASTLEBRICKS.png": "e6bef1bd8b67b5c37cfe9b658287865a",
"assets/assets/images/Terrain/CHESS.png": "734d8c71d57dd7a7fb603e12277540f6",
"assets/assets/images/Terrain/CLAYBRICKS.png": "9415a01bb25c7575a10d4087c7f5bca2",
"assets/assets/images/Terrain/CREAKYDOOR.png": "f62986882bacee8edcf8226ab367affc",
"assets/assets/images/Terrain/CREAKYWOOD.png": "426b5d8cb8865b4d2228002b21e66349",
"assets/assets/images/Terrain/CROSSCUBE.png": "5f9ac37640d1c1ba81e8cde767f3ea25",
"assets/assets/images/Terrain/CROSSWALL.png": "7da3dfc0aafbeb308f06ab964bf74072",
"assets/assets/images/Terrain/DARKWOOD.png": "3df85a2122335573e80e6c6c43e408d2",
"assets/assets/images/Terrain/Dehydrated_Earth.png": "50f4f4bc9392ea246af20f0f11de8322",
"assets/assets/images/Terrain/DENTWALL.png": "95d6c481a11301c54b0a5656b6f5178c",
"assets/assets/images/Terrain/DIRT.png": "227a408484d40604ba5036bd6065cc30",
"assets/assets/images/Terrain/DIRTHEXAGONS.png": "fd2e4eddde99e998a7b4288af4c6973d",
"assets/assets/images/Terrain/Dirty_Mossy_Tiles.png": "1a3e599b5889594dc0c7d06dc98643c9",
"assets/assets/images/Terrain/Dirt_Road.png": "66886d1f149cf91c93ca23102671e116",
"assets/assets/images/Terrain/DOUBLELIGHTS.png": "fe19fcca51411f99a15f162d14d27414",
"assets/assets/images/Terrain/DUNGEONBRICKS.png": "6f91ca51c1f4e763434b764d87285526",
"assets/assets/images/Terrain/DUNGEONCELL.png": "22c54dbe81a646538725c316b410f4cf",
"assets/assets/images/Terrain/FLATSTONES.png": "6786d12452d3f43db38ea3b6097da952",
"assets/assets/images/Terrain/GARAGE.png": "d1500398f340296b1ebd4efa9d77021b",
"assets/assets/images/Terrain/Glowing_Square_Tile.png": "8125bbcbda36e5fcc38aeddb0f1987ce",
"assets/assets/images/Terrain/GOLDROCKS.png": "1d297d2ad2b78f722613f0dcc65f1f8c",
"assets/assets/images/Terrain/GOOBRICKS.png": "cc6c2aba347d547839215b3caa47137b",
"assets/assets/images/Terrain/Grass.png": "74220463d488abd94dc84228f6606b1a",
"assets/assets/images/Terrain/GRAYROCKS.png": "73f57e9417b7eb197f1c43f5df67b410",
"assets/assets/images/Terrain/GRAYWALL.png": "49ce8d12f5924f006120fb322909e63b",
"assets/assets/images/Terrain/Green_Wall_Rock.png": "b2ee78f9a6b4931c4c56e54d57ed88a4",
"assets/assets/images/Terrain/HEXAGONS.png": "a7a28e2ce071e448b026edd0391a1ea2",
"assets/assets/images/Terrain/HIGHTECH.png": "4e0c38b630cd8a0f5ecf99924dcd13c8",
"assets/assets/images/Terrain/HIGHTECHWALL.png": "c221ee1871bef2fc14bb9d06a6f8ffd6",
"assets/assets/images/Terrain/ICEYROCKS.png": "262b7cb1f0f14311197a65c6ab06a2fe",
"assets/assets/images/Terrain/LAVA.png": "d6e8156e185be8f8d292a05acc2cad2d",
"assets/assets/images/Terrain/LAVAROCKS.png": "5df6b762f8793e7d87e9128948583945",
"assets/assets/images/Terrain/LONGLIGHTS.png": "ad804d8239faea67f861ec6c5fa7c287",
"assets/assets/images/Terrain/Magma_Floor.png": "171679293ecbcb26900343cbe8dee8e2",
"assets/assets/images/Terrain/METALTILE.png": "6d9d666c73f61fcd57d93268d11258e0",
"assets/assets/images/Terrain/Metal_Floor.png": "30a61185c197b60fabefb40ec10b0464",
"assets/assets/images/Terrain/OFFICEDOOR.png": "7e93f96b34482ff69351c1bcc6cfe84c",
"assets/assets/images/Terrain/PATHROCKS.png": "1922cac1198098a22ce9f5f174f4dfff",
"assets/assets/images/Terrain/PAVEMENT.png": "8b88b7fd85e68e53d8ab274e70c188da",
"assets/assets/images/Terrain/PIPES.png": "7edc92fc2d293c9f238289105fcdf42b",
"assets/assets/images/Terrain/PORCELAINBRICKS.png": "8b01363d30eabc25203f104a9fb51dde",
"assets/assets/images/Terrain/RAPIDS.png": "5784fed87e23ea819182c108e44a4fed",
"assets/assets/images/Terrain/REDBRICKS.png": "4ec5c9375fc523c25181fc964f452b7f",
"assets/assets/images/Terrain/Rocky_Road.png": "af8bd0921fae08bb7bd5dd999001c3ce",
"assets/assets/images/Terrain/ROUNDBRICKS.png": "59fff790b59e4ce38ab3cfbe9ba2ec86",
"assets/assets/images/Terrain/SAND.png": "3f7ad2fbf8d8c9618bc398c105611a23",
"assets/assets/images/Terrain/SANDMARKS.png": "26b07a46bb4916603afe88ee6a8d8bb5",
"assets/assets/images/Terrain/Sky%2520Platform%2520Deco%2520Set.png": "a4030f179f8b358a322de4f29a7262b1",
"assets/assets/images/Terrain/SLIMBRICKS.png": "caceba408822a13cc01344d87bc4195f",
"assets/assets/images/Terrain/SLIMROCKS.png": "1ea44f876b4c4de2e2350205330adf3c",
"assets/assets/images/Terrain/SNOW.png": "51456aa2036d19353fc6bd313d300f1d",
"assets/assets/images/Terrain/snow_nature_tileset.png": "a348c30b5ae5e01544f351bcc593f37f",
"assets/assets/images/Terrain/SPOOKYDOOR.png": "8a8ef423f495f4cf19d1bb0a871912c8",
"assets/assets/images/Terrain/STARWALLA.png": "4902f411e8d9b33e8510b7db41a21891",
"assets/assets/images/Terrain/STARWALLB.png": "5f362d2f3ebbbd02f53e86979dca2ef4",
"assets/assets/images/Terrain/STORAGE.png": "5e921273e5421e77081ed317d63bc30e",
"assets/assets/images/Terrain/SUPPORT.png": "38cf5c5e9e74e0781ae33d2f6f66da35",
"assets/assets/images/Terrain/TALLGRASS.png": "a5d5a32f471687e2e750e9fd6077a4b1",
"assets/assets/images/Terrain/TECHWALLA.png": "d48f376a97623a35d5864b2c7f8ddb15",
"assets/assets/images/Terrain/TECHWALLB.png": "3d1f54975ea47bc37e4fad809920d316",
"assets/assets/images/Terrain/Tilemap.png": "ef709f6bdb22ca2385d4eace28902403",
"assets/assets/images/Terrain/tilesetOpenGameBackground.png": "2377092f2faabbd35ec138da466a7afb",
"assets/assets/images/Terrain/TINYLEAVES.png": "1de651c58ff50be4c64b86e2e21dae21",
"assets/assets/images/Terrain/TINYLIGHTS.png": "30a1dd23109b4d1f5dcfc0e22fa20510",
"assets/assets/images/Terrain/TINYSQUARES.png": "8e104ade5ad30f05960840dc2a2443bb",
"assets/assets/images/Terrain/TRUNKS.png": "93683943c82150f55ec3121bba986814",
"assets/assets/images/Terrain/Vinelike_Pattern.png": "ebba2679159b7fb1dd0da2cdfa99a2f6",
"assets/assets/images/Terrain/WATER.png": "a7159a1721896e991795cd281ce1aaa7",
"assets/assets/images/Terrain/WINDOW.png": "f8322770362731a56180a85dda7c723f",
"assets/assets/images/Terrain/WOODA.png": "9e9d2166957337ea051a4775fb6dd238",
"assets/assets/images/Terrain/WOODB.png": "01079e0974aa48976f7449cc940767c9",
"assets/assets/images/Terrain/Wooden_Floor_Horizontal.png": "c4505a941abd2f705a684910b9562b34",
"assets/assets/images/Terrain/Wooden_Floor_Vertical.png": "ac8adce65edc834dad5c610fb477892e",
"assets/assets/images/Terrain/WOODTILE.png": "1cd19dd2c2a054d390de1a2cbbd645bb",
"assets/assets/images/Urban/021e8428-00f1-4dec-8c77-99157f3506a2.png": "0a27724332a138ed59850cb802c22457",
"assets/assets/images/Urban/29141008-4224-47b2-ab5b-1b70bce76a04.png": "2fc17f7b186d00d29fd2da6dacde65b0",
"assets/assets/images/Urban/5edf06d6-df84-4a6e-a53e-48c66e7e4a17.png": "5b9301080d06b18468ab4d42c9b144e6",
"assets/assets/images/Urban/af0a8ff8-eb46-4989-bc5e-991bceeeb6ae.png": "c508ac5a97913c1554a694603a01647b",
"assets/assets/images/Urban/CafeFoodSheet.png": "cf662a99b4ab2c63bb093126774ff73a",
"assets/assets/images/Urban/classic_furnitureset.png": "105dbac21737e09fb2e84a4ba8b96fd1",
"assets/assets/images/Urban/classic_furnitureset_withshadow.png": "7d9edea59ab8ee7517d78fdff2306b70",
"assets/assets/images/Urban/classic_room_door_tiles.png": "f819bf88907d2bd2a96cbcf19ab227c2",
"assets/assets/images/Urban/d4d99e9e-a1d5-4111-8d98-4d497951b9c5.png": "b508409489a29a8fb0defcc8c669ed62",
"assets/assets/images/Urban/fancy_mansion_furnitureset.png": "9860c5d8c4945c9533daa1bc8b9fb5d1",
"assets/assets/images/Urban/fancy_mansion_room_door_tiles.png": "8e9e5a830d8dc485e4d0005e04b7d8ec",
"assets/assets/images/Urban/makeshift_furnitureset.png": "044c93b4b3a9a388fad0c0eb0faeafaf",
"assets/assets/images/Urban/makeshift_room_door_tiles.png": "e8b16852868d848e1ddc0b465cc4246e",
"assets/assets/images/Urban/Office_Buildings_Premade_32x32.png": "79099810dd9d00c5a4e2bbb88363135a",
"assets/assets/images/Urban/Office_BuildingTiles_32x32.png": "def703714c0c5ffa5408316a9f8c3bc6",
"assets/assets/images/Urban/Office_Exterior_32x32.png": "6bf62ba247b47546241d8306eb7d1bc3",
"assets/assets/images/Urban/Office_Exterior_32x32_Shadow.png": "9b5622741ab8758f69f42d240bfc25b1",
"assets/assets/images/Urban/Office_Furniture_32x32.png": "abbf8193727f82b96a9ba7998e2b048a",
"assets/assets/images/Urban/Office_Furniture_32x32_Shadow.png": "28ecbc5ed782e84b0c7e4a477c57f67b",
"assets/assets/images/Urban/Office_Icons_32x32.png": "929a0211ea3872467572fff14bda7e1d",
"assets/assets/images/Urban/Office_Icons_32x32_WhiteOL.png": "bb2977b6b8ffd5663a245453b04ab7bf",
"assets/assets/images/Urban/Office_Terrain_32x32.png": "843ee6743275da62a382871bb6d277d2",
"assets/assets/images/Urban/Office_Walls_32x32.png": "d6134805a189bcccbe112666e98fe3ad",
"assets/assets/images/Urban/Pixel%2520Interiors%252032x32pxl.png": "31754e57b84654814f8ff29861958958",
"assets/assets/images/Urban/professional_kitchen.png": "76e03a2453d3c6323da052905555a699",
"assets/assets/images/Urban/professional_kitchen_room_door_tiles.png": "f62fd9a6ac8ab46b6647cc9323b07960",
"assets/assets/images/Urban/professional_kitchen_withshadows.png": "adb1c0f6906a6d8d795155b8c491ffe3",
"assets/assets/images/Urban/TILESET%2520INDOORS%2520+Bathroom.png": "1951c57d0e65931f897ef8168c3297a0",
"assets/assets/tiles/Alex_16x16.tsx": "435a3ae8caab7bfdc13785fdd991c1a8",
"assets/assets/tiles/begin.tmx": "db9b749d9ba6aa395dcd8fa98675a474",
"assets/assets/tiles/BIGWINDOW.tsx": "3af4d09f85c841aa803cb8e1f6aff9d8",
"assets/assets/tiles/black.tsx": "102c93db7d727f90c18a0fee958f9f1e",
"assets/assets/tiles/BRICKS.tsx": "2db3edfd106f712c8914c7ca864662c1",
"assets/assets/tiles/Brick_wall.tsx": "cb9ff48ad5011249fefff4cfaa287181",
"assets/assets/tiles/Brick_Wall_Cracked.tsx": "57404425b6dd5860b37ba689a16cce34",
"assets/assets/tiles/cafe.tmx": "f0cd4946728333f33ef3e0197d2949ce",
"assets/assets/tiles/CafeFoodSheet.tsx": "35cdf61eab2bf888d3c10145d109e17a",
"assets/assets/tiles/classic_furnitureset.tsx": "4b258a2723a0dd441d4b74b2c4486fd5",
"assets/assets/tiles/classic_room_door_tiles.tsx": "873f22b3cbae44ff32c8368b4bc1a1e2",
"assets/assets/tiles/elevator.tmx": "5255afc3edda9679d9e84df5f5aa5d78",
"assets/assets/tiles/fancy_mansion_furnitureset.tsx": "ee1548eed0da1813e6793ca0d4556f1d",
"assets/assets/tiles/fancy_mansion_room_door_tiles.tsx": "8c35909f49b79ceb779116c33adefc2d",
"assets/assets/tiles/friend_house_basement.tmx": "15124da4d8f6bf64054be02b7ed3300e",
"assets/assets/tiles/friend_house_first.tmx": "89f5090ebb4b5bb420aeceb15211c142",
"assets/assets/tiles/friend_house_ground.tmx": "96266c595fd7aa42eb439ff1def3b16b",
"assets/assets/tiles/makeshift_furnitureset.tsx": "bcf8b22146f70a94070a1809f50ab1d0",
"assets/assets/tiles/makeshift_room_door_tiles.tsx": "6bb9b3c038aa9c0ff25e86d8f72a2a26",
"assets/assets/tiles/morseless.tiled-session": "e37485286a964087e84a9ee43854235e",
"assets/assets/tiles/morseless_maps.tiled-project": "f569bfd3353c5a0faa26a765cae42f0d",
"assets/assets/tiles/morseless_maps.tiled-session": "96952e268eea68b8525a5f99ea73c64f",
"assets/assets/tiles/Office_BuildingTiles_32x32.tsx": "5606f47a74d1366837d075b898348a89",
"assets/assets/tiles/Office_Exterior_32x32.tsx": "a3f24a5d592cbde3f6b19278b48c1368",
"assets/assets/tiles/Office_Furniture_32x32.tsx": "cc2c142e797eb5f0803cfcbf6a59f3dc",
"assets/assets/tiles/office_place.tmx": "aa75d6a6d2403afdea83043f748bef16",
"assets/assets/tiles/Office_Terrain_32x32.tsx": "7152c6a7a158f70809c94f7ca60f0ebe",
"assets/assets/tiles/Office_Walls_32x32.tsx": "07ab7bc23e2972ff066bcf914356baa5",
"assets/assets/tiles/outside_player_house.tmx": "161085543dd5dda698c84a068fc54644",
"assets/assets/tiles/PAVEMENT.tsx": "37ed2e6686a13e08a31eef97c46ef702",
"assets/assets/tiles/Pixel%2520Interiors%252032x32pxl.tsx": "72553fa9b09c6ffefe6e831dd23e6d57",
"assets/assets/tiles/player_house.tmx": "80a5ff0636ca26fb7edeb5464e052cb2",
"assets/assets/tiles/professional_kitchen.tsx": "1db2d61441ef91d6631a169776479b68",
"assets/assets/tiles/reception.tmx": "615cfb3553d1b2fdf0d9ecf5c9dae28d",
"assets/assets/tiles/road_five.tmx": "db69786230c6f5cadc73efe6a9b32ba7",
"assets/assets/tiles/road_four.tmx": "e0e4e20d9b9a74f2aa6f11a9db235880",
"assets/assets/tiles/road_one.tmx": "fbe1c8998fd57d03369568cc8bb21774",
"assets/assets/tiles/road_three.tmx": "6412a976d5a84dfc927cd1e6f7e6c12c",
"assets/assets/tiles/road_two.tmx": "6515c71fcc6c3d7fd22960f8be99c369",
"assets/assets/tiles/schop_one.tmx": "67fd3d6bc42c714fc1c2014461788945",
"assets/assets/tiles/Sky%2520Platform%2520Deco%2520Set.tsx": "fea7c1b5a10b8f7d9f457e1fcd531dd2",
"assets/assets/tiles/sky.tmx": "515de7854481ecc1c3bd9beecaec80a9",
"assets/assets/tiles/SNOW.tsx": "3e6c2be29bc4c38a9529d2096dfea18f",
"assets/assets/tiles/snow_nature_tileset.tsx": "5a8478ac1093e30931c59fc63dc78683",
"assets/assets/tiles/TALLGRASS.tsx": "7252a67c0dd49b86c4fbb542045f8f9f",
"assets/assets/tiles/Tilemap.tsx": "25dc17133c3ef2ca9cfa917a916e7a01",
"assets/assets/tiles/TILESET%2520INDOORS%2520+Bathroom.tsx": "394ebf23501c0fc00c263b7cbd412972",
"assets/assets/tiles/tilesetOpenGameBackground.tsx": "0d6340d7a6735dd83dc72aae7593a171",
"assets/assets/tiles/WOODA.tsx": "595a33e2b25d042c9d24d760eab197b5",
"assets/assets/tiles/Wooden_Floor_Horizontal.tsx": "6834d4b91a4daf6a12a2085b55e6b5cb",
"assets/assets/tiles/Wooden_Floor_Vertical.tsx": "b878d3b94275f082ac724bb58d0bafdf",
"assets/assets/tiles/WOODTILE.tsx": "092c9fd9cdb44752769097fcf3f6884d",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "76cb1609073a762e0a0611bd38d326c4",
"assets/NOTICES": "a977830d7a49c583ca2f8276e33e5151",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"flutter_bootstrap.js": "0047657dc5aa1c11d4e80635b3db05c4",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "da87669808ed622ce2745d1dd73a3fa4",
"/": "da87669808ed622ce2745d1dd73a3fa4",
"main.dart.js": "fdeef6aad2f8253be3ad064b3946d985",
"manifest.json": "63580dcb6955210389b88c03d23171fd",
"version.json": "f8df5e6c558278494168885d8964d96f"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
