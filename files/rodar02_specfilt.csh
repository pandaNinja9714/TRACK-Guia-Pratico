#!/bin/csh
set SEASONS = (DJF MAM JJA SON)

if ($#argv == 1) then
    set YEAR_INI = $1
    set YEAR_FIM = $1
else if ($#argv == 2) then
    if ("$2" =~ [0-9]*) then
        set YEAR_INI = $1
        set YEAR_FIM = $2
    else
        set YEAR_INI = $1
        set YEAR_FIM = $1
        set SEASONS = ($2)
    endif
else if ($#argv == 3) then
    set YEAR_INI = $1
    set YEAR_FIM = $2
    set SEASONS = ($3)
else
    echo "Uso: $0 <ano_ini> [ano_fim] [estacao]"
    exit 1
endif

foreach YEAR (`seq $YEAR_INI $YEAR_FIM`)
    foreach SEAS ($SEASONS)
        echo ">>> Filtragem Espectral T42: ${SEAS} ${YEAR}"
        set FILE = vorticy/ERA5_VOR800_${SEAS}_${YEAR}.dat
        set FFF  = ERA5_VOR800_${SEAS}_${YEAR}-filt.dat

        bin/track.linux -i ${FILE} -f filt${SEAS}${YEAR} < specfilt_ERA5.in
        mv outdat/specfil.filt${SEAS}${YEAR}_band000 /home/tracker/TRACK-1.5.4/indat/vorticy_filt/${FFF}
    end
end