=== vassfjellet ===

= landing
~ kart_sted = "vassfjellet"
Vinden suser friskt oppe på det snødekte <strong>Vassfjellet</strong> (710 moh.)! Helt øverst på toppen ruver den høye røde og hvite TV-masten mot skyene.
+ [🧌 Gå opp til toppmasten og utfordre Trollkongen på Vassfjellet! {seier_trollkonge:(Beseiret ✅)}] -> trollkongen
+ [🦉 Let i fjellsiden (snøugler, tordenbier, fjellrev og tordenbukker)] -> fjellside_jakt
+ [❄️ Let helt oppe ved snøbreen (jotner, isdrager og norrøne legender!)] -> topp_jakt
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [🛖 Gå ned fjellet til hytta ved Langvannet (Ler)] -> langvannet.landing
+ [🌲 Følg fjellryggen nordover til Bymarka] -> bymarka.landing

= fjellside_jakt
~ temp r = RANDOM(1, 10)
~ temp v = 27
{
- r == 1: ~ v = 9
- r == 2: ~ v = 27
- r == 3: ~ v = 29
- r == 4: ~ v = 36
- r == 5: ~ v = 57
- r == 6: ~ v = 59
- r == 7: ~ v = 66
- r == 8: ~ v = 75
- r == 9: ~ v = 84
- else:   ~ v = 85
}
Mellom snøfonner og einerbusker i fjellsiden på Vassfjellet gnistrer det i snøen!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing

= topp_jakt
~ temp r = RANDOM(1, 6)
~ temp v = 79
{
- r == 1: ~ v = 30
- r == 2: ~ v = 79
- r == 3: ~ v = 80
- r == 4: ~ v = 88
- r == 5: ~ v = 96
- else:   ~ v = 99
}
Oppe i snøføyken ved Vassfjell-toppen ruver en legendarisk skikkelse!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing

= trollkongen
~ mott_trollkonge = true
Rett under den høye TV-masten på toppen av Vassfjellet reiser <strong>Trollkongen Dovre-Brage</strong> seg opp som et levende fjell med mose i skjegget og istapper i kronen!
{ seier_trollkonge:
  «HØ-HØ! Der er jo småtassen {navn} som slo meg! Vil du riste litt snø løs fra fjellet i en ny kamp?» dundrer Trollkongen. # CLASS: speaker-troll
- else:
  «HØ-HØ-HØ! Hvem våger å klatre helt opp til Vassfjell-masten min?!» buldrer Trollkongen så snøen drysser. # CLASS: speaker-troll
  «Jeg bruker denne masten som kløpinne på ryggen! Skal du få <strong>Fjell-runen</strong>, må runesteinene dine tåle full vinterstorm!» # CLASS: speaker-troll
}
+ [⚔️ Utfordre Trollkongen på Vassfjellet til 3-mot-3-duell!] -> start_boss
+ [Trekk deg unna toppmasten] -> landing

= start_boss
~ StartBossKamp("Trollkongen på Vassfjellet", 75, 96, 79)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
{ kamp_resultat:
  { not seier_trollkonge:
    ~ seier_trollkonge = true
    ~ runekrystaller += 1
    «AU-DA! Du er jammen tøffere enn gråstein, {navn}!» skratter Trollkongen og klapper i de digre steinhendene sine. # CLASS: speaker-troll
    Du mottar <strong>🏆 Fjell-runen (Mesterrune {AntallMesterruner()}/4)</strong> og en mektig <strong>Runekrystall</strong>!
  - else:
    «HØ-HØ! For en kamp! Kom tilbake når som helst!» gliser Trollkongen. # CLASS: speaker-troll
  }
}
-> landing
