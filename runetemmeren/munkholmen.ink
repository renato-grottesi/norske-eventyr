=== munkholmen ===

= landing
~ kart_sted = "munkholmen"
Båten legger til ved den runde steinfestningen på <strong>Munkholmen</strong> midt ute i Trondheimsfjorden. Vinden uler rundt det gamle klostertårnet!
+ [⛪ Gå inn i klostertårnet og møt Munken på Munkholmen! {seier_munk:(Beseiret ✅)}] -> munken
+ [🐙 Utforsk svabergene og fjorddypet rundt holmen!] -> utforsk
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [⛵ Ta båten inn igjen til Ravnkloa i Midtbyen] -> midtbyen.landing

= utforsk
~ temp r = RANDOM(1, 9)
~ temp v = 65
{
- r == 1: ~ v = 45
- r == 2: ~ v = 48
- r == 3: ~ v = 49
- r == 4: ~ v = 65
- r == 5: ~ v = 68
- r == 6: ~ v = 69
- r == 7: ~ v = 70
- r == 8: ~ v = 77
- else:   ~ v = 97
}
Bølgene slår hvitt mot steinmuren på Munkholmen idet en skapning fra fjorden viser seg!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing

= munken
~ mott_munk = true
Midt i den runde borggården står <strong>Broder Magnus</strong> – en høy, hemmelighetsfull munk i mørk hettekappe med en lysende runestav av drivved!
{ seier_munk:
  «Fred og styrke, {navn}! Fjordens skapninger respekterer deg. Ønsker du en ny prøve i bølgesuset?» spør Broder Magnus rolig. # CLASS: speaker-munk
- else:
  «Velkommen ut til Munkholmen, unge runetemmer,» sier Broder Magnus med dyp, rolig røst. # CLASS: speaker-munk
  «I århundrer har klosterbrødrene her ute voktet dypets villeste fabelvesener. Kan laget ditt stå støtt mot stormen fra Trondheimsfjorden, skal du få <strong>Kloster-runen</strong>!» # CLASS: speaker-munk
}
+ [⚔️ Utfordre Munken Broder Magnus til 3-mot-3-duell!] -> start_boss
+ [Gå tilbake til brygga på Munkholmen] -> landing

= start_boss
~ StartBossKamp("Munken Broder Magnus", 69, 77, 97)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
{ kamp_resultat:
  { not seier_munk:
    ~ seier_munk = true
    ~ runekrystaller += 1
    «Havet bøyer seg for klokskapen din, {navn}!» bukker Broder Magnus ærbødig. # CLASS: speaker-munk
    Du mottar <strong>🏆 Kloster-runen (Mesterrune {AntallMesterruner()}/4)</strong> og en klar <strong>Runekrystall</strong>!
  - else:
    «Mesterlig kjempet her ute i havgapet!» smiler Broder Magnus. # CLASS: speaker-munk
  }
}
-> landing
