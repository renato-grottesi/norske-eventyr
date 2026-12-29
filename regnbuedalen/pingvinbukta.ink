=== pingvinbukta ===

= landing
~ kart_sted = "pingvinbukta"
Her møter det grønne gresset glitrende snø i Pingvinbukta!
{
- not pingvin_klart:
  -> mote
- else:
  Pingvinene sklir glade på magen ned isbakken.
  «Kvakk-plask! Kvakk-plask!» hilser Kaptein Plask høflig. # CLASS: speaker-pingvin
  -> meny
}

= mote
~ mott_pingvin = true
SVISJ! SVISJ! SVISJ!
Ti lubne pingviner med røde toppluer kommer skliende på magen ned en lang issklie! 🐧
Aller først sklir <strong>Kaptein Plask</strong> – og han lander rett oppå en frossen skattekiste med en diger snøball i vingene!
«KVAKK-PLASK!» roper Kaptein Plask barskt og sikter med snøballen! # CLASS: speaker-pingvin
«Pass opp, {navn}! Kaptein Plask er den mest rampete vaktpingvinen til Kong Frost!» advarer Tassen. # CLASS: speaker-tassen
-> kamp_valg

= kamp_valg
+ [Ha snøballkamp mot Kaptein Plask!] -> snoball_kamp
+ {sverd} [Del snøballen i to med Stjernesverdet!] -> sverd_snoball
+ [Be Tassen trylle seg til en kjempepingvin!] -> tassen_pingvin
+ [Gå tilbake til Karamellriket.] -> karamellriket.landing

= snoball_kamp
PLASK! Kaptein Plask kaster kjempesnøballen mot deg!
{ skjold or hjelm:
  Snøballen treffer utstyret ditt så snøen spruter til alle kanter!
  Du ruller en stor snøball tilbake og vipper toppluen av Kaptein Plask – PUFF!
  -> seier
- else:
  { RANDOM(1, 2) == 1:
    Du dukker lynraskt og kaster en snøball rett i toppluen på Kaptein Plask – PUFF!
    -> seier
  - else:
    ~ hjerter -= 1
    BRRR! Snøballen treffer deg midt i fjeset så du får snø i nakken!
    { hjerter > 0:
      Du mister ett hjerte, men rister av deg snøen!
      + {mat > 0} [Spis en varm pannekake!]
        -> spis_snacks ->
        -> kamp_valg
      + [Kast en ny snøball!] -> kamp_valg
    - else:
      «Brrr, altfor kaldt! Hjem til varm kakao!» roper Tassen. # CLASS: speaker-tassen
      + [Tilbake til Trehytta!] -> trehytte.reddet
    }
  }
}

= sverd_snoball
SVUSJ! Kaptein Plask kaster kjempesnøballen, og du kløyver den midt i luften med Stjernesverdet så det regner snøfnugg!
Alle pingvinene måper og klapper med vingene sine!
-> seier

= tassen_pingvin
Tassen blåser seg opp til en gigantisk, oransje pingvin med nebb, vinger og buskete revehale!
«MEGA-PLASK!» brøler Tassen og vagger bortover isen. # CLASS: speaker-tassen
Kaptein Plask mister snøballen av bare overraskelse, ruller rundt på ryggen og klapper begeistret med luffene!
«Kvakk-plask!» ler Kaptein Plask. # CLASS: speaker-pingvin
-> seier

= seier
~ pingvin_klart = true
Kaptein Plask bukker fint og hopper ned fra den frosne skattekisten, mens resten av pingvinene lager en æresport opp mot Frosttoppen!
-> meny

= kiste
~ kiste_pingvin = true
~ varmekappe = true
~ mat += 1
🧰 KNAK! Isen sprekker, og du åpner Pingvinkisten!
Inni ligger en magisk, varm <strong>Flammekappe</strong> som beskytter mot iskulde, pluss en ekstra <strong>pannekake</strong> på termos!
«Ååå, så god og varm!» sier Tassen fornøyd. # CLASS: speaker-tassen
-> meny

= meny
+ {pingvin_klart and not kiste_pingvin} [Åpne den frosne Pingvinkisten!] -> kiste
+ {hjerter < maks_hjerter and mat > 0} [Spis en pannekake!]
  -> spis_snacks ->
  -> meny
+ [Klatre opp til Frosttoppen!] -> frosttoppen.landing
+ [Gå til Karamellriket.] -> karamellriket.landing
+ [Gå til Skjelettgrotten.] -> skjelettgrotte.landing
