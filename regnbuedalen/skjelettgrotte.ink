=== skjelettgrotte ===

= landing
~ kart_sted = "skjelettgrotte"
Du og Tassen smyger dere inn i den glitrende Skjelettgrotten!
{
- not skjelett_klart:
  -> mote
- else:
  En haug med blide skjelettbein vinker til dere fra hjørnet.
  «Klakk-klakk! Hei igjen, {navn}!» skrangler skjelettet. # CLASS: speaker-skjelett
  -> meny
}

= mote
~ mott_skjelett = true
KLAKK-KLAKK-KLAKK!
Plutselig hopper to hvite skjeletter med sjørøvertørkle frem bak en lilla krystall! 💀
«BØØ! Ingen får åpne skattekisten vår!» roper sjefsskjelettet – men så snurrer hodeskallen hans baklengs rundt! # CLASS: speaker-skjelett
«Vent litt, nå ser jeg bare min egen rygg!» klager skjelettet. # CLASS: speaker-skjelett
«Haha! Skal vi ta dem, {navn}?» flirer Tassen. # CLASS: speaker-tassen
-> kamp_valg

= kamp_valg
+ {sverd} [Sving Stjernesverdet!] -> angrep_sverd
+ [La Tassen trylle seg til en kjempehammer!] -> angrep_tassen
+ [Spill tromme på ribbeina til skjelettet!] -> angrep_tromme
+ [Løp tilbake til Trehytta.] -> trehytte.landing

= angrep_sverd
SVUSJ! Du svinger Stjernesverdet så gnistene fyker!
{ RANDOM(1, 4) <= 3:
  KLANG! Sverdet treffer skjoldet til skjelettene så de detter i en morsom beinhaug!
  -> seier
- else:
  Skjelettet dukker og dunker deg forsiktig på hodet med en beinpinne! BONK!
  -> skjelett_motangrep
}

= angrep_tassen
«Hammer-tid!» roper Tassen og trylle-forvandler revehalen sin til en kjempehammer! # CLASS: speaker-tassen
{ RANDOM(1, 3) <= 2:
  BONK! Tassen dasker skjelettene så sjørøverhattene deres spretter i taket!
  -> seier
- else:
  Skjelettet kiler Tassen under labben med en fjær så Tassen mister balansen!
  -> skjelett_motangrep
}

= angrep_tromme
KLING-KLANG-KLONK!
Du spiller en rask melodi rett på ribbeina til skjelettet som en xylofon!
«Hahaha! Stopp, det kiler i skjelettmagen min!» skratter skjelettet til alle beina rister fra hverandre! # CLASS: speaker-skjelett
-> seier

= skjelett_motangrep
{ skjold:
  Du holder opp Karamellskjoldet og blokkerer slaget!
  -> kamp_valg
- else:
  ~ hjerter -= 1
  { hjerter > 0:
    Du mister ett hjerte, men er fortsatt klar til kamp!
    + {mat > 0} [Spis en pannekake først!]
      -> spis_snacks ->
      -> kamp_valg
    + [Prøv et nytt angrep!] -> kamp_valg
  - else:
    «Oi, vi trenger pannekakepause!» roper Tassen og løfter deg opp på ryggen! # CLASS: speaker-tassen
    + [Tilbake til Trehytta!] -> trehytte.reddet
  }
}

= seier
~ skjelett_klart = true
«Au! Pass på kneskålen min! Ok, dere vant!» ler skjelettet fra gulvet. # CLASS: speaker-skjelett
Bak skjelettene lyser en mystisk skattekiste av gull!
-> meny

= kiste
~ kiste_grotte = true
~ hjelm = true
~ mat += 1
🧰 KLAKK! Du åpner Skjelettkisten!
Inni finner du en tøff <strong>Vikinghjelm</strong> som beskytter deg i kamp, og en pose med søte <strong>sukkerpannekaker</strong>!
«Den hjelmen kledde deg skikkelig, {navn}!» sier Tassen. # CLASS: speaker-tassen
-> meny

= meny
+ {skjelett_klart and not kiste_grotte} [Åpne den gylne Skjelettkisten!] -> kiste
+ {hjerter < maks_hjerter and mat > 0} [Spis en pannekake!]
  -> spis_snacks ->
  -> meny
+ [Gå videre til den snødekte Pingvinbukta.] -> pingvinbukta.landing
+ [Gå tilbake til Trehytta.] -> trehytte.landing
