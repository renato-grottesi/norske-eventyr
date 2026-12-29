=== langvannet ===

= etter_tap
~ kart_sted = "langvannet"
~ siste_hjem = "langvannet"
~ HelbredAlle()
🛖 Du kommer trygt tilbake til den varme hytta ved <strong>Langvannet på Ler</strong>! Foran peisen får alle de tre følgesvennene dine hvile ut til de har fulle krefter igjen.
-> landing

= landing
~ kart_sted = "langvannet"
~ siste_hjem = "langvannet"
Du er ved den koselige familiehytta ved <strong>Langvannet på Ler</strong>. Vannet ligger speilblankt mellom furutrærne, og rett vestover ruver den snødekte toppen av Vassfjellet!
+ [🔥 Hvil foran peisen i hytta (helbred alle runesteinene gratis)]
  ~ HelbredAlle()
  Det spraker lunt i vedovnen på hytta, og hele laget ditt får fulle hjerter igjen!
  -> landing
+ [🦊 Utforsk grusveien, brygga og skogholtet rundt Langvannet!] -> utforsk
+ {HarKrystallUtvikling()} [✨ Bruk en Runekrystall til utvikling]
  -> bruk_runekrystall ->
  -> landing
+ [🏔️ Begynn klatringen opp til toppen av Vassfjellet!] -> vassfjellet.landing
+ [🌲 Følg stien nordover inn i Bymarka] -> bymarka.landing
+ [🌊 Kjør skogsveien nordøst til Jonsvannet] -> jonsvannet.landing
+ [⛪ Følg hovedveien nordover til Nidarosdomen] -> nidarosdomen.landing

= utforsk
~ temp r = RANDOM(1, 11)
~ temp v = 13
{
- r == 1:  ~ v = 8
- r == 2:  ~ v = 13
- r == 3:  ~ v = 14
- r == 4:  ~ v = 18
- r == 5:  ~ v = 19
- r == 6:  ~ v = 32
- r == 7:  ~ v = 39
- r == 8:  ~ v = 40
- r == 9:  ~ v = 43
- r == 10: ~ v = 54
- else:    ~ v = 71
}
Nede ved brygga og furuskogen rundt Langvannet på Ler dukker et dyr frem i mosen!
~ StartVillKamp(v)
-> kamp ->
{ kamp_tap:
  -> hjemreise
}
-> landing
