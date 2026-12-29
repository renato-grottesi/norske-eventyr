=== slott

= landing
~ kart_sted = "slott"
Du står i det mørke slottet på klippen. 🏰
En iskald og fryktelig skygge hviler over tronsalen! ({HjerterTekst()})
+ {hjerter < maks_hjerter and HarMat()} [Spis mat før sluttkampen ({HjerterTekst()}).]
  -> spis_mat ->
  -> landing
+ [Gå inn i tronsalen!] -> morok
+ [Gå tilbake til arenaen.] -> arena.landing

= morok
Du møter selveste mørkekongen Morok!
«Jeg er Morok, og nå skal jeg knuse deg, {navn}!» # CLASS: speaker-morok
Morok brøler så slottsveggene rister, og går til angrep.
+ [Forsvar deg!] -> defense_1
+ [Trekk deg tilbake til arenaen.] -> arena.landing

= defense_1
~ survive_defense = false
Morok slynger en vegg av mørke flammer mot deg,
{ armour > QNone:
  <> og {ArmourInUse(armour)} tar imot heten.
  { RANDOM(1, 5) < LIST_VALUE(armour):
    Rustningen din motstår flammene, og du kommer uskadd gjennom ilden! ({HjerterTekst()})
    ~ survive_defense = true
  - else:
    Flammene er så voldsomme at de brenner gjennom rustningen!
    ~ hjerter--
    { hjerter > 0:
      Du mister ett hjerte, men kjemper deg videre gjennom røyken! ({HjerterTekst()})
      ~ survive_defense = true
    }
  }
- else:
  <> og du har ingen rustning – bare shorts!
  ~ hjerter -= 2
  { hjerter > 0:
    Flammene svir voldsomt! Du har bare ett hjerte igjen! ({HjerterTekst()})
    ~ survive_defense = true
  }
}

+ {survive_defense} [Angrip!] -> attack_1
+ {survive_defense and hjerter < maks_hjerter and HarMat()} [Spis mat raskt ({HjerterTekst()})!]
  -> spis_mat ->
  -> attack_1
+ {survive_defense} [Trekk deg tilbake til arenaen.] -> arena.landing
+ {!survive_defense} [Alt blir svart ...] -> grotte.landing

= attack_1
~ successful_attack = false
Du svinger {WeaponInUse(weapon)} mot Morok!
{ weapon > QNone and RANDOM(1, 5) < LIST_VALUE(weapon):
  Sverdet treffer med et blendende solglimt! Morok brøler i smerte og blir skadet!
  ~ successful_attack = true
- else:
  Morok vrir seg unna angrepet i siste øyeblikk!
}

+ {successful_attack} [Gjør slutt på Morok!] -> defense_2
+ {!successful_attack} [Prøv igjen!] -> defense_1
+ [Trekk deg tilbake til arenaen.] -> arena.landing

= defense_2
~ survive_defense = false
Morok svever opp under taket og skyter en brennende skyggestråle mot deg,
{ shield > QNone:
  <> og du hever {ShieldInUse(shield)}.
  { RANDOM(1, 5) < LIST_VALUE(shield):
    Du reflekterer strålen med skjoldet! ({HjerterTekst()})
    ~ survive_defense = true
  - else:
    Eksplosjonen kaster deg bakover!
    ~ hjerter--
    { hjerter > 0:
      Du mister ett hjerte, men reiser deg modig igjen! ({HjerterTekst()})
      ~ survive_defense = true
    }
  }
- else:
  <> men du har ikke noe skjold å stanse strålen med!
  ~ hjerter -= 2
  { hjerter > 0:
    Eksplosjonen slår deg nesten ut, men du klamrer deg fast! ({HjerterTekst()})
    ~ survive_defense = true
  }
}

+ {survive_defense} [Skyt Morok ned!] -> attack_2
+ {survive_defense and hjerter < maks_hjerter and HarMat()} [Spis mat raskt ({HjerterTekst()})!]
  -> spis_mat ->
  -> attack_2
+ {survive_defense} [Trekk deg tilbake til arenaen.] -> arena.landing
+ {!survive_defense} [Alt blir svart ...] -> grotte.landing

= attack_2
~ successful_attack = false
{ bow > QNone:
  Du sikter høyt opp og skyter mot Morok med {BowInUse(bow)}!
  { RANDOM(1, 5) < LIST_VALUE(bow):
    Solpilen treffer Morok midt i brystet! Skyggene løser seg opp i et gyllent lys, og Morok er beseiret for alltid!
    ~ successful_attack = true
  - else:
    Pilen sneier bare kappen hans – Morok holder seg fortsatt i luften!
  }
- else:
  Morok svever altfor høyt oppe! Uten en bue klarer du ikke å nå ham!
}

+ {successful_attack} [Møt prinsesse Aurora.] -> aurora
+ {!successful_attack and bow > QNone} [Skyt igjen!] -> defense_2
+ [Trekk deg tilbake til arenaen.] -> arena.landing

= aurora
~ kart_sted = "aurora"
Du vant, og hele Solriket er fritt!
Solen bryter frem gjennom skyene over slottet, og prinsesse Aurora kommer løpende mot deg.
«Tusen takk, {navn}! Du reddet hele riket!» # CLASS: speaker-aurora
«Du er den ekte helten min – mye tøffere enn alle ridderne i eventyrbøkene!» # CLASS: speaker-aurora

-> END
