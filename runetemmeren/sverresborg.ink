=== sverresborg ===

= landing
~ kart_sted = "sverresborg"
Du står på den bratte borgklippen på <strong>Sverresborg</strong>, mellom middelalderruinene og den gamle trestavkirken.
+ [👑 Gå frem til borgmuren og møt Kong Sverre! {seier_sverre:(Beseiret ✅)}] -> kong_sverre
+ [🦅 Let etter sjeldne dyr rundt borgruinene!] -> utforsk
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [🏙️ Gå ned til Midtbyen] -> midtbyen.landing
+ [🌲 Følg skogsstien vestover inn i Bymarka] -> bymarka.landing

= utforsk
~ temp r = RANDOM(1, 9)
~ temp v = 6
{
- r == 1: ~ v = 6
- r == 2: ~ v = 8
- r == 3: ~ v = 24
- r == 4: ~ v = 35
- r == 5: ~ v = 56
- r == 6: ~ v = 67
- r == 7: ~ v = 82
- r == 8: ~ v = 83
- else:   ~ v = 86
}
Ved den gamle stavkirken på Sverresborg rører noe magisk på seg!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing

= kong_sverre
~ mott_sverre = true
Oppe på den høyeste klippen på Sverresborg trer skikkelsen av selveste <strong>Kong Sverre</strong> frem i ringbrynjekappe og kongekrone!
{ seier_sverre:
  «Vel møtt igjen på borgen min, {navn}! Vil du prøve krefter mot birkebeinernes fabeldyr enda en gang?» spør Kong Sverre stolt. # CLASS: speaker-sverre
- else:
  «Hør meg, unge utfordrer!» runger Kong Sverre utover dalen. # CLASS: speaker-sverre
  «Jeg bygde Sion borg på denne klippen for over åtte hundre år siden! Vis at du leder følgesvennene dine med en ekte birkebeiners kløkt, så skal <strong>Konge-runen</strong> bli din!» # CLASS: speaker-sverre
}
+ [⚔️ Utfordre Kong Sverre til 3-mot-3-duell!] -> start_boss
+ [Trekk deg tilbake fra borgmuren] -> landing

= start_boss
~ StartBossKamp("Kong Sverre", 82, 58, 87)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
{ kamp_resultat:
  { not seier_sverre:
    ~ seier_sverre = true
    ~ runekrystaller += 1
    «Talt mot storm og kjempet som en høvding, {navn}!» roper Kong Sverre og hever sverdet til hilsen. # CLASS: speaker-sverre
    Du mottar <strong>🏆 Konge-runen (Mesterrune {AntallMesterruner()}/4)</strong> og en lysende <strong>Runekrystall</strong>!
  - else:
    «En verdig seier nok en gang, unge høvding!» sier Kong Sverre. # CLASS: speaker-sverre
  }
}
-> landing
