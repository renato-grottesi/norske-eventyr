=== by

= landing
~ kart_sted = "by"
Du er på torget i Solbyen. Her lukter det nystekt brød og varm smie. ({HjerterTekst()} · 💰 {mynter} {mynter == 1:gullmynt|gullmynter})
+ {hjerter < maks_hjerter and HarMat()} [Spis mat fra sekken ({HjerterTekst()}).]
  -> spis_mat ->
  -> landing
+ [Besøk matbutikken.] -> matbutikk
+ [Besøk våpenhuset.] -> vapenhus
+ [Besøk klesbutikken.] -> klesbutikk
+ [Forlat byen.] -> kryss

= matbutikk
~ kart_sted = "matbutikk"
«Velkommen til matbutikken! Hva kan jeg hjelpe deg med i dag?» # CLASS: speaker-matbutikk
+ {HarMat()} [Selg mat.] -> selge_mat
+ [Kjøp mat.] -> kjope_mat
+ [Gå ut på torget.] -> landing

= selge_mat
«Du har {mynter} {mynter == 1:gullmynt|gullmynter}. Hva har du lyst til å selge?» # CLASS: speaker-matbutikk
+ {epler > 0} [Selg ett eple for 3 gullmynter (du har {epler}).]
  ~ epler--
  ~ mynter += 3
  -> selge_mat
+ {sopp > 0} [Selg én sopp for 5 gullmynter (du har {sopp}).]
  ~ sopp--
  ~ mynter += 5
  -> selge_mat
+ {kjott > 0} [Selg ett kjøttstykke for 7 gullmynter (du har {kjott}).]
  ~ kjott--
  ~ mynter += 7
  -> selge_mat
+ [Ferdig.] -> matbutikk

= kjope_mat
«Du har {mynter} {mynter == 1:gullmynt|gullmynter}. God niste redder livet i kamp!» # CLASS: speaker-matbutikk
{ mynter < 5:
  «Det billigste eplet koster 5 gullmynter, så kom gjerne tilbake når du har tjent litt mer.» # CLASS: speaker-matbutikk
}
+ {mynter >= 5} [Kjøp ett eple (+1 ❤️) for 5 gullmynter (du har {epler}).]
  ~ epler++
  ~ mynter -= 5
  -> kjope_mat
+ {mynter >= 7} [Kjøp én skogssopp (+2 ❤️) for 7 gullmynter (du har {sopp}).]
  ~ sopp++
  ~ mynter -= 7
  -> kjope_mat
+ {mynter >= 11} [Kjøp ett kjøttstykke (+3 ❤️) for 11 gullmynter (du har {kjott}).]
  ~ kjott++
  ~ mynter -= 11
  -> kjope_mat
+ [Tilbake.] -> matbutikk

= vapenhus
~ kart_sted = "vapenhus"
«Velkommen inn i smia, unge kriger!» # CLASS: speaker-vapenhus
«Du har {WeaponsName(weapon)}, {BowName(bow)}, {ShieldName(shield)} og {mynter} {mynter == 1:gullmynt|gullmynter}.» # CLASS: speaker-vapenhus
{ CanUpdate(weapon) or CanUpdate(bow) or CanUpdate(shield):
  «Vil du smi bedre våpen eller skjold?» # CLASS: speaker-vapenhus
}
{ horn > 0:
  «Jeg kjøper også sjeldne monsterhorn til smia for 15 gullmynter stykket!» # CLASS: speaker-vapenhus
}
+ {horn > 0} [Selg ett monsterhorn for 15 gullmynter (du har {horn}).]
  ~ horn--
  ~ mynter += 15
  -> vapenhus
+ {CanUpdate(weapon)} [Oppgrader sverdet til {WeaponsName(UpdateItem(weapon))} for {WeaponPrice(UpdateItem(weapon))} gullmynter.]
  ~ weapon = UpdateItem(weapon)
  ~ mynter -= WeaponPrice(weapon)
  -> vapenhus
+ {CanUpdate(bow)} [Oppgrader buen til {BowName(UpdateItem(bow))} for {WeaponPrice(UpdateItem(bow))} gullmynter.]
  ~ bow = UpdateItem(bow)
  ~ mynter -= WeaponPrice(bow)
  -> vapenhus
+ {CanUpdate(shield)} [Oppgrader skjoldet til {ShieldName(UpdateItem(shield))} for {WeaponPrice(UpdateItem(shield))} gullmynter.]
  ~ shield = UpdateItem(shield)
  ~ mynter -= WeaponPrice(shield)
  -> vapenhus
+ [Gå ut på torget.] -> landing

= klesbutikk
~ kart_sted = "klesbutikk"
«Se på deg! Du ser litt tynnkledd ut for farlige eventyr.» # CLASS: speaker-klesbutikk
«Akkurat nå har du {ClothsName(armour)} og {mynter} {mynter == 1:gullmynt|gullmynter}.» # CLASS: speaker-klesbutikk
{ CanUpdate(armour):
  «Skal det være en sterkere rustning?» # CLASS: speaker-klesbutikk
}
+ {CanUpdate(armour)} [Oppgrader utstyret til {ClothsName(UpdateItem(armour))} for {WeaponPrice(UpdateItem(armour))} gullmynter.]
  ~ armour = UpdateItem(armour)
  ~ mynter -= WeaponPrice(armour)
  -> klesbutikk
+ [Gå ut på torget.] -> landing

= kryss
~ kart_sted = "by"
To veier fører ut fra byporten.
+ [Gå til gressmarken.] -> grasmark.landing
+ [Gå til skogen.] -> skog.landing
