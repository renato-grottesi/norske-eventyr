=== grotte ===

= landing
~ kart_sted = "grotte"
~ hjerter = maks_hjerter
{ not forlate:
  Du våkner i en stille, mørk fjellgrotte. Hodet føles tungt, og du husker ingenting.
- else:
  Du slår øynene opp i grotten igjen. Det lysende kildevannet i bassenget har leget alle sårene dine! ({HjerterTekst()})
}
+ [Se deg rundt.] -> skjekk
* {not forlate} [Gå ut av grotten.] -> forlate
+ {forlate} [Gå rett til veikrysset.] -> veikryss.landing

= skjekk
~ kart_sted = "grotte"
Du står midt i et grunt basseng med varmt, blått kildevann som gløder svakt i mørket.
Du ser ned på deg selv: Du har {ClothsName(armour)} på deg{weapon > QNone:, og du bærer {WeaponsName(weapon)}}.
* {not forlate} [Gå ut mot lyset.] -> forlate
+ {forlate} [Gå rett til veikrysset.] -> veikryss.landing

= forlate
~ kart_sted = "grotte_sti"
Du klatrer ut mot dagslyset og kjenner frisk fjelluft i ansiktet.
En smal sti fører ned fra klippen til en landevei.
+ [Følg veien.] -> veikryss.mann
