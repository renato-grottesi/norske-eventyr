=== korsvika ===

= landing
~ kart_sted = "korsvika"
Du står i fjæra i <strong>Korsvika</strong> på Lade. Bølgene fra Trondheimsfjorden skvulper mot rullesteinene, og ute i fjorden ser du Munkholmen.
+ [🦀 Let blant tang, svaberg og bølger!] -> utforsk
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [🏡 Gå opp til Lilleby] -> lilleby.landing
+ [🏙️ Følg sjøveien inn til Midtbyen] -> midtbyen.landing

= utforsk
~ temp r = RANDOM(1, 8)
~ temp v = 41
{
- r == 1: ~ v = 41
- r == 2: ~ v = 42
- r == 3: ~ v = 45
- r == 4: ~ v = 46
- r == 5: ~ v = 63
- r == 6: ~ v = 65
- r == 7: ~ v = 48
- else:   ~ v = 69
}
Blant tang og salt sjøsprøyt i Korsvika rører noe på seg!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing
