LIST TargetsSkog = TSBEGIN, TSSOPP, TSVILLSVIN, TSHJORT, TSEPLE, TSEND

=== skog

= landing
~ kart_sted = "skog"
{&Du vandrer dypt inn mellom høye furutrær i skogen.|Solstrålene skinner gjennom løvtaket mens du smyger deg frem på skogsstien.|Det rasler i buskene rundt deg i den tette skogen.}
~ target = TargetsSkog(RANDOM(LIST_VALUE(TSBEGIN)+1, LIST_VALUE(TSEND)-1))
{
- target == TSSOPP:
  -> ny_sopp
- target == TSVILLSVIN:
  -> ny_villsvinn
- target == TSHJORT:
  -> ny_hjort
- else:
  -> ny_eple
}

= ny_sopp
🍄 Du får øye på en sopp ved en mosegrodd trestamme.
{ RANDOM(1, 10) > 8:
  Å nei! Soppen har hissige røde prikker – den er giftig, så du lar den stå.
- else:
  Du plukker en fin og smakfull {&steinsopp|sjampinjong|traktkantarell|kantarell|piggsopp|skrubb}.
  ~ sopp++
}
-> kryss

= ny_villsvinn
🐗 Plutselig bykser et villsvin frem fra krattet,
{ bow > QNone:
  <> og du spenner raskt {BowInUse(bow)}.
  { RANDOM(1, 5) < LIST_VALUE(bow):
    Pilen sitter midt i blinken! Du feller villsvinet og får et godt kjøttstykke.
    ~ kjott++
  - else:
    Du bommer, og villsvinet piler inn mellom trærne.
  }
- else:
  <> men du har ingen bue å jakte med, så det løper sin vei.
}
-> kryss

= ny_hjort
🦌 Du ser en vakker hjort i en lysning,
{ bow > QNone:
  <> og du sikter nøye med {BowInUse(bow)}.
  { RANDOM(1, 4) < LIST_VALUE(bow):
    Du treffer hjorten og sikrer deg ferskt viltkjøtt!
    ~ kjott++
  - else:
    Kvisten under foten din knekker! Du bommer, og hjorten forsvinner.
  }
- else:
  <> men uten bue kommer du ikke nær nok til å jakte på den.
}
-> kryss

= ny_eple
🍎 Du finner et modent, rødt eple som henger lavt på et villapaltre.
~ epler++
-> kryss

= kryss
~ kart_sted = "skog"
Skogsstien deler seg mellom trærne.
+ {hjerter < maks_hjerter and HarMat()} [Spis litt niste ({HjerterTekst()}).]
  -> spis_mat ->
  -> kryss
+ [Utforsk skogen videre.] -> landing
+ [Gå til Solbyen.] -> by.landing
+ [Gå til veikrysset.] -> veikryss.landing
