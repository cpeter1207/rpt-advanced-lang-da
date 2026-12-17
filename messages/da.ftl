no-links =
    .text = INGEN FORBINDELSER
    .tts = Ingen forbindelser
    .morse = INGEN FORBINDELSER

incoming-text =
    .text = { $source } siger: { $body }
    .tts = { $kind ->
        [node] Node { $source } siger: { $body }
       *[callsign] { $source } siger: { $body }
        }
    .morse = { $source } SIGER { $body }

peer-connected-local =
    .text = { $peer } tilsluttet
    .tts = { $peer } tilsluttet
    .morse = { $peer } TILSLUTTET

peer-disconnected-local =
    .text = { $peer } frakoblet
    .tts = { $peer } frakoblet
    .morse = { $peer } FRAKOBLET

link-status =
    .text = { $count ->
        [1] LINK { $peer } { $mode ->
            [transceive] SEND MODTAG
            [monitor] LYT
           *[local] LOKAL
        }
       *[other] { $count } LINKS { $peer } { $mode ->
            [transceive] SEND MODTAG
            [monitor] LYT
           *[local] LOKAL
        }
    }
    .tts = { $count ->
        [1] Forbindelse til { $peer }, { $mode ->
            [transceive] send og modtag
            [monitor] kun lytning
           *[local] lokal
        }
       *[other] { $count } forbindelser. { $peer }, { $mode ->
            [transceive] send og modtag
            [monitor] kun lytning
           *[local] lokal
        }
    }
    .morse = { $count ->
        [1] LINK { $peer } { $mode ->
            [transceive] SEND MODTAG
            [monitor] LYT
           *[local] LOKAL
        }
       *[other] { $count } LINKS { $peer } { $mode ->
            [transceive] SEND MODTAG
            [monitor] LYT
           *[local] LOKAL
        }
    }

last-keyed-none =
    .text = INGEN SENDING
    .tts = Ingen station har sendt endnu
    .morse = INGEN SENDING

last-keyed =
    .text = SENESTE TX { $peer }
    .tts = Node { $peer } sendte sidst
    .morse = SENESTE TX { $peer }

peer-connected-third-party =
    .text = { $first } FORBUNDET TIL { $second }
    .tts = { $first } forbundet til { $second }
    .morse = { $first } FORBUNDET TIL { $second }

peer-disconnected-third-party =
    .text = { $first } FRAKOBLET { $second }
    .tts = { $first } frakoblet { $second }
    .morse = { $first } FRAKOBLET { $second }

day-of-week =
    .text = { $day ->
        [sunday] Søndag
        [monday] Mandag
        [tuesday] Tirsdag
        [wednesday] Onsdag
        [thursday] Torsdag
        [friday] Fredag
        *[saturday] Lørdag
    }
    .tts = { $day ->
        [sunday] Søndag
        [monday] Mandag
        [tuesday] Tirsdag
        [wednesday] Onsdag
        [thursday] Torsdag
        [friday] Fredag
        *[saturday] Lørdag
    }
    .morse = { $day ->
        [sunday] SOENDAG
        [monday] MANDAG
        [tuesday] TIRSDAG
        [wednesday] ONSDAG
        [thursday] TORSDAG
        [friday] FREDAG
        *[saturday] LOERDAG
    }

greeting-morning =
    .text = Godmorgen
    .tts = Godmorgen
    .morse = GODMORGEN

greeting-afternoon =
    .text = God eftermiddag
    .tts = God eftermiddag
    .morse = GOD EFTERMIDDAG

greeting-evening =
    .text = Godaften
    .tts = Godaften
    .morse = GODAFTEN

time-announcement =
    .text = { $greeting_text }. Klokken er { $time }.
    .tts = { $greeting_tts }. Klokken er { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour }{ $join }{ $exact_hour ->
        [yes] præcis
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }og{ $join }{ $second_number ->
                [1] ét sekund
               *[other] { $second }{ $join }sekunder
            }
           *[no] { "" }
        }
    }{ $join }{ $period ->
        [am] { $hour ->
            [tolv] om natten
            [et] om natten
            [to] om natten
            [tre] om natten
            [fire] om natten
            [ti] om formiddagen
            [elleve] om formiddagen
           *[other] om morgenen
        }
       *[pm] { $hour ->
            [tolv] midt på dagen
            [et] om eftermiddagen
            [to] om eftermiddagen
            [tre] om eftermiddagen
            [fire] om eftermiddagen
            [fem] om eftermiddagen
           *[other] om aftenen
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $exact_hour ->
        [yes] { $hour ->
            [nul] midnat
           *[other] { $hour }{ $join }præcis
        }
       *[no] { $hour }{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }og{ $join }{ $second_number ->
                [1] ét sekund
               *[other] { $second }{ $join }sekunder
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = nul{ $join }{ $number ->
        [0] nul
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] nul
        [1] et
        [2] to
        [3] tre
        [4] fire
        [5] fem
        [6] seks
        [7] syv
        [8] otte
        [9] ni
        [10] ti
        [11] elleve
        [12] tolv
        [13] tretten
        [14] fjorten
        [15] femten
        [16] seksten
        [17] sytten
        [18] atten
        [19] nitten
        [20] tyve
        [21] enogtyve
        [22] toogtyve
        [23] treogtyve
        [24] fireogtyve
        [25] femogtyve
        [26] seksogtyve
        [27] syvogtyve
        [28] otteogtyve
        [29] niogtyve
        [30] tredive
        [31] enogtredive
        [32] toogtredive
        [33] treogtredive
        [34] fireogtredive
        [35] femogtredive
        [36] seksogtredive
        [37] syvogtredive
        [38] otteogtredive
        [39] niogtredive
        [40] fyrre
        [41] enogfyrre
        [42] toogfyrre
        [43] treogfyrre
        [44] fireogfyrre
        [45] femogfyrre
        [46] seksogfyrre
        [47] syvogfyrre
        [48] otteogfyrre
        [49] niogfyrre
        [50] halvtreds
        [51] enoghalvtreds
        [52] tooghalvtreds
        [53] treoghalvtreds
        [54] fireoghalvtreds
        [55] femoghalvtreds
        [56] seksoghalvtreds
        [57] syvoghalvtreds
        [58] otteoghalvtreds
        [59] nioghalvtreds
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = Node,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Klokken er { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatur: { $temperature }
    .tts = Temperaturen er { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } utilgængelig
    .tts = { $label } er utilgængelig.
    .morse = { $label } IKKE TILG

site-query-unavailable =
    .text = Den ønskede måling er ikke tilgængelig
    .tts = Den ønskede måling er ikke tilgængelig.
    .morse = MAALING IKKE TILG

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } aktiv
    .tts = { $label } er aktiv.
    .morse = { $label } AKTIV

site-input-inactive =
    .text = { $label } inaktiv
    .tts = { $label } er inaktiv.
    .morse = { $label } INAKTIV

site-unit-volts =
    .text = volt
    .tts = volt
    .morse = V

site-unit-amps =
    .text = ampere
    .tts = ampere
    .morse = A

site-unit-celsius =
    .text = grader Celsius
    .tts = grader Celsius
    .morse = C

site-unit-watts =
    .text = watt
    .tts = watt
    .morse = W

site-unit-joules =
    .text = joule
    .tts = joule
    .morse = J

site-unit-rpm =
    .text = omdr./min.
    .tts = omdrejninger pr. minut
    .morse = omdr./min.

site-unit-percent =
    .text = procent
    .tts = procent
    .morse = PROCENT

loop-rejected =
    .text = Forbindelse til node { $node } afvist: ville danne en sløjfe
    .tts = Forbindelse til { $node } afvist for at undgå en forbindelsessløjfe.
    .morse = LINK TIL { $node } AFVIST SLOEJFE

remote-command-unsupported =
    .text = Node { $node } understøtter ikke fjernkommandoer
    .tts = { $node } understøtter ikke fjernkommandoer.
    .morse = Node { $node } understoetter ikke fjernkommandoer

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODE { $node } { $callsign }
       *[node] NODE { $node }
    }

priority-group-selected =
    .text = { $group }: node { $peer } tilsluttet
    .tts = { $group }. { $peer } tilsluttet.
    .morse = { $group } NODE { $peer } TILSLUTTET

priority-group-unavailable =
    .text = { $group } IKKE TILG
    .tts = { $group } er utilgængelig.
    .morse = { $group } IKKE TILG

scheduled-link-change =
    .text = { $direction ->
        [connect] Forbinder til { $target } om { $time_remaining }
       *[disconnect] Kobler fra { $target } om { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] LINK TIL { $target } OM { $time_remaining }
       *[disconnect] FRA { $target } OM { $time_remaining }
        }

repeater-timed-out =
    .text = Repeaterens sendetid udløb efter { $duration }.
    .tts = Repeaterens sendetid udløb efter { $duration }.
    .morse = SENDETID UDLOEB EFTER { $duration }

repeater-timeout-cleared =
    .text = Repeaterens sendetidsgrænse er nulstillet.
    .tts = Repeaterens sendetidsgrænse er nulstillet.
    .morse = SENDETID NULSTILLET

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } måned
           *[other] { $count } måneder
            }
        [week] { $count ->
            [one] { $count } uge
           *[other] { $count } uger
            }
        [day] { $count ->
            [one] { $count } dag
           *[other] { $count } dage
            }
        [hour] { $count ->
            [one] { $count } time
           *[other] { $count } timer
            }
        [minute] { $count ->
            [one] { $count } minut
           *[other] { $count } minutter
            }
       *[second] { $count ->
            [one] { $count } sekund
           *[other] { $count } sekunder
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } og { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Spidsniveau { $peak_dbfs } dBFS. Effektivniveau { $rms_dbfs } dBFS.
    .tts = Spidsniveau { $peak_dbfs } dBFS. Effektivniveau { $rms_dbfs } dBFS.
    .morse = SPIDS { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = ingen cifre
    .tts = ingen cifre
    .morse = INGEN CIFRE
pad-test-overflow =
    .text = for mange cifre
    .tts = for mange cifre
    .morse = FOR MANGE CIFRE
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] stjerne
        [pound] firkant
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] STJERNE
        [pound] FIRKANT
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Fjernkommandoen blev udført.
    .morse = FJERN OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] Fjernradioen er optaget. Prøv igen.
        [stopped] Fjernradioen er ikke tilgængelig.
        [stale_source] Fjernkommandoen blev annulleret.
       *[rejected] Fjernkommandoen mislykkedes. Fejl { $code }.
        }
    .morse = FJERN { $reason ->
        [busy] OPTAGET
        [stopped] STOP
        [stale_source] ANNULL
       *[rejected] FEJL { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] milliwatt
        [3] D C S
        [4] decibel
        [5] ord pr. minut
        [6] forhold
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] FORH
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Modtagefrekvens
        [2] Sendefrekvens
        [3] Modulationstype
        [4] Pasbåndets bredde
        [5] Modtagerens V F O
        [6] Senderens V F O
        [7] Split
        [8] Repeaterforskydning
        [9] Finindstilling af modtagelse
        [10] Finindstilling af sending
        [11] Sendeeffekt
        [12] C T C S S ved sending
        [13] C T C S S ved modtagelse
        [14] D C S ved sending
        [15] D C S ved modtagelse
        [16] C T C S S-kodning
        [17] C T C S S-afkodning
        [20] Sendetast
        [21] Bærebølgedetektion
        [100] Lydforstærkning
        [101] Radiofrekvensforstærkning
        [102] Mikrofonforstærkning
        [103] Støjspærre
        [104] Kompression
        [105] Automatisk forstærkningsregulering
        [106] Mellemfrekvensforskydning
        [107] Forforstærker
        [108] Dæmpeled
        [109] Støjreduktion
        [110] Notchfilter
        [111] Nøglehastighed
        [200] Antenne
        [300] Impulsstøjspærre
        [301] Støjreduktion aktiv
        [302] Automatisk notchfilter
        [303] Manuelt notchfilter
        [304] Kompressor aktiv
        [305] Antennetuner aktiv
        [306] Medlytning
        [307] Finindstilling modtagelse aktiv
        [308] Finindstilling sending aktiv
        [400] Kodningskilde
        [401] Signalkilde til afkodning
        [402] Programmeringskilde til afkodning
        [403] Inverteret D C S ved sending
        [404] Inverteret D C S ved modtagelse
       *[other] Indstilling { $selector }
        }
    .morse = INDST { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Ønskede indstillinger.
        [applied] Anvendte indstillinger.
        [observed] Aflæste indstillinger.
       *[memory] Hukommelsesindstillinger.
        } { $available ->
        [0] Ikke tilgængelig.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] OENSK
        [applied] ANV
        [observed] AFL
       *[memory] MEM
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Modtagefrekvens i hertz
        [tx_hz] Sendefrekvens i hertz
        [mode] Modulationstype
        [bandwidth_hz] Pasbånd i hertz
        [rx_vfo] Modtagerens V F O
        [tx_vfo] Senderens V F O
        [split] Split aktiv
        [offset_hz] Forskydning i hertz
        [rit_hz] Finindstilling modtagelse i hertz
        [rit_enabled] Finindstilling modtagelse aktiv
        [xit_hz] Finindstilling sending i hertz
        [xit_enabled] Finindstilling sending aktiv
        [power_mw] Effekt i milliwatt
        [channel] Kanal
        [encode_source] Kodningskilde
        [encode_control_source] Encoderens styrekilde
        [encode_enabled] Encoder aktiv
        [encode_ctcss_tenths_hz] C T C S S-kodefrekvens i hertz
        [encode_dcs_bits] D C S-kode til kodning
        [encode_inverted] Kodning inverteret
        [decode_source] Afkodningskilde
        [decode_control_source] Dekoderens styrekilde
        [decode_enabled] Dekoder aktiv
        [decode_ctcss_tenths_hz] C T C S S-afkodningsfrekvens i hertz
        [decode_dcs_bits] D C S-kode til afkodning
        [decode_inverted] Afkodning inverteret
        [tx_inhibited] Sending spærret
        [receive_permitted] Modtagelse tilladt
        [serviced_ptt] Anvendt sendetasttilstand
        [running] Scanning kører
        [paused] Scanning sat på pause
        [list] Scanningsliste
        [activity_hold] Scanstop ved aktivitet
        [direction] Scanningsretning
        [priority] Prioritetshukommelse
        [failed_memory] Fejl ved hukommelsesplads
        [last_error] Seneste scanningsfejl
        [deadline_ms] Tid til næste handling i millisekunder
        [skipped] Oversprungne poster
        [dwell_ms] Opholdstid i millisekunder
        [resume_delay_ms] Genoptagelsesforsinkelse i millisekunder
       *[memory] Aktuel hukommelse
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Øvre sidebånd
            [4] Nedre sidebånd
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] Styreenhedens D S P
            [2] Ekstern
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] Styreenhedens D S P
            [2] Ekstern
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] ikke tilgængelig
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Hukommelse
       *[scans] Scanningsliste
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, kode { $selector }. Læs { $read }, skriv { $write }. { $minimum } til { $maximum } { remote-unit.tts }, { $places } decimaler.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Kode { $selector }, valg { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Ikke flere { $catalog ->
        [capabilities] indstillinger
        [memories] hukommelsespladser
       *[scans] scanningslister
        }.
    .morse = SLUT { $catalog ->
        [capabilities] SET
        [memories] MEM
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Kommandosekvens stoppet
    .tts = Kommandosekvens stoppet
    .morse = MAKRO STOPPET

phone-authentication =
    .text = { $state ->
        [login] Indtast postkassens nummer efterfulgt af firkant
        [password] Indtast adgangskoden efterfulgt af firkant
        [authenticated] Logget ind i postkassen
        [unavailable] Den ønskede handling er ikke tilgængelig
        [failed] Kommandoen mislykkedes
       *[retry] Login mislykkedes. Indtast postkassens nummer og tryk på firkant.
        }
    .tts = { $state ->
        [login] Indtast dit postkassenummer efterfulgt af firkant
        [password] Indtast din pinkode efterfulgt af firkant
        [authenticated] Logget ind i postkassen
        [unavailable] Den ønskede handling er ikke tilgængelig
        [failed] Kommandoen mislykkedes
       *[retry] Login mislykkedes. Indtast postkassens nummer og tryk på firkant.
        }
    .morse = { $state ->
        [login] POSTKASSE FIRKANT
        [password] KODE FIRKANT
        [authenticated] LOGIN OK
        [unavailable] HANDLING IKKE TILG
        [failed] KOMMANDOFEJL
       *[retry] LOGINFEJL POSTKASSE FIRKANT
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Den ønskede handling er ikke tilgængelig
        [muted] Lyd slået fra
        [unmuted] Lyd slået til
        [failed] Kommandoen mislykkedes
       *[completed] Kommando udført
        }
    .morse = { $result ->
        [unavailable] HANDLING IKKE TILG
        [muted] LYD FRA
        [unmuted] LYD TIL
        [failed] KOMMANDOFEJL
       *[completed] KOMMANDO OK
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] Linjen er optaget.
        [unanswered] Opkaldet blev ikke besvaret.
        [declined] Opkaldet blev afvist.
       *[failed] Opkaldet kunne ikke gennemføres.
        }
    .morse = OPKALDSFEJL

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Indtast postkassens nummer efterfulgt af { $terminator }.
        [pin] Indtast pinkoden efterfulgt af { $terminator }. { voice-menu-back.tts }
        [retry] Login mislykkedes. Indtast postkassens nummer og { $terminator }.
        [menu] { $voice ->
                [shown] Beskeder: 1. Læg besked: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon til radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Meddelelser: 4.
               *[hidden] { "" }
            } Afslut med { $terminator }.
        [folders] Indbakke: 1. Gemte: 2. { voice-menu-back.tts }
        [inbox] Afspil: 1. Spring over: 2. Gem: 3. Slet: 4. { voice-menu-back.tts }
        [empty] Ikke flere beskeder. { voice-menu-back.tts }
        [destination] Indtast modtagerens postkassenummer og { $terminator }. { voice-menu-back.tts }
        [record-rf] Hold sendetasten inde for at optage. Slip for at afslutte. { voice-menu-back.tts }
        [record-phone] Tal efter tonen. Afslut med { $terminator }. { voice-menu-back.tts }
        [review] Optagelse klar. 1 afspil, 2 optag igen, 3 { $review_action ->
                [send] send
               *[save] gem
            }. { voice-menu-back.tts }
        [saved] Gemt.
        [full] Beskedlageret er fuldt.
        [interval] Interval i minutter efterfulgt af { $terminator }. { voice-menu-back.tts }
        [announcement] Ny meddelelse: 0. Eksisterende: 1. { voice-menu-back.tts }
       *[unavailable] Den ønskede handling er ikke tilgængelig.
        }
    .morse = { $state ->
        [mailbox] Indtast postkassens nummer efterfulgt af { $terminator }.
        [pin] Indtast pinkoden efterfulgt af { $terminator }. { voice-menu-back.morse }
        [retry] Login mislykkedes. Indtast postkassens nummer og { $terminator }.
        [menu] { $voice ->
                [shown] Beskeder: 1. Laeg besked: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon til radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Meddelelser: 4.
               *[hidden] { "" }
            } Afslut med { $terminator }.
        [folders] Indbakke: 1. Gemte: 2. { voice-menu-back.morse }
        [inbox] Afspil: 1. Spring over: 2. Gem: 3. Slet: 4. { voice-menu-back.morse }
        [empty] Ikke flere beskeder. { voice-menu-back.morse }
        [destination] Indtast modtagerens postkassenummer og { $terminator }. { voice-menu-back.morse }
        [record-rf] Hold sendetasten inde for at optage. Slip for at afslutte. { voice-menu-back.morse }
        [record-phone] Tal efter tonen. Afslut med { $terminator }. { voice-menu-back.morse }
        [review] Optagelse klar. 1 afspil, 2 optag igen, 3 { $review_action ->
                [send] send
               *[save] gem
            }. { voice-menu-back.morse }
        [saved] Gemt.
        [full] Beskedlageret er fuldt.
        [interval] Interval i minutter efterfulgt af { $terminator }. { voice-menu-back.morse }
        [announcement] Ny meddelelse: 0. Eksisterende: 1. { voice-menu-back.morse }
       *[unavailable] Den oenskede handling er ikke tilgaengelig.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Tilbage: indtast { $back } nul efterfulgt af { $terminator }.
    .morse = Tilbage: indtast { $back } nul efterfulgt af { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } har én ny besked.
       *[other] { $callsign } har { $count } nye beskeder.
        }
    .morse = { $count ->
        [one] { $callsign } har en ny besked.
       *[other] { $callsign } har { $count } nye beskeder.
        }

voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. Næste: 1. Interval: 2. Optag igen: 3. { voice-menu-back.tts }
    .morse = { $name }. Naeste: 1. Interval: 2. Optag igen: 3. { voice-menu-back.morse }
