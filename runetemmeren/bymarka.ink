=== bymarka ===

= landing
~ kart_sted = "bymarka"
Du står dypt inne mellom mosekledde graner og stille skogstjern i <strong>Bymarka</strong>. Her ulmer gammel trollmagi under røttene!
+ [🦉 Utforsk de dype granskogene (ugler, rovdyr og skogsvilt)] -> skog_jakt
+ [🧌 Våg deg ut på den tåkete Trollmyra (padder, troll og drager!)] -> myr_jakt
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [🛡️ Gå østover tilbake til Sverresborg] -> sverresborg.landing
+ [🛖 Følg skogsveien sørover til hytta ved Langvannet (Ler)] -> langvannet.landing
+ [🏔️ Klatre langs fjellryggen opp mot Vassfjellet] -> vassfjellet.landing

= skog_jakt
~ temp r = RANDOM(1, 10)
~ temp v = 26
{
- r == 1: ~ v = 23
- r == 2: ~ v = 26
- r == 3: ~ v = 33
- r == 4: ~ v = 37
- r == 5: ~ v = 51
- r == 6: ~ v = 53
- r == 7: ~ v = 55
- r == 8: ~ v = 58
- r == 9: ~ v = 60
- else:   ~ v = 81
}
Det knekker i tørrkvist mellom de høye trærne i Bymarka!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing

= myr_jakt
~ temp r = RANDOM(1, 10)
~ temp v = 15
{
- r == 1: ~ v = 15
- r == 2: ~ v = 17
- r == 3: ~ v = 28
- r == 4: ~ v = 38
- r == 5: ~ v = 73
- r == 6: ~ v = 74
- r == 7: ~ v = 78
- r == 8: ~ v = 93
- r == 9: ~ v = 94
- else:   ~ v = 10
}
Tåken letter over myra i Bymarka, og et mektig vesen stiger frem!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing
