=== karamellriket ===

= landing
~ kart_sted = "karamellriket"
~ mott_karamella = true
Du og Tassen går gjennom vaffelporten inn i det søte Karamellriket!
En liten pepperkakemann snubler i en karamellbekk og fniser.
{
- har_sukkerstjerne:
  Prinsesse Karamella vinker spent fra slottstrappen!
  «Dere fant Sukkerstjernen!» roper hun. # CLASS: speaker-karamella
- not skjold:
  Prinsesse Karamella kommer løpende med gullflettene sine hoppende bak seg.
  «Å, {navn} og Tassen! Så bra at dere kom!» sier Prinsesse Karamella. # CLASS: speaker-karamella
  «Kong Frost tok den lysende Sukkerstjernen min med seg opp til Frosttoppen!» # CLASS: speaker-karamella
  «Hvis dere henter den tilbake, skal dere få den fineste premien i hele Regnbuedalen!» # CLASS: speaker-karamella
  -> fa_skjold
- else:
  «Lykke til på Frosttoppen, {navn} og Tassen! Pass dere for snøballene og froststrålene!» roper Prinsesse Karamella. # CLASS: speaker-karamella
}
-> meny

= fa_skjold
~ skjold = true
Prinsesse Karamella gir deg et stort, blankt <strong>Karamellskjold</strong>!
«Ikke slikk på skjoldet, Tassen!» ler hun. # CLASS: speaker-karamella
«Jeg lover ... kanskje bare et bittelite slikk!» humrer Tassen. # CLASS: speaker-tassen
-> meny

= meny
+ {har_sukkerstjerne} [Gi Sukkerstjernen til Prinsesse Karamella!] -> premie
+ {hjerter < maks_hjerter and mat > 0} [Spis en pannekake!]
  -> spis_snacks ->
  -> meny
+ [Gå videre mot Pingvinbukta.] -> pingvinbukta.landing
+ [Gå tilbake til Trehytta.] -> trehytte.landing

= premie
~ kart_sted = "karamellriket"
⭐ HURRA! Du rekker den glitrende Sukkerstjernen til Prinsesse Karamella!
Hun setter stjernen på toppen av karamellslottet, og regnbue-fyrverkeri lyser opp hele dalen!
«Tusen takk, {navn} og Tassen! Dere er helt fantastiske!» stråler Prinsesse Karamella. # CLASS: speaker-karamella
Hun ruller frem en kongelig vogn med <strong>den store premien deres</strong>:
🏆 <strong>Den Magiske Regnbue-Pokalen</strong> og <strong>Den Evige Godterikisten</strong> som aldri går tom for favorittgodteriet deres!
{ AntallKister() == 3:
  👑 «Og siden du fant ALLE TRE skattekistene i Regnbuedalen, utnevner jeg deg også til Mester-Skattejeger {navn}!» jubler Prinsesse Karamella. # CLASS: speaker-karamella
}
Klink danser robotdansen, glade pingviner roper «Kvakk-plask!», og hele Karamellriket roper i kor:
«HURRA FOR {navn} OG TASSEN!» # CLASS: speaker-tassen

-> END
