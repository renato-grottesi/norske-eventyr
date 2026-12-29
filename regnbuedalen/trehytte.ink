=== trehytte ===

= start
~ kart_sted = "trehytte"
~ hjerter = maks_hjerter
Det er morgen i den koselige Trehytta i Regnbuedalen!
Den magiske reven Tassen strekker den lange, buskete halen sin og gjesper stort.
«God morgen, {navn}! Er du klar for dagens oppdrag?» roper Tassen. # CLASS: speaker-tassen
+ «Ja! Nå drar vi på eventyr!» # CLASS: speaker-helt
  -> klink_alarm

= klink_alarm
~ mott_klink = true
Plutselig triller den lille opptrekks-roboten Klink inn på gulvet så nøkkelen på hodet hans snurrer!
«Pling-plong! Alarm! Den gretne Kong Frost fløy nettopp over Karamellriket!» piper Klink. # CLASS: speaker-klink
«Han rappet den magiske Sukkerstjernen til Prinsesse Karamella!» # CLASS: speaker-klink
«Kom igjen, {navn}! Vi må hjelpe henne!» sier Tassen og logrer med halen. # CLASS: speaker-tassen
-> landing

= landing
~ kart_sted = "trehytte"
Du og Tassen er hjemme i Trehytta.
+ {not kiste_trehytte} [Åpne skattekisten under sengen!] -> kiste
+ {hjerter < maks_hjerter and mat > 0} [Spis en pannekake!]
  -> spis_snacks ->
  -> landing
+ {hjerter < maks_hjerter and mat == 0} [Be Klink steke nye pannekaker!] -> klink_mat
+ [Gå til Karamellriket.] -> karamellriket.landing
+ [Gå til Skjelettgrotten.] -> skjelettgrotte.landing

= kiste
~ kiste_trehytte = true
~ sverd = true
~ mat += 1
🧰 KLIKK! Du åpner den store treskattekisten!
Plutselig spretter en bitteliten frosk med papirkrone ut og lander midt på snuten til Tassen!
«Kvekk!» sier frosken og hopper ut av vinduet.
«Haha, den kilte på snuten!» ler Tassen. # CLASS: speaker-tassen
Nede i kisten finner du det glitrende <strong>Stjernesverdet</strong> ditt og en ekstra <strong>pannekake</strong>!
-> landing

= klink_mat
~ mott_klink = true
~ hjerter = maks_hjerter
~ mat = 1
🥞 Klink snurrer opp nøkkelen sin og steker ferske pannekaker til deg og Tassen!
«Pling! Vær så god, superhelter!» sier Klink blidt. # CLASS: speaker-klink
Nå er alle hjertene dine fulle igjen, og du har en ekstra pannekake i sekken!
-> landing

= reddet
~ kart_sted = "trehytte"
~ mott_klink = true
~ hjerter = maks_hjerter
~ mat += 1
SVUSJ! Tassen trylle-vokser så stor som en hest og bærer deg trygt hjem til Trehytta!
Klink gir dere varm kakao og nystekte pannekaker, så alle hjertene dine er fulle igjen!
«Puh, det gikk bra! Nå prøver vi igjen, {navn}!» sier Tassen. # CLASS: speaker-tassen
-> landing
