=== function MonsterMaxHP(id) ===
{ id <= 0:
  ~ return 0
}
~ return BaseHP(id) + belte_bonus * 5

=== function MonsterATK(id) ===
{ id <= 0:
  ~ return 0
}
~ return BaseATK(id) + belte_bonus * 2

=== function UtviklingsKrav(id) ===
~ temp t = MonsterTier(id)
{
- MonsterUtvikling(id) <= 0:
  ~ return 999
- t == 1:
  ~ return 2
- t == 2:
  ~ return 3
- t == 3:
  ~ return 4
- else:
  ~ return 999
}

=== function TypeTekst(t) ===
{
- t == 1:
  ~ return "🌿 Skog"
- t == 2:
  ~ return "🌊 Vann"
- t == 3:
  ~ return "🌬️ Luft"
- t == 4:
  ~ return "🔥 Ild"
- t == 5:
  ~ return "❄️ Is/Fjell"
- else:
  ~ return "⚡ Mytisk"
}

=== function Stjerner(id) ===
~ temp t = MonsterTier(id)
{
- t == 1:
  ~ return "⭐"
- t == 2:
  ~ return "⭐⭐"
- t == 3:
  ~ return "⭐⭐⭐"
- else:
  ~ return "⭐⭐⭐⭐"
}

=== function TypeBonusPct(angrep_t, forsvar_t) ===
{
- angrep_t == 1 and forsvar_t == 2:
  ~ return 150
- angrep_t == 2 and forsvar_t == 4:
  ~ return 150
- angrep_t == 4 and forsvar_t == 5:
  ~ return 150
- angrep_t == 5 and forsvar_t == 3:
  ~ return 150
- angrep_t == 3 and forsvar_t == 1:
  ~ return 150
- angrep_t == 6 and forsvar_t == 6:
  ~ return 125
- angrep_t == 2 and forsvar_t == 1:
  ~ return 75
- angrep_t == 4 and forsvar_t == 2:
  ~ return 75
- angrep_t == 5 and forsvar_t == 4:
  ~ return 75
- angrep_t == 3 and forsvar_t == 5:
  ~ return 75
- angrep_t == 1 and forsvar_t == 3:
  ~ return 75
- else:
  ~ return 100
}

=== function SlotID(s) ===
{
- s == 1:
  ~ return rune_1
- s == 2:
  ~ return rune_2
- else:
  ~ return rune_3
}

=== function SlotHP(s) ===
{
- s == 1:
  ~ return rune_1_hp
- s == 2:
  ~ return rune_2_hp
- else:
  ~ return rune_3_hp
}

=== function SlotXP(s) ===
{
- s == 1:
  ~ return rune_1_xp
- s == 2:
  ~ return rune_2_xp
- else:
  ~ return rune_3_xp
}

=== function SettSlot(s, id) ===
{
- s == 1:
  ~ rune_1 = id
  ~ rune_1_hp = MonsterMaxHP(id)
  ~ rune_1_xp = 0
- s == 2:
  ~ rune_2 = id
  ~ rune_2_hp = MonsterMaxHP(id)
  ~ rune_2_xp = 0
- else:
  ~ rune_3 = id
  ~ rune_3_hp = MonsterMaxHP(id)
  ~ rune_3_xp = 0
}

=== function SkadSlot(s, dmg) ===
{
- s == 1:
  ~ rune_1_hp -= dmg
  { rune_1_hp < 0:
    ~ rune_1_hp = 0
  }
- s == 2:
  ~ rune_2_hp -= dmg
  { rune_2_hp < 0:
    ~ rune_2_hp = 0
  }
- else:
  ~ rune_3_hp -= dmg
  { rune_3_hp < 0:
    ~ rune_3_hp = 0
  }
}

=== function HelbredSlot(s, mengde) ===
~ temp mhp = MonsterMaxHP(SlotID(s))
{
- s == 1 and rune_1 > 0:
  ~ rune_1_hp += mengde
  { rune_1_hp > mhp:
    ~ rune_1_hp = mhp
  }
- s == 2 and rune_2 > 0:
  ~ rune_2_hp += mengde
  { rune_2_hp > mhp:
    ~ rune_2_hp = mhp
  }
- s == 3 and rune_3 > 0:
  ~ rune_3_hp += mengde
  { rune_3_hp > mhp:
    ~ rune_3_hp = mhp
  }
}

=== function HelbredAlle() ===
{ rune_1 > 0:
  ~ rune_1_hp = MonsterMaxHP(rune_1)
}
{ rune_2 > 0:
  ~ rune_2_hp = MonsterMaxHP(rune_2)
}
{ rune_3 > 0:
  ~ rune_3_hp = MonsterMaxHP(rune_3)
}

=== function AntallRuner() ===
~ temp c = 0
{ rune_1 > 0:
  ~ c += 1
}
{ rune_2 > 0:
  ~ c += 1
}
{ rune_3 > 0:
  ~ c += 1
}
~ return c

=== function AntallLevende() ===
~ temp c = 0
{ rune_1 > 0 and rune_1_hp > 0:
  ~ c += 1
}
{ rune_2 > 0 and rune_2_hp > 0:
  ~ c += 1
}
{ rune_3 > 0 and rune_3_hp > 0:
  ~ c += 1
}
~ return c

=== function ForsteLevendeSlot() ===
{
- rune_1 > 0 and rune_1_hp > 0:
  ~ return 1
- rune_2 > 0 and rune_2_hp > 0:
  ~ return 2
- rune_3 > 0 and rune_3_hp > 0:
  ~ return 3
- else:
  ~ return 1
}

=== function LedigSlot() ===
{
- rune_1 <= 0:
  ~ return 1
- rune_2 <= 0:
  ~ return 2
- rune_3 <= 0:
  ~ return 3
- else:
  ~ return 0
}

=== function AntallMesterruner() ===
~ temp r = 0
{ seier_ordforer:
  ~ r += 1
}
{ seier_sverre:
  ~ r += 1
}
{ seier_munk:
  ~ r += 1
}
{ seier_trollkonge:
  ~ r += 1
}
~ return r

=== function GiKampXP(aktiv_s) ===
{ rune_1 > 0:
  ~ rune_1_xp += 1
  { aktiv_s == 1:
    ~ rune_1_xp += 1
  }
}
{ rune_2 > 0:
  ~ rune_2_xp += 1
  { aktiv_s == 2:
    ~ rune_2_xp += 1
  }
}
{ rune_3 > 0:
  ~ rune_3_xp += 1
  { aktiv_s == 3:
    ~ rune_3_xp += 1
  }
}

=== function HarKrystallUtvikling() ===
{ runekrystaller <= 0:
  ~ return false
}
{ rune_1 > 0 and MonsterUtvikling(rune_1) > 0:
  ~ return true
}
{ rune_2 > 0 and MonsterUtvikling(rune_2) > 0:
  ~ return true
}
{ rune_3 > 0 and MonsterUtvikling(rune_3) > 0:
  ~ return true
}
~ return false

=== function StartVillKamp(id) ===
~ er_boss_kamp = false
~ boss_navn = ""
~ fiende_1 = id
~ fiende_2 = 0
~ fiende_3 = 0
~ fiende_nr = 1
~ fiende_id = id
~ fiende_hp = BaseHP(id)
~ aktiv_slot = ForsteLevendeSlot()
~ spesial_klar = true
~ fiende_frosset = false
~ skjold_aktiv = false
~ kamp_resultat = false
~ fanget_i_kamp = false
~ kamp_tap = false

=== function StartBossKamp(bnavn, f1, f2, f3) ===
~ er_boss_kamp = true
~ boss_navn = bnavn
~ fiende_1 = f1
~ fiende_2 = f2
~ fiende_3 = f3
~ fiende_nr = 1
~ fiende_id = f1
~ fiende_hp = BaseHP(f1)
~ aktiv_slot = ForsteLevendeSlot()
~ spesial_klar = true
~ fiende_frosset = false
~ skjold_aktiv = false
~ kamp_resultat = false
~ fanget_i_kamp = false
~ kamp_tap = false

=== hjemreise ===
{ siste_hjem == "langvannet":
  -> langvannet.etter_tap
- else:
  -> lilleby.etter_tap
}
