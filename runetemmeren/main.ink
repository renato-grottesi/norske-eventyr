VAR navn = "Oliver"
VAR kart_sted = "lilleby"
VAR siste_hjem = "lilleby"

// Økonomi, gjenstander og belteoppgraderinger
VAR mynter = 25
VAR vafler = 2
VAR honningkaker = 3
VAR gullhonning = 0
VAR runekrystaller = 0
VAR belte_bonus = 0

// De 3 magiske runesteinene på beltet (maks 3 skapninger!)
VAR rune_1 = 0
VAR rune_1_hp = 0
VAR rune_1_xp = 0

VAR rune_2 = 0
VAR rune_2_hp = 0
VAR rune_2_xp = 0

VAR rune_3 = 0
VAR rune_3_hp = 0
VAR rune_3_xp = 0

// Figurer og lokale bosser (dukker opp på Trondheims-kartet når du møter dem!)
VAR mott_renato = false
VAR mott_ordforer = false
VAR seier_ordforer = false

VAR mott_sverre = false
VAR seier_sverre = false

VAR mott_munk = false
VAR seier_munk = false

VAR mott_trollkonge = false
VAR seier_trollkonge = false

VAR mott_erkemester = false
VAR seier_turnering = false

// Kamptilstand
VAR er_boss_kamp = false
VAR boss_navn = ""
VAR fiende_1 = 0
VAR fiende_2 = 0
VAR fiende_3 = 0
VAR fiende_nr = 1
VAR fiende_id = 0
VAR fiende_hp = 0
VAR aktiv_slot = 1
VAR spesial_klar = true
VAR fiende_frosset = false
VAR skjold_aktiv = false
VAR kamp_resultat = false
VAR fanget_i_kamp = false
VAR kamp_tap = false
VAR ny_fangst_id = 0

INCLUDE skapninger.ink
INCLUDE functions.ink
INCLUDE kamp.ink
INCLUDE lilleby.ink
INCLUDE korsvika.ink
INCLUDE midtbyen.ink
INCLUDE kristiansten.ink
INCLUDE sverresborg.ink
INCLUDE bymarka.ink
INCLUDE jonsvannet.ink
INCLUDE munkholmen.ink
INCLUDE langvannet.ink
INCLUDE vassfjellet.ink
INCLUDE nidarosdomen.ink

-> lilleby.oppstart
