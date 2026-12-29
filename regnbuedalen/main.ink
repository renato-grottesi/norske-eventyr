VAR navn = "Theo"
VAR hjerter = 3
VAR maks_hjerter = 3
VAR kart_sted = "trehytte"

// Utstyr og skatter
VAR sverd = false
VAR skjold = false
VAR hjelm = false
VAR varmekappe = false
VAR mat = 1
VAR har_sukkerstjerne = false

// Skattekister funnet (3 stykker!)
VAR kiste_trehytte = false
VAR kiste_grotte = false
VAR kiste_pingvin = false

// Figurer møtt (dukker opp på kartet!)
VAR mott_tassen = true
VAR mott_klink = false
VAR mott_karamella = false
VAR mott_skjelett = false
VAR mott_pingvin = false
VAR mott_kongfrost = false

// Fremgang i møter
VAR skjelett_klart = false
VAR pingvin_klart = false

INCLUDE functions.ink
INCLUDE trehytte.ink
INCLUDE karamellriket.ink
INCLUDE skjelettgrotte.ink
INCLUDE pingvinbukta.ink
INCLUDE frosttoppen.ink

-> trehytte.start
