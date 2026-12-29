=== function WeaponsName(i) ===
{
- i == QWood:
  ~ return "et tresverd"
- i == QRusty:
  ~ return "et rustent sverd"
- i == QSoldier:
  ~ return "et riddersverd"
- i == QMaster:
  ~ return "solsverdet"
- else:
  ~ return "ikke noe sverd"
}

=== function WeaponInUse(i) ===
{
- i == QWood:
  ~ return "tresverdet"
- i == QRusty:
  ~ return "det rustne sverdet"
- i == QSoldier:
  ~ return "riddersverdet"
- i == QMaster:
  ~ return "solsverdet"
- else:
  ~ return "bare nevene"
}

=== function BowName(i) ===
{
- i == QWood:
  ~ return "en trebue"
- i == QRusty:
  ~ return "en slitt bue"
- i == QSoldier:
  ~ return "en ridderbue"
- i == QMaster:
  ~ return "solbuen"
- else:
  ~ return "ingen bue"
}

=== function BowInUse(i) ===
{
- i == QWood:
  ~ return "trebuen"
- i == QRusty:
  ~ return "den slitte buen"
- i == QSoldier:
  ~ return "ridderbuen"
- i == QMaster:
  ~ return "solbuen"
- else:
  ~ return "ingen bue"
}

=== function ShieldName(i) ===
{
- i == QWood:
  ~ return "et treskjold"
- i == QRusty:
  ~ return "et rustent skjold"
- i == QSoldier:
  ~ return "et ridderskjold"
- i == QMaster:
  ~ return "solskjoldet"
- else:
  ~ return "ikke noe skjold"
}

=== function ShieldInUse(i) ===
{
- i == QWood:
  ~ return "treskjoldet"
- i == QRusty:
  ~ return "det rustne skjoldet"
- i == QSoldier:
  ~ return "ridderskjoldet"
- i == QMaster:
  ~ return "solskjoldet"
- else:
  ~ return "bare armene"
}

=== function ClothsName(i) ===
{
- i == QWood:
  ~ return "en rustning av treplater"
- i == QRusty:
  ~ return "en skinnrustning"
- i == QSoldier:
  ~ return "en ridderrustning"
- i == QMaster:
  ~ return "den gylne solrustningen"
- else:
  ~ return "bare shorts"
}

=== function ArmourInUse(i) ===
{
- i == QWood:
  ~ return "trerustningen"
- i == QRusty:
  ~ return "skinnrustningen"
- i == QSoldier:
  ~ return "ridderrustningen"
- i == QMaster:
  ~ return "den gylne solrustningen"
- else:
  ~ return "bare shorts"
}

=== function WeaponPrice(i) ===
{
- i == QWood:
  ~ return 10
- i == QRusty:
  ~ return 30
- i == QSoldier:
  ~ return 50
- i == QMaster:
  ~ return 150
- else:
  ~ return 0
}

=== function UpdateItem(i) ===
{
- i == QNone:
  ~ return QWood
- i == QWood:
  ~ return QRusty
- i == QRusty:
  ~ return QSoldier
- i == QSoldier:
  ~ return QMaster
- else:
  ~ return QNone
}

=== function CanUpdate(i) ===
{
- i == QNone:
  ~ return mynter >= WeaponPrice(QWood)
- i == QWood:
  ~ return mynter >= WeaponPrice(QRusty)
- i == QRusty:
  ~ return mynter >= WeaponPrice(QSoldier)
- i == QSoldier:
  ~ return mynter >= WeaponPrice(QMaster)
- else:
  ~ return false
}

=== function HjerterTekst() ===
{
- hjerter >= 3:
  ~ return "❤️❤️❤️"
- hjerter == 2:
  ~ return "❤️❤️🖤"
- hjerter == 1:
  ~ return "❤️🖤🖤"
- else:
  ~ return "🖤🖤🖤"
}

=== function HarMat() ===
~ return (epler + sopp + kjott) > 0

=== spis_mat ===
Livskraft: {HjerterTekst()} ({hjerter}/{maks_hjerter})
Hva vil du spise?
+ {epler > 0 and hjerter < maks_hjerter} [Spis et eple (+1 ❤️, du har {epler}).]
  ~ epler--
  ~ hjerter += 1
  { hjerter > maks_hjerter:
    ~ hjerter = maks_hjerter
  }
  🍎 Du spiser et saftig eple og kjenner kreftene vende tilbake. ({HjerterTekst()})
  { hjerter < maks_hjerter and HarMat():
    -> spis_mat
  - else:
    ->->
  }
+ {sopp > 0 and hjerter < maks_hjerter} [Spis en skogssopp (+2 ❤️, du har {sopp}).]
  ~ sopp--
  ~ hjerter += 2
  { hjerter > maks_hjerter:
    ~ hjerter = maks_hjerter
  }
  🍄 Du spiser en smakfull sopp og kjenner varmen spre seg i kroppen. ({HjerterTekst()})
  { hjerter < maks_hjerter and HarMat():
    -> spis_mat
  - else:
    ->->
  }
+ {kjott > 0 and hjerter < maks_hjerter} [Spis et kjøttstykke (+3 ❤️, du har {kjott}).]
  ~ kjott--
  ~ hjerter = maks_hjerter
  🍖 Du spiser et kraftig måltid og får tilbake all styrken din! ({HjerterTekst()})
  ->->
+ [Ferdig.]
  ->->
