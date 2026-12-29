VAR navn = "Oliver"
VAR mynter = 10
VAR hjerter = 3
VAR maks_hjerter = 3
VAR kart_sted = "grotte"
VAR survive_defense = false
VAR successful_attack = false
VAR target = false
VAR festning_klart = false
VAR arena_klart = false

// Utstyrskvalitet
LIST WeaponsQuality = QNone, QWood, QRusty, QSoldier, QMaster

VAR weapon = QNone
VAR bow = QNone
VAR shield = QNone
VAR armour = QNone

VAR epler = 0
VAR kjott = 0
VAR sopp = 0
VAR horn = 0

INCLUDE arena.ink
INCLUDE by.ink
INCLUDE festning.ink
INCLUDE grasmark.ink
INCLUDE grotte.ink
INCLUDE skog.ink
INCLUDE slott.ink
INCLUDE veikryss.ink
INCLUDE functions.ink

-> grotte.landing
