=== midtbyen ===

= landing
~ kart_sted = "midtbyen"
Du står midt i <strong>Midtbyen</strong> mellom de fargerike bryggene langs Nidelva, Torget og fiskebrygga på Ravnkloa. (💰 {mynter} gullmynter · 🏆 Mesterruner: {AntallMesterruner()}/4)
+ [🏛️ Gå inn i Rådhuset og utfordre Ordføreren! {seier_ordforer:(Beseiret ✅)}] -> radhuset
+ [🧇 Besøk Bakeriet og Runeboden på Torget] -> butikk
+ [🐟 Utforsk elvebredden langs Nidelva!] -> elvekamp
+ [⛵ Ta båten fra Ravnkloa ut til Munkholmen] -> bat_munkholmen
+ [⛪ Gå over brua til Nidarosdomen] -> nidarosdomen.landing
+ [🏡 Gå til Lilleby] -> lilleby.landing
+ [🏖️ Gå ut til Korsvika] -> korsvika.landing
+ [🏰 Gå opp bakken til Kristiansten festning] -> kristiansten.landing
+ [🛡️ Gå vestover opp til Sverresborg] -> sverresborg.landing

= bat_munkholmen
{ AntallRuner() < 2:
  Skipperen på Ravnkloa rister vennlig på hodet:
  «Det blåser friskt ute på Trondheimsfjorden i dag, {navn}! Tem minst <strong>to skapninger</strong> i runebeltet ditt før jeg frakter deg ut til Munkholmen.» # CLASS: speaker-renato
  -> landing
- else:
  ⛵ Du går om bord i båten på Ravnkloa og krysser bølgene ut til Munkholmen!
  -> munkholmen.landing
}

= butikk
På Torget dufter det nystekte vafler, honningkaker og gammel runemagi. Du har <strong>{mynter} gullmynter</strong>.
«Velkommen til Torget! Trenger laget ditt forsyninger eller sterkere runer?» spør kremmeren. # CLASS: speaker-butikk
+ {mynter >= 8} [🧇 Kjøp en varm Trøndervaffel (+22 ❤️ i kamp) for 8 mynter (du har {vafler})]
  ~ mynter -= 8
  ~ vafler += 1
  -> butikk
+ {mynter >= 10} [🍯 Kjøp en Honningkake (temmer ville dyr) for 10 mynter (du har {honningkaker})]
  ~ mynter -= 10
  ~ honningkaker += 1
  -> butikk
+ {mynter >= 28} [✨ Kjøp magisk Gullhonning (høy sjanse på sjeldne fabelvesener!) for 28 mynter (du har {gullhonning})]
  ~ mynter -= 28
  ~ gullhonning += 1
  -> butikk
+ {mynter >= 45} [💎 Kjøp en Runekrystall (utvikler et dyr med én gang!) for 45 mynter (du har {runekrystaller})]
  ~ mynter -= 45
  ~ runekrystaller += 1
  -> butikk
+ {belte_bonus == 0 and mynter >= 60} [🔮 Oppgrader runebeltet med Sølvruner (+5 maks ❤️ og +2 styrke til alle!) for 60 mynter]
  ~ mynter -= 60
  ~ belte_bonus = 1
  ~ HelbredAlle()
  Runebeltet ditt gnistrer i sølv – alle følgesvennene dine ble sterkere!
  -> butikk
+ {belte_bonus == 1 and mynter >= 120} [👑 Oppgrader runebeltet med Gullruner (+10 maks ❤️ og +4 styrke til alle!) for 120 mynter]
  ~ mynter -= 120
  ~ belte_bonus = 2
  ~ HelbredAlle()
  Runebeltet ditt stråler i rent gull!
  -> butikk
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall nå (du har {runekrystaller})]
  -> bruk_runekrystall ->
  -> butikk
+ [Tilbake til Midtbyen] -> landing

= elvekamp
~ temp r = RANDOM(1, 5)
~ temp v = 44
{
- r == 1: ~ v = 44
- r == 2: ~ v = 54
- r == 3: ~ v = 62
- r == 4: ~ v = 63
- else:   ~ v = 64
}
Nede ved trebryggene langs Nidelva plasker det i strømmen!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing

= radhuset
~ mott_ordforer = true
Inne på det staselige kontoret i Rådhuset sitter <strong>Ordfører Berit</strong> – en kraftig, myndig dame med tykke briller på nesen, blankt ordførerkjede rundt halsen og en diger kaffekopp i hånden!
{ seier_ordforer:
  «Se der kommer mesteren fra Lilleby, jo! Du har allerede fått By-runen min, men vil du ha en treningskamp til mellom kommunemøtene?» humrer Ordfører Berit og dytter brillene på plass. # CLASS: speaker-ordforer
- else:
  «Jaså, er det {navn} som vil ha <strong>By-runen</strong>?» sier Ordfører Berit og retter på brillene sine. # CLASS: speaker-ordforer
  «Ingen får Mesterrunen i Trondheim kommune uten å slå vaktlaget mitt! Vent bare til jeg har satt fra meg kaffekoppen!» # CLASS: speaker-ordforer
}
+ [⚔️ Utfordre Ordfører Berit til 3-mot-3-duell!] -> start_boss
+ [Gå ut på Torget igjen] -> landing

= start_boss
~ StartBossKamp("Ordfører Berit", 63, 44, 92)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
{ kamp_resultat:
  { not seier_ordforer:
    ~ seier_ordforer = true
    ~ runekrystaller += 1
    «Dæven døtte, det var imponerende lagarbeid, {navn}!» ler Ordfører Berit så brillene dugger. # CLASS: speaker-ordforer
    Hun overrekker deg <strong>🏆 By-runen (Mesterrune {AntallMesterruner()}/4)</strong> og en glitrende <strong>Runekrystall</strong>!
  - else:
    «Du holder formen skarp, ser jeg! Godt kjempet!» smiler Ordfører Berit. # CLASS: speaker-ordforer
  }
}
-> landing
