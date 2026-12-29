=== kamp ===
~ temp min_id = SlotID(aktiv_slot)
{ er_boss_kamp:
  ⚔️ <strong>{boss_navn}</strong> sender frem <strong>{MonsterNavn(fiende_id)}</strong> ({Stjerner(fiende_id)} · {TypeTekst(MonsterType(fiende_id))})!
- else:
  🌿 En vill <strong>{MonsterNavn(fiende_id)}</strong> ({Stjerner(fiende_id)} · {TypeTekst(MonsterType(fiende_id))}) dukker frem!
}
Du løfter runesteinen din og sender ut <strong>{MonsterNavn(min_id)}</strong>!
-> runde

= runde
~ temp mid = SlotID(aktiv_slot)
~ temp mhp = SlotHP(aktiv_slot)
~ temp mmax = MonsterMaxHP(mid)
~ temp mt = MonsterType(mid)
~ temp ft = MonsterType(fiende_id)
~ temp bonus = TypeBonusPct(mt, ft)

<strong>{MonsterNavn(mid)}</strong> ({mhp}/{mmax} ❤️ · {TypeTekst(mt)}) står klar mot {er_boss_kamp:{boss_navn} sin }<strong>{MonsterNavn(fiende_id)}</strong> ({fiende_hp}/{BaseHP(fiende_id)} ❤️ · {TypeTekst(ft)}).
{ bonus > 100:
  💡 <em>Elementfordel! {TypeTekst(mt)} gjør ekstra stor skade mot {TypeTekst(ft)}!</em>
}
{ bonus < 100:
  ⚠️ <em>{TypeTekst(mt)} er litt svak mot {TypeTekst(ft)} – vurder å bytte runestein hvis du kan!</em>
}

+ [⚔️ {MonsterAngrep1(mid)}!] -> vanlig_angrep
+ {spesial_klar} [⚡ Spesial: {MonsterAngrep2(mid)}!] -> spesial_angrep
+ {AntallLevende() > 1} [🔄 Bytt runestein] -> bytt_meny
+ {not er_boss_kamp and (honningkaker > 0 or gullhonning > 0)} [🍯 Tem {MonsterNavn(fiende_id)}!] -> tem_meny
+ {vafler > 0 and mhp < mmax} [🧇 Gi en varm vaffel (+22 ❤️, du har {vafler})] -> spis_vaffel
+ {not er_boss_kamp} [🏃 Trekk deg rolig unna] -> flykt

= vanlig_angrep
~ temp mid = SlotID(aktiv_slot)
~ temp bonus = TypeBonusPct(MonsterType(mid), MonsterType(fiende_id))
~ temp base = MonsterATK(mid) + RANDOM(-1, 2)
{ base < 2:
  ~ base = 2
}
~ temp skade = (base * bonus) / 100
{ skade < 2:
  ~ skade = 2
}
~ spesial_klar = true
~ fiende_hp -= skade
{ fiende_hp < 0:
  ~ fiende_hp = 0
}
<strong>{MonsterNavn(mid)}</strong> bruker <strong>{MonsterAngrep1(mid)}</strong> og gjør <strong>{skade} skade</strong>! {bonus >= 150:Det er super-effektivt!}
{ fiende_hp <= 0:
  -> fiende_beseiret
- else:
  -> fiende_tur
}

= spesial_angrep
~ temp mid = SlotID(aktiv_slot)
~ temp mt = MonsterType(mid)
~ temp bonus = TypeBonusPct(mt, MonsterType(fiende_id))
~ temp base = ((MonsterATK(mid) * 145) / 100) + RANDOM(0, 3)
~ temp skade = (base * bonus) / 100
{ skade < 4:
  ~ skade = 4
}
~ spesial_klar = false
~ fiende_hp -= skade
{ fiende_hp < 0:
  ~ fiende_hp = 0
}
⚡ <strong>{MonsterNavn(mid)}</strong> slipper løs spesialkraften <strong>{MonsterAngrep2(mid)}</strong> og treffer for <strong>{skade} skade</strong>! {bonus >= 150:Fulltreffer med elementfordel!}
{
- mt == 1 and SlotHP(aktiv_slot) < MonsterMaxHP(mid):
  🌿 Skogskraften suger til seg livsenergi og leger <strong>{MonsterNavn(mid)}</strong> med +5 ❤️!
  ~ HelbredSlot(aktiv_slot, 5)
- mt == 2:
  🌊 En virvlende vannkappe beskytter <strong>{MonsterNavn(mid)}</strong> mot neste angrep!
  ~ skjold_aktiv = true
- mt == 5 and fiende_hp > 0 and RANDOM(1, 10) <= 4:
  ❄️ Rimfrosten fryser <strong>{MonsterNavn(fiende_id)}</strong> fast i isen i én runde!
  ~ fiende_frosset = true
}
{ fiende_hp <= 0:
  -> fiende_beseiret
- else:
  -> fiende_tur
}

= spis_vaffel
~ vafler -= 1
~ HelbredSlot(aktiv_slot, 22)
🧇 Du kaster en varm trøndervaffel til <strong>{MonsterNavn(SlotID(aktiv_slot))}</strong>, som får +22 ❤️!
-> fiende_tur

= bytt_meny
Hvilken runestein vil du sende frem?
+ {rune_1 > 0 and rune_1_hp > 0 and aktiv_slot != 1} [Send frem {MonsterNavn(rune_1)} ({rune_1_hp}/{MonsterMaxHP(rune_1)} ❤️ · {TypeTekst(MonsterType(rune_1))})]
  ~ aktiv_slot = 1
  ~ spesial_klar = true
  ~ skjold_aktiv = true
  🔄 Du kaller tilbake følgesvennen din og sender frem <strong>{MonsterNavn(rune_1)}</strong> i en smidig manøver!
  -> fiende_tur
+ {rune_2 > 0 and rune_2_hp > 0 and aktiv_slot != 2} [Send frem {MonsterNavn(rune_2)} ({rune_2_hp}/{MonsterMaxHP(rune_2)} ❤️ · {TypeTekst(MonsterType(rune_2))})]
  ~ aktiv_slot = 2
  ~ spesial_klar = true
  ~ skjold_aktiv = true
  🔄 Du bytter raskt og sender frem <strong>{MonsterNavn(rune_2)}</strong>!
  -> fiende_tur
+ {rune_3 > 0 and rune_3_hp > 0 and aktiv_slot != 3} [Send frem {MonsterNavn(rune_3)} ({rune_3_hp}/{MonsterMaxHP(rune_3)} ❤️ · {TypeTekst(MonsterType(rune_3))})]
  ~ aktiv_slot = 3
  ~ spesial_klar = true
  ~ skjold_aktiv = true
  🔄 Du bytter raskt og sender frem <strong>{MonsterNavn(rune_3)}</strong>!
  -> fiende_tur
+ [Avbryt bytte] -> runde

= tem_meny
<strong>{MonsterNavn(fiende_id)}</strong> har {fiende_hp} av {BaseHP(fiende_id)} ❤️ igjen. (Jo svakere den er, desto lettere lar den seg temme!)
+ {honningkaker > 0} [🍯 Kast en Honningkake (du har {honningkaker})]
  ~ honningkaker -= 1
  -> prov_temming(false)
+ {gullhonning > 0} [✨ Kast magisk Gullhonning (du har {gullhonning})]
  ~ gullhonning -= 1
  -> prov_temming(true)
+ [Tilbake til kampen] -> runde

= prov_temming(er_gull)
~ temp tier = MonsterTier(fiende_id)
~ temp svekket = (fiende_hp * 2 <= BaseHP(fiende_id))
~ temp sjanse = 45
{
- tier == 1:
  ~ sjanse = 70
- tier == 2:
  ~ sjanse = 50
- tier == 3:
  ~ sjanse = 30
- else:
  ~ sjanse = 15
}
{ svekket:
  ~ sjanse += 30
}
{ er_gull:
  ~ sjanse += 45
}
Du kaster {er_gull:glitrende <strong>Gullhonning</strong>|en duftende <strong>Honningkake</strong>} bort til <strong>{MonsterNavn(fiende_id)}</strong> ...
{ RANDOM(1, 100) <= sjanse:
  ✨ <strong>{MonsterNavn(fiende_id)}</strong> snuser fornøyd, spiser godbiten i ett jafs og kommer vennlig bort til deg!
  ~ ny_fangst_id = fiende_id
  -> fullfor_fangst
- else:
  <strong>{MonsterNavn(fiende_id)}</strong> rister på hodet og gjør seg klar til å kjempe videre!
  -> fiende_tur
}

= fullfor_fangst
~ fanget_i_kamp = true
~ kamp_resultat = true
~ temp ledig = LedigSlot()
{ ledig > 0:
  ~ SettSlot(ledig, ny_fangst_id)
  🔮 Runestein {ledig} lyser opp! <strong>{MonsterNavn(ny_fangst_id)}</strong> ({Stjerner(ny_fangst_id)}) er nå en del av laget ditt!
  ->->
- else:
  🔮 <strong>Runebeltet ditt er fullt (maks 3 skapninger)!</strong>
  For å knytte <strong>{MonsterNavn(ny_fangst_id)}</strong> ({Stjerner(ny_fangst_id)} · {TypeTekst(MonsterType(ny_fangst_id))}) til beltet må du slippe fri én av skapningene dine:
  + [Slipp fri {MonsterNavn(rune_1)} ({Stjerner(rune_1)}) og behold {MonsterNavn(ny_fangst_id)}]
    Du løsner den første runesteinen. <strong>{MonsterNavn(rune_1)}</strong> stryker seg vennlig mot hånden din før den løper fri tilbake i naturen!
    ~ SettSlot(1, ny_fangst_id)
    <strong>{MonsterNavn(ny_fangst_id)}</strong> tar plassen i Runestein 1!
    ->->
  + [Slipp fri {MonsterNavn(rune_2)} ({Stjerner(rune_2)}) og behold {MonsterNavn(ny_fangst_id)}]
    Du løsner den andre runesteinen. <strong>{MonsterNavn(rune_2)}</strong> vinker farvel og forsvinner glad ut i friheten!
    ~ SettSlot(2, ny_fangst_id)
    <strong>{MonsterNavn(ny_fangst_id)}</strong> tar plassen i Runestein 2!
    ->->
  + [Slipp fri {MonsterNavn(rune_3)} ({Stjerner(rune_3)}) og behold {MonsterNavn(ny_fangst_id)}]
    Du løsner den tredje runesteinen. <strong>{MonsterNavn(rune_3)}</strong> tar et lystig hopp og vender tilbake til naturen!
    ~ SettSlot(3, ny_fangst_id)
    <strong>{MonsterNavn(ny_fangst_id)}</strong> tar plassen i Runestein 3!
    ->->
  + [Behold laget ditt og la {MonsterNavn(ny_fangst_id)} løpe fri]
    Du klapper <strong>{MonsterNavn(ny_fangst_id)}</strong> vennlig på hodet og lar den beholde friheten sin.
    ->->
}

= flykt
Du plystrer på <strong>{MonsterNavn(SlotID(aktiv_slot))}</strong> og trekker deg trygt tilbake langs stien.
~ kamp_resultat = false
->->

= fiende_tur
{ fiende_frosset:
  ~ fiende_frosset = false
  ❄️ <strong>{MonsterNavn(fiende_id)}</strong> strever med å bryte løs isen og mister turen sin!
  -> runde
}
~ temp mid = SlotID(aktiv_slot)
~ temp f_spesial = (RANDOM(1, 4) == 1)
~ temp f_bonus = TypeBonusPct(MonsterType(fiende_id), MonsterType(mid))
~ temp f_base = BaseATK(fiende_id) + RANDOM(-1, 2)
{ f_spesial:
  ~ f_base = (BaseATK(fiende_id) * 130) / 100
}
~ temp f_skade = (f_base * f_bonus) / 100
{ skjold_aktiv:
  ~ f_skade = (f_skade + 1) / 2
  ~ skjold_aktiv = false
}
{ f_skade < 1:
  ~ f_skade = 1
}
~ SkadSlot(aktiv_slot, f_skade)
{ f_spesial:
  💥 <strong>{MonsterNavn(fiende_id)}</strong> slår til med <strong>{MonsterAngrep2(fiende_id)}</strong> og gjør <strong>{f_skade} skade</strong> på <strong>{MonsterNavn(mid)}</strong>!
- else:
  <strong>{MonsterNavn(fiende_id)}</strong> angriper med <strong>{MonsterAngrep1(fiende_id)}</strong> og gjør <strong>{f_skade} skade</strong>!
}
{ SlotHP(aktiv_slot) <= 0:
  💫 <strong>{MonsterNavn(mid)}</strong> orker ikke mer og trekker seg inn i runesteinen for å hvile!
  { AntallLevende() <= 0:
    Alle skapningene i runebeltet ditt er utslitte!
    Du skynder deg tilbake til leiren for å hvile og samle nye krefter.
    ~ kamp_tap = true
    ~ kamp_resultat = false
    ->->
  - else:
    -> velg_ny_etter_fall
  }
- else:
  -> runde
}

= velg_ny_etter_fall
Hvem sender du frem nå?
+ {rune_1 > 0 and rune_1_hp > 0} [Send frem {MonsterNavn(rune_1)} ({rune_1_hp}/{MonsterMaxHP(rune_1)} ❤️)]
  ~ aktiv_slot = 1
  ~ spesial_klar = true
  -> runde
+ {rune_2 > 0 and rune_2_hp > 0} [Send frem {MonsterNavn(rune_2)} ({rune_2_hp}/{MonsterMaxHP(rune_2)} ❤️)]
  ~ aktiv_slot = 2
  ~ spesial_klar = true
  -> runde
+ {rune_3 > 0 and rune_3_hp > 0} [Send frem {MonsterNavn(rune_3)} ({rune_3_hp}/{MonsterMaxHP(rune_3)} ❤️)]
  ~ aktiv_slot = 3
  ~ spesial_klar = true
  -> runde

= fiende_beseiret
🎉 Seier! <strong>{MonsterNavn(fiende_id)}</strong> er beseiret!
{ er_boss_kamp and fiende_nr == 1 and fiende_2 > 0:
  ~ fiende_nr = 2
  ~ fiende_id = fiende_2
  ~ fiende_hp = BaseHP(fiende_2)
  ~ spesial_klar = true
  ⚔️ <strong>{boss_navn}</strong> gir seg ikke og sender frem sin andre skapning: <strong>{MonsterNavn(fiende_id)}</strong> ({Stjerner(fiende_id)} · {TypeTekst(MonsterType(fiende_id))})!
  -> runde
}
{ er_boss_kamp and fiende_nr == 2 and fiende_3 > 0:
  ~ fiende_nr = 3
  ~ fiende_id = fiende_3
  ~ fiende_hp = BaseHP(fiende_3)
  ~ spesial_klar = true
  ⚔️ <strong>{boss_navn}</strong> henter frem sitt sterkeste kort: <strong>{MonsterNavn(fiende_id)}</strong> ({Stjerner(fiende_id)} · {TypeTekst(MonsterType(fiende_id))})!
  -> runde
}
~ kamp_resultat = true
~ temp belonning = MonsterTier(fiende_id) * 8
{ er_boss_kamp:
  ~ belonning = 45 + MonsterTier(fiende_id) * 12
}
~ mynter += belonning
💰 Du vant kampen og fikk <strong>{belonning} gullmynter</strong>!
~ GiKampXP(aktiv_slot)
-> sjekk_utvikling_1

= sjekk_utvikling_1
{ rune_1 > 0 and MonsterUtvikling(rune_1) > 0 and rune_1_xp >= UtviklingsKrav(rune_1):
  ~ temp ny1 = MonsterUtvikling(rune_1)
  ✨ <strong>UTVIKLING!</strong> Runestein 1 gløder som nordlys! <strong>{MonsterNavn(rune_1)}</strong> har samlet nok kampgnist til å utvikle seg til <strong>{MonsterNavn(ny1)}</strong> ({Stjerner(ny1)})!
  + [✨ La {MonsterNavn(rune_1)} utvikle seg til {MonsterNavn(ny1)}!]
    🎉 <strong>{MonsterNavn(rune_1)}</strong> forvandler seg i et blendende lys til <strong>{MonsterNavn(ny1)}</strong>!
    ~ SettSlot(1, ny1)
    -> sjekk_utvikling_2
  + [Vent med utviklingen]
    ~ rune_1_xp = UtviklingsKrav(rune_1) - 1
    -> sjekk_utvikling_2
- else:
  -> sjekk_utvikling_2
}

= sjekk_utvikling_2
{ rune_2 > 0 and MonsterUtvikling(rune_2) > 0 and rune_2_xp >= UtviklingsKrav(rune_2):
  ~ temp ny2 = MonsterUtvikling(rune_2)
  ✨ <strong>UTVIKLING!</strong> Runestein 2 stråler av kraft! <strong>{MonsterNavn(rune_2)}</strong> er klar til å utvikle seg til <strong>{MonsterNavn(ny2)}</strong> ({Stjerner(ny2)})!
  + [✨ La {MonsterNavn(rune_2)} utvikle seg til {MonsterNavn(ny2)}!]
    🎉 <strong>{MonsterNavn(rune_2)}</strong> utvikler seg til mektige <strong>{MonsterNavn(ny2)}</strong>!
    ~ SettSlot(2, ny2)
    -> sjekk_utvikling_3
  + [Vent med utviklingen]
    ~ rune_2_xp = UtviklingsKrav(rune_2) - 1
    -> sjekk_utvikling_3
- else:
  -> sjekk_utvikling_3
}

= sjekk_utvikling_3
{ rune_3 > 0 and MonsterUtvikling(rune_3) > 0 and rune_3_xp >= UtviklingsKrav(rune_3):
  ~ temp ny3 = MonsterUtvikling(rune_3)
  ✨ <strong>UTVIKLING!</strong> Runestein 3 gnistrer! <strong>{MonsterNavn(rune_3)}</strong> er klar til å utvikle seg til <strong>{MonsterNavn(ny3)}</strong> ({Stjerner(ny3)})!
  + [✨ La {MonsterNavn(rune_3)} utvikle seg til {MonsterNavn(ny3)}!]
    🎉 <strong>{MonsterNavn(rune_3)}</strong> utvikler seg til <strong>{MonsterNavn(ny3)}</strong>!
    ~ SettSlot(3, ny3)
    ->->
  + [Vent med utviklingen]
    ~ rune_3_xp = UtviklingsKrav(rune_3) - 1
    ->->
- else:
  ->->
}

=== bruk_runekrystall ===
Velg hvilken følgesvenn du vil utvikle med en <strong>Runekrystall</strong> (du har {runekrystaller}):
+ {rune_1 > 0 and MonsterUtvikling(rune_1) > 0} [✨ Utvikle {MonsterNavn(rune_1)} til {MonsterNavn(MonsterUtvikling(rune_1))} ({Stjerner(MonsterUtvikling(rune_1))})]
  ~ runekrystaller -= 1
  ~ temp u1 = MonsterUtvikling(rune_1)
  🎉 Runekrystallen går i ett med steinen, og <strong>{MonsterNavn(rune_1)}</strong> utvikler seg til <strong>{MonsterNavn(u1)}</strong>!
  ~ SettSlot(1, u1)
  ->->
+ {rune_2 > 0 and MonsterUtvikling(rune_2) > 0} [✨ Utvikle {MonsterNavn(rune_2)} til {MonsterNavn(MonsterUtvikling(rune_2))} ({Stjerner(MonsterUtvikling(rune_2))})]
  ~ runekrystaller -= 1
  ~ temp u2 = MonsterUtvikling(rune_2)
  🎉 Runekrystallen lyser opp, og <strong>{MonsterNavn(rune_2)}</strong> utvikler seg til <strong>{MonsterNavn(u2)}</strong>!
  ~ SettSlot(2, u2)
  ->->
+ {rune_3 > 0 and MonsterUtvikling(rune_3) > 0} [✨ Utvikle {MonsterNavn(rune_3)} til {MonsterNavn(MonsterUtvikling(rune_3))} ({Stjerner(MonsterUtvikling(rune_3))})]
  ~ runekrystaller -= 1
  ~ temp u3 = MonsterUtvikling(rune_3)
  🎉 Runekrystallen stråler, og <strong>{MonsterNavn(rune_3)}</strong> utvikler seg til <strong>{MonsterNavn(u3)}</strong>!
  ~ SettSlot(3, u3)
  ->->
+ [Avbryt]
  ->->
