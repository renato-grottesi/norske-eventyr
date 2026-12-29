=== jonsvannet ===

= landing
~ kart_sted = "jonsvannet"
Du står ved bredden av det store, blanke <strong>Jonsvannet</strong>. Mellom sivbuktene og de mørke furuholmene plasker både frosker, kjempegjedder og eldgamle vannvetter!
+ [🐸 Let i sivbukta (frosker, padder, øyenstikkere og ørret)] -> siv_jakt
+ [🌊 Speid ut over Stordypet (pansergjedde, Nøkken og sjøorm!)] -> dyp_jakt
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [🏡 Gå tilbake til Lilleby] -> lilleby.landing
+ [🏰 Gå opp til Kristiansten festning] -> kristiansten.landing
+ [🛖 Følg skogsveien sørover til hytta ved Langvannet (Ler)] -> langvannet.landing

= siv_jakt
~ temp r = RANDOM(1, 7)
~ temp v = 13
{
- r == 1: ~ v = 5
- r == 2: ~ v = 13
- r == 3: ~ v = 14
- r == 4: ~ v = 19
- r == 5: ~ v = 20
- r == 6: ~ v = 43
- else:   ~ v = 47
}
Sivet rasler langs vannkanten i Jonsvannet!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing

= dyp_jakt
~ temp r = RANDOM(1, 5)
~ temp v = 76
{
- r == 1: ~ v = 47
- r == 2: ~ v = 50
- r == 3: ~ v = 76
- r == 4: ~ v = 95
- else:   ~ v = 100
}
Vannflaten på Jonsvannet bobler og slår tunge bølger mot land!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing
