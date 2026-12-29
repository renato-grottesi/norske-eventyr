=== festning

= landing
~ kart_sted = "festning"
Du står ved den mørke steinfestningen. {festning_klart:Porten videre mot arenaen står åpen, men det lusker fortsatt grisetroll i ruinene.|Mange skumle grisetroll vokter murene her!} ({HjerterTekst()})
+ {hjerter < maks_hjerter and HarMat()} [Spis mat før du går videre ({HjerterTekst()}).]
  -> spis_mat ->
  -> landing
+ {not festning_klart} [Utforsk festningen!] -> griser
+ {festning_klart} [Kjemp mot et nytt grisetroll!] -> griser
+ {festning_klart} [Gå videre til arenaen.] -> arena.landing
+ [Gå tilbake til veikrysset.] -> veikryss.landing

= griser
Du møter et sint grisetroll med en tung treklubbe! 🐗
Trollet brøler og stormer mot deg.
+ [Forsvar deg!] -> defense
+ [Trekk deg tilbake til veikrysset.] -> veikryss.landing

= defense
~ survive_defense = false
Grisetrollet svinger klubben mot deg,
{ shield > QNone:
  <> og du løfter {ShieldInUse(shield)}.
  { RANDOM(1, 3) < LIST_VALUE(shield):
    Du blokkerer slaget perfekt! ({HjerterTekst()})
    ~ survive_defense = true
  - else:
    Slaget slår skjevt på skjoldet og treffer deg!
    ~ hjerter--
    { hjerter > 0:
      Du mister ett hjerte, men holder deg på beina! ({HjerterTekst()})
      ~ survive_defense = true
    }
  }
- else:
  <> men du har ikke noe skjold å beskytte deg med!
  ~ hjerter--
  { hjerter > 0:
    Du blir truffet og mister ett hjerte, men holder deg på beina! ({HjerterTekst()})
    ~ survive_defense = true
  }
}

+ {survive_defense} [Angrip!] -> attack
+ {survive_defense and hjerter < maks_hjerter and HarMat()} [Spis mat raskt ({HjerterTekst()})!]
  -> spis_mat ->
  -> attack
+ {survive_defense} [Trekk deg tilbake til veikrysset.] -> veikryss.landing
+ {!survive_defense} [Alt blir svart ...] -> grotte.landing

= attack
~ successful_attack = false
Du går til motangrep med {WeaponInUse(weapon)}.
{ weapon > QNone and RANDOM(1, 3) < LIST_VALUE(weapon):
  Et kraftig hugg! Grisetrollet faller i bakken og er beseiret!
  ~ successful_attack = true
  ~ festning_klart = true
  ~ horn++
  Du plukker opp et monsterhorn fra bakken.
- else:
  Trollet hopper unna og gjør seg klar til å slå igjen!
}

{ successful_attack and (weapon < QSoldier):
  ~ weapon = QSoldier
  Blant våpnene i festningen fant du {WeaponsName(QSoldier)}!
}

{ successful_attack and (shield < QSoldier):
  ~ shield = QSoldier
  Du fant {ShieldName(QSoldier)}!
}

{ successful_attack and (armour < QSoldier):
  ~ armour = QSoldier
  Du fant {ClothsName(QSoldier)}!
}

+ {successful_attack} [Gå videre til arenaen.] -> arena.landing
+ {!successful_attack} [Kjemp videre!] -> defense
+ [Gå tilbake til veikrysset.] -> veikryss.landing
