=== kristiansten ===

= landing
~ kart_sted = "kristiansten"
Du står oppe ved de hvite murene og gamle kanonene på <strong>Kristiansten festning</strong>, med utsikt over hele Trondheim!
+ [🧱 Utforsk festningsvollene og de mørke steingangene!] -> utforsk
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [🏡 Gå ned stien til Lilleby] -> lilleby.landing
+ [🏙️ Gå ned bakken til Midtbyen] -> midtbyen.landing
+ [🌊 Følg stien østover mot Jonsvannet] -> jonsvannet.landing

= utforsk
~ temp r = RANDOM(1, 9)
~ temp v = 16
{
- r == 1: ~ v = 4
- r == 2: ~ v = 7
- r == 3: ~ v = 16
- r == 4: ~ v = 22
- r == 5: ~ v = 25
- r == 6: ~ v = 34
- r == 7: ~ v = 72
- r == 8: ~ v = 91
- else:   ~ v = 89
}
Mellom steinmurene og de hemmelige gangene på Kristiansten glimter to øyne i skumringen!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing
