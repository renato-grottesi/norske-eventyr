=== lilleby ===

= oppstart
~ kart_sted = "lilleby"
~ siste_hjem = "lilleby"
~ mott_renato = true
Det er en solfylt morgen hjemme i huset på <strong>Lilleby</strong> i Trondheim!
Ute på trappen står kloke <strong>Renato</strong> med et gammelt lærbelte der <strong>tre tomme runesteiner</strong> gløder i morgensolen.
«God morgen, {navn}! I dag er du gammel nok til å bli en ekte runetemmer!» smiler Renato. # CLASS: speaker-renato
«Med disse tre runesteinene kan du knytte opptil <strong>tre dyr eller norrøne fabelvesener</strong> til laget ditt om gangen. Finner du en fjerde venn, må du slippe én fri tilbake til naturen.» # CLASS: speaker-renato
«Målet ditt er å vinne de <strong>fire Mesterrunene</strong> rundt Trondheim – fra Ordføreren i Midtbyen, Kong Sverre på Sverresborg, Munken på Munkholmen og Trollkongen på Vassfjellet – så du kan delta i den store turneringen ved Nidarosdomen!» # CLASS: speaker-renato
-> velg_starter

= velg_starter
Ute i hagen på Lilleby har fire nysgjerrige dyr kommet helt bort til gjerdet. Hvem velger du som din aller første følgesvenn?
+ [🐝 Markhumle (🌿 Skog – rask og modig, kan utvikle seg helt til Mjød-Dronning!)]
  ~ SettSlot(1, 1)
  Du rekker frem hånden, og en lubben <strong>Markhumle</strong> summer vennlig inn i den første runesteinen din!
  -> etter_starter
+ [🐸 Buttsnutefrosk (🌊 Vann – spretten og seig, kan utvikle seg helt til Trollpadde!)]
  ~ SettSlot(1, 11)
  En spretten <strong>Buttsnutefrosk</strong> tar et kjempehopp opp på skulderen din og knytter seg til den første runesteinen!
  -> etter_starter
+ [🦉 Spurveugle (🌬️ Luft – lynrask jeger, kan utvikle seg helt til Mimirs Nattugle!)]
  ~ SettSlot(1, 21)
  En årvåken <strong>Spurveugle</strong> lander fjærlett på armen din og blunker lurt mens runesteinen lyser opp!
  -> etter_starter
+ [🦊 Rødrev (🔥 Ild – gløgg og smidig, kan utvikle seg helt til Solrev!)]
  ~ SettSlot(1, 31)
  En gløgg <strong>Rødrev</strong> vifter med den hvite haletippen og trykker snuten mot den første runesteinen din!
  -> etter_starter

= etter_starter
«Et strålende valg, {navn}! Her har du også <strong>3 Honningkaker</strong> til å temme ville dyr, <strong>2 varme vafler</strong> og <strong>25 gullmynter</strong>. Kom alltid hjem til Lilleby – eller til hytta ved Langvannet på Ler – når laget ditt trenger hvile!» sier Renato. # CLASS: speaker-renato
-> landing

= etter_tap
~ kart_sted = "lilleby"
~ siste_hjem = "lilleby"
~ HelbredAlle()
🏡 Du kommer pesende hjem til huset på <strong>Lilleby</strong>. Etter en god hvil på rommet og litt varm kakao på kjøkkenet er alle skapningene i runebeltet ditt fullt restituert!
-> landing

= landing
~ kart_sted = "lilleby"
~ siste_hjem = "lilleby"
Du er hjemme på <strong>Lilleby</strong>. Herfra ser du både opp mot Kristiansten festning og ned mot fjorden.
+ [🏡 Hvil inne i huset (helbred alle runesteinene gratis)]
  ~ HelbredAlle()
  Alle følgesvennene dine hviler ut i hagen og får fulle krefter igjen!
  -> landing
+ [🌿 Let etter ville dyr i hagen og langs Ladestien!] -> utforsk
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [🏖️ Gå ned til Korsvika] -> korsvika.landing
+ [🏙️ Gå til Midtbyen] -> midtbyen.landing
+ [🏰 Gå opp til Kristiansten festning] -> kristiansten.landing
+ [🌊 Følg veien østover til Jonsvannet] -> jonsvannet.landing

= utforsk
~ temp r = RANDOM(1, 10)
~ temp v = 1
{
- r == 1: ~ v = 1
- r == 2: ~ v = 2
- r == 3: ~ v = 3
- r == 4: ~ v = 11
- r == 5: ~ v = 12
- r == 6: ~ v = 21
- r == 7: ~ v = 31
- r == 8: ~ v = 52
- r == 9: ~ v = 61
- else:   ~ v = 62
}
Du smyger deg langs syrinhagen og treffer på liv i gresset!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing
