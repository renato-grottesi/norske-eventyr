=== frosttoppen ===

= landing
~ kart_sted = "frosttoppen"
~ mott_kongfrost = true
Du og Tassen står foran det glitrende snøslottet på Frosttoppen! ❄️
{
- har_sukkerstjerne:
  Kong Frost sitter i en snøfonn og bygger en liten snøborg sammen med en pingvin.
  «Gå og kos dere på kakefesten i Karamellriket, dere!» mumler Kong Frost. # CLASS: speaker-kongfrost
  + [Gå ned til Pingvinbukta.] -> pingvinbukta.landing
- else:
  Plutselig kommer selveste <strong>Kong Frost</strong> seilende ned på en virvlende snøsky i den lilla kappen sin!
  På hodet bærer han en spiss istappkrone – og i hånden holder han den stjålne <strong>Sukkerstjernen</strong> som en nattlampe!
  «Hvem tramper opp på Frosttoppen min?! Er det {navn} og Tassen?!» roper Kong Frost. # CLASS: speaker-kongfrost
  «Dere får ALDRI Sukkerstjernen! Det er så mørkt i snøslottet mitt uten den!» # CLASS: speaker-kongfrost
  + [Utfordre Kong Frost til kamp!] -> runde_1_forsvar
  + [Trekk dere tilbake til Pingvinbukta.] -> pingvinbukta.landing
}

= runde_1_forsvar
ZAP! Kong Frost skyter glitrende froststråler fra istappstaven sin mot dere!
{
- varmekappe:
  Flammekappen din smelter froststrålen til en liten vanndam – FRES!
- skjold:
  Du hever Karamellskjoldet, og froststrålen spretter rett opp i skyene!
- hjelm:
  Vikinghjelmen din tar imot støtet med et høyt KLANG!
- else:
  ~ hjerter -= 1
  BRRR! Froststrålen fryser støvlene dine et lite øyeblikk!
}
{ hjerter <= 0:
  «Altfor kaldt! Hold deg fast, {navn}!» roper Tassen. # CLASS: speaker-tassen
  + [Tilbake til Trehytta!] -> trehytte.reddet
- else:
  + [Angrip Kong Frost nå!] -> runde_1_angrep
  + {hjerter < maks_hjerter and mat > 0} [Spis en pannekake raskt!]
    -> spis_snacks ->
    -> runde_1_angrep
  + [Gå tilbake til Pingvinbukta.] -> pingvinbukta.landing
}

= runde_1_angrep
{ sverd:
  Du spretter høyt opp og slår med Stjernesverdet mot istappstaven hans – KNAS!
- else:
  Tassen ruller seg sammen til en sprettball og sender deg opp så du vipper kronen hans på skjeve – BOING!
}
«Au! Pass på den fine istappkronen min!» hyler Kong Frost. # CLASS: speaker-kongfrost
«Nå blir jeg sinna! Våkn opp, store snøtroll!» # CLASS: speaker-kongfrost
-> runde_2_monster

= runde_2_monster
DUNK! DUNK! Et digert, klønete <strong>Snøtroll</strong> reiser seg opp av snøen og svinger en isklubbe!
{ Beskyttelse() >= 2 or (Beskyttelse() == 1 and RANDOM(1, 3) <= 2):
  Du dukker unna isklubben med superutstyret ditt så snøen fyker!
- else:
  ~ hjerter -= 1
  Snøtrollet rister bakken så du ramler i en snøfonn og mister ett hjerte!
}
{ hjerter <= 0:
  «Vi henter mer krefter i Trehytta!» roper Tassen og plukker deg opp! # CLASS: speaker-tassen
  + [Tilbake til Trehytta!] -> trehytte.reddet
- else:
  + {sverd} [Kutt beina til Snøtrollet med Stjernesverdet!] -> seier
  + [La Tassen snurre revehalen rundt beina til Snøtrollet!] -> seier
  + {hjerter < maks_hjerter and mat > 0} [Spis en pannekake først!]
    -> spis_snacks ->
    -> seier
}

= seier
~ har_sukkerstjerne = true
KRASJ! Snøtrollet snubler rett inn i Kong Frost så begge ruller som en kjempesnøball!
⭐ Den magiske <strong>Sukkerstjernen</strong> spretter høyt opp i luften – og du griper den med begge hender!
«Ååå! Jeg ville jo bare ha litt lys og besøk her oppe på fjellet!» snufser Kong Frost fra snøhaugen. # CLASS: speaker-kongfrost
+ «Du kan vinke til oss fra kakefesten hvis du lover å ikke stjele mer!» # CLASS: speaker-helt
  «Jippi! Da tar jeg med Kaptein Plask!» smiler Kong Frost mye blidere. # CLASS: speaker-kongfrost
  -> etter_seier
+ «Ikke ta flere stjerner, Kong Frost! Ha det!» # CLASS: speaker-helt
  «Greit, greit!» mumler Kong Frost og børster snø av kappen. # CLASS: speaker-kongfrost
  -> etter_seier

= etter_seier
«Fantastisk jobbet, {navn}! Nå skynder vi oss tilbake til Prinsesse Karamella i Karamellriket for å få premien vår!» jubler Tassen. # CLASS: speaker-tassen
+ [Gå ned til Pingvinbukta (mot Karamellriket)!] -> pingvinbukta.landing
