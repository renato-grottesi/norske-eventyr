=== arena

= landing
~ kart_sted = "arena"
Du trer inn i den gamle steinarenaen. {arena_klart:Veien opp mot slottet ligger åpen, men en mektig krigerkentaur vokter fortsatt kampplassen.|Midt på plassen står en fryktinngytende kentaur!} ({HjerterTekst()})
+ {hjerter < maks_hjerter and HarMat()} [Spis mat og samle krefter ({HjerterTekst()}).]
  -> spis_mat ->
  -> landing
+ {not arena_klart} [Gå ut på arenaen!] -> kentaur
+ {arena_klart} [Utfordre kentauren på nytt!] -> kentaur
+ {arena_klart} [Gå videre til slottet.] -> slott.landing
+ [Gå tilbake til festningen.] -> festning.landing

= kentaur
Du står ansikt til ansikt med den pansrede kentauren! ⚔️
Kentauren steiler, brøler og går til angrep.
+ [Forsvar deg!] -> defense
+ [Trekk deg tilbake til festningen.] -> festning.landing

= defense
~ survive_defense = false
Kentauren spenner stormbuen sin og skyter en gnistrende pil mot deg,
{ shield > QNone:
  <> og du beskytter deg med {ShieldInUse(shield)}.
  { RANDOM(1, 4) < LIST_VALUE(shield):
    Pilen preller av mot skjoldet ditt! ({HjerterTekst()})
    ~ survive_defense = true
  - else:
    Kraften i skuddet slår gjennom forsvaret ditt!
    ~ hjerter--
    { hjerter > 0:
      Du mister ett hjerte, men nekter å gi opp! ({HjerterTekst()})
      ~ survive_defense = true
    }
  }
- else:
  <> men du har ikke noe skjold!
  ~ hjerter--
  { hjerter > 0:
    Pilen streifer deg! Du mister ett hjerte, men står fortsatt oppreist. ({HjerterTekst()})
    ~ survive_defense = true
  }
}

+ {survive_defense} [Angrip!] -> attack
+ {survive_defense and hjerter < maks_hjerter and HarMat()} [Spis mat raskt ({HjerterTekst()})!]
  -> spis_mat ->
  -> attack
+ {survive_defense} [Trekk deg tilbake til festningen.] -> festning.landing
+ {!survive_defense} [Alt blir svart ...] -> grotte.landing

= attack
~ successful_attack = false
Du stormer frem og angriper kentauren med {WeaponInUse(weapon)}.
{ weapon > QNone and RANDOM(1, 4) < LIST_VALUE(weapon):
  Sverdet lyner gjennom luften! Kentauren stuper i støvet og er beseiret!
  ~ successful_attack = true
  ~ arena_klart = true
  ~ horn += 2
  Du finner to verdifulle monsterhorn!
- else:
  Kentauren parerer slaget ditt og gjør seg klar til neste angrep!
}

{ successful_attack and (weapon < QMaster):
  ~ weapon = QMaster
  Midt på arenaen gløder en eldgammel skatt: Du fant {WeaponsName(QMaster)}!
}

{ successful_attack and (shield < QMaster):
  ~ shield = QMaster
  Du fant {ShieldName(QMaster)}!
}

{ successful_attack and (armour < QMaster):
  ~ armour = QMaster
  Du fant {ClothsName(QMaster)}!
}

{ successful_attack and (bow < QMaster):
  ~ bow = QMaster
  Du fant {BowName(QMaster)}!
}

+ {successful_attack} [Gå videre til slottet.] -> slott.landing
+ {!successful_attack} [Kjemp videre!] -> defense
+ [Gå tilbake til festningen.] -> festning.landing
