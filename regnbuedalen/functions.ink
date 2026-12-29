=== function AntallKister() ===
~ temp n = 0
{ kiste_trehytte:
  ~ n += 1
}
{ kiste_grotte:
  ~ n += 1
}
{ kiste_pingvin:
  ~ n += 1
}
~ return n

=== function Beskyttelse() ===
~ temp p = 0
{ skjold:
  ~ p += 1
}
{ hjelm:
  ~ p += 1
}
{ varmekappe:
  ~ p += 1
}
~ return p

=== spis_snacks ===
«Skal vi ta en pannekakepause, kompis?» spør tryllevennen din, reven Tassen. # CLASS: speaker-tassen
Du har {mat} {mat == 1:pannekake|pannekaker} i sekken.
+ {mat > 0 and hjerter < maks_hjerter} [Spis en varm pannekake!]
  ~ mat -= 1
  ~ hjerter += 2
  { hjerter > maks_hjerter:
    ~ hjerter = maks_hjerter
  }
  🥞 NAM! Du og Tassen deler en deilig pannekake og kjenner kreftene komme tilbake!
  ->->
+ [Gå videre!]
  ->->
