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
        echo ">>> Calculando VOR 800 hPa: ${SEAS} ${YEAR}"
        set FILE = ERA5_VOR800_${SEAS}_${YEAR}.dat
        
        rm -f rrr_vor
        sed -e "s/SEA/${SEAS}/g;s/YYYY/${YEAR}/g" calcvor.in > rrr_vor
        bin/track.linux -i wind/ERA5_U800_${SEAS}_${YEAR}.nc -f calcvor_${SEAS}_${YEAR} < rrr_vor >& log_${SEAS}_${YEAR}.txt
        echo ">>> Movendo ${FILE}"
		mv ${FILE} /home/tracker/TRACK-1.5.4/indat/vorticy/${FILE}
		echo ">>> ${FILE} Finaliado"
        
    end
end