=== veikryss

= landing
~ kart_sted = "veikryss"
Du står i veikrysset midt i dalen. ({HjerterTekst()})
-> kryss

= mann
~ kart_sted = "veikryss"
{mann == 1: Ved veikrysset står en gammel mann i en blå kappe og venter ved et bål.}
* «Hvem er du?» # CLASS: speaker-oliver
  -> gammel_mann.hvem
* «Hvem er jeg?» # CLASS: speaker-oliver
  -> gammel_mann.du
* «Hva skal jeg gjøre?» # CLASS: speaker-oliver
  -> gammel_mann.gjore
+ {gammel_mann.hvem and gammel_mann.du and gammel_mann.gjore} «Ha det!» # CLASS: speaker-oliver
  -> hadet

= hadet
«Lykke til på ferden, {navn}!» # CLASS: speaker-renato
«Vent litt!» # CLASS: speaker-renato
«Det er farlig å gå alene der ute. Ta dette sverdet med deg.» # CLASS: speaker-renato
Du fikk et tresverd!
~ weapon = QWood
-> kryss

= kryss
~ kart_sted = "veikryss"
Tre veier møtes her ved veikrysset.
+ {hjerter < maks_hjerter and HarMat()} [Spis mat for å samle krefter ({HjerterTekst()}).]
  -> spis_mat ->
  -> kryss
+ [Gå til gressmarken.] -> grasmark.landing
+ [Gå til skogen.] -> skog.landing
+ [Gå mot festningen.] -> festning.landing

=== gammel_mann

= hvem
«Jeg er Renato, en gammel og klok veiviser som passer på disse stiene.» # CLASS: speaker-renato
-> veikryss.mann

= du
«Du heter {navn}, og du er Solrikets utvalgte helt!» # CLASS: speaker-renato
«Du har visst sovet lenge i kildegrotten og mistet hukommelsen.» # CLASS: speaker-renato
-> veikryss.mann

= gjore
«Du må beseire den onde mørkekongen Morok i slottet og befri prinsesse Aurora.» # CLASS: speaker-renato
«Men vær forsiktig – samle mat, skaff deg bedre utstyr i Solbyen, og bygg opp styrken din først!» # CLASS: speaker-renato
-> veikryss.mann
