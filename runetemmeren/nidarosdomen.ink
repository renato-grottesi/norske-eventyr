=== nidarosdomen ===

= landing
~ kart_sted = "nidarosdomen"
Du står foran den mektige steinveggen og det glødende rosevinduet på <strong>Nidarosdomen</strong>. Høyt oppe rundt spirene kretser ravner og tårnugler! (🏆 Mesterruner: {AntallMesterruner()}/4)
+ {AntallMesterruner() < 4} [🚪 Prøv å åpne porten til Den Skjulte Runehallen] -> lukket_hall
+ {AntallMesterruner() >= 4} [🏆 Tre inn i Den Skjulte Runehallen for Mesterskapsfinalen!] -> finale_hall
+ [🦉 Let blant steinspirene og parken rundt Nidarosdomen!] -> utforsk
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [🏙️ Gå tilbake over brua til Midtbyen] -> midtbyen.landing
+ [🛖 Følg kongeveien sørover til hytta ved Langvannet (Ler)] -> langvannet.landing

= lukket_hall
På den tunge eikeporten ved Nidarosdomen lyser fire runde fordypninger i steinen. Du har satt på plass <strong>{AntallMesterruner()} av 4 Mesterruner</strong>:
{ not seier_ordforer:
  • Du mangler <strong>By-runen</strong> fra Ordfører Berit i <strong>Midtbyen</strong>.
}
{ not seier_sverre:
  • Du mangler <strong>Konge-runen</strong> fra Kong Sverre på <strong>Sverresborg</strong>.
}
{ not seier_munk:
  • Du mangler <strong>Kloster-runen</strong> fra Munken Broder Magnus på <strong>Munkholmen</strong>.
}
{ not seier_trollkonge:
  • Du mangler <strong>Fjell-runen</strong> fra Trollkongen på <strong>Vassfjellet</strong>.
}
-> landing

= utforsk
~ temp r = RANDOM(1, 7)
~ temp v = 25
{
- r == 1: ~ v = 25
- r == 2: ~ v = 30
- r == 3: ~ v = 82
- r == 4: ~ v = 83
- r == 5: ~ v = 90
- r == 6: ~ v = 92
- else:   ~ v = 98
}
Mellom klebersteinssøylene ved Nidarosdomen blafrer et eldgammelt runesymbol!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing

= finale_hall
~ mott_erkemester = true
De fire Mesterrunene dine gløder i kor, og en skjult trapp åpner seg ned til den opplyste <strong>Runehallen under Nidarosdomen</strong>!
Langs veggene står både Renato, Ordfører Berit, Kong Sverre, Broder Magnus – og til og med Trollkongen som kikker inn gjennom et stort buevindu!
Midt på gulvet står <strong>Erkevokteren av Nidaros</strong> i gyllen runekappe.
«Velkommen, {navn} fra Lilleby!» runger Erkevokteren. # CLASS: speaker-erke
«Du har samlet alle fire Mesterruner i Trøndelag! Nå gjenstår bare den aller siste prøven mot de tre mektigste fabelvesenene fra norrøn tid!» # CLASS: speaker-erke
+ [⚔️ Start den store Mesterskapsfinalen!] -> start_finale
+ [Forbered laget litt mer først] -> landing

= start_finale
~ StartBossKamp("Erkevokteren av Nidaros", 90, 99, 100)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
{ kamp_resultat:
  ~ seier_turnering = true
  ~ HelbredAlle()
  🏆 <strong>GRATULERER, STORMESTER!</strong>
  Klokkene i Nidarosdomen ringer høyt over hele Trondheim!
  «Utrolig! Du og de tre følgesvennene dine har beseiret både Sleipnir, Fenris og Midgardsormens ætling!» utbryter Erkevokteren og rekker deg <strong>Den Gylne Stormester-Kronen av Nidaros</strong>! # CLASS: speaker-erke
  «Helt rått, {navn}! Du er offisielt Trøndelags største runetemmer!» jubler Renato, mens Ordfører Berit hever kaffekoppen i en skål! # CLASS: speaker-renato
  + [🌍 Fortsett å utforske Trondheim og temme flere skapninger!] -> landing
  + [🎉 Avslutt eventyret som Stormester av Trondheim!] -> slutt
- else:
  -> landing
}

= slutt
 Solen glitrer over Trondheimsfjorden, Nidelva, Lilleby, Vassfjellet og Langvannet – og sammen med de tre trofaste vennene i runebeltet ditt er <strong>{navn}</strong> klar for nye eventyr!
-> END
