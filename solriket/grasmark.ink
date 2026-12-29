LIST TargetsGrasmark = TGBEGIN, TGOKSE, TGSTRUTS, TGEPLE, TGEND

=== grasmark

= landing
~ kart_sted = "grasmark"
{&Du rusler over den åpne, grønne gressmarken.|Vinden bølger gjennom det høye gresset på sletten.|Du speider utover den solfylte gressmarken.}
~ target = TargetsGrasmark(RANDOM(LIST_VALUE(TGBEGIN)+1, LIST_VALUE(TGEND)-1))
{
- target == TGOKSE:
  -> ny_okse
- target == TGSTRUTS:
  -> ny_struts
- else:
  -> ny_eple
}

= ny_okse
🐂 Du møter en diger villokse ute på sletten,
{ bow > QNone:
  <> og du skyter med {BowInUse(bow)}.
  { RANDOM(1, 3) < LIST_VALUE(bow):
    Fulltreffer! Du feller oksen og får med deg godt kjøtt.
    ~ kjott++
  - else:
    Pilen suser forbi, og oksen dundrer av gårde over engen.
  }
- else:
  <> men du har ingen bue å jakte med.
}
-> kryss

= ny_struts
🦤 En rask slettestruts spretter opp fra gresset,
{ bow > QNone:
  <> og du sender av gårde en pil med {BowInUse(bow)}.
  { RANDOM(1, 3) < LIST_VALUE(bow):
    Du treffer strutsen midt i steget og får et fint kjøttstykke!
    ~ kjott++
  - else:
    Du bommer, og strutsen spurter unna i full fart.
  }
- else:
  <> men uten bue er den altfor rask å fange.
}
-> kryss

= ny_eple
🍎 Ved et enslig tre på engen plukker du et friskt eple.
~ epler++
-> kryss

= kryss
~ kart_sted = "grasmark"
Tre stier fører videre fra gressmarken, blant annet en bratt bakke som går rett ned mot festningen.
+ {hjerter < maks_hjerter and HarMat()} [Spis litt niste ({HjerterTekst()}).]
  -> spis_mat ->
  -> kryss
+ [Rusle videre på gressmarken.] -> landing
+ [Gå til Solbyen.] -> by.landing
+ [Gå til veikrysset.] -> veikryss.landing
+ [Følg bakken ned til festningen.] -> festning.landing
