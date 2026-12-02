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

set EXP  = curso_track
set DATA = /home/tracker/TRACK-1.5.4/rastreamento
set DATT = /home/tracker/TRACK-1.5.4/resultados

mkdir -p ${DATT}/ff_trs ${DATT}/tr_trs

foreach YEAR (`seq $YEAR_INI $YEAR_FIM`)
    foreach SEAS ($SEASONS)
        echo ">>> Rodando Master (${EXP}): ${SEAS} ${YEAR}"
        set FFF = vorticy_filt/ERA5_VOR800_${SEAS}_${YEAR}-filt.dat

        master -c=VOR800_${SEAS}${YEAR}_T42 -d=now -e=track.linux -i=${FFF} -f=${SEAS}${YEAR} -n=1,32,12 -o=${DATA} -j=RUN_AT.in -r=RUN_AT_ -s=RUNDATIN.ERA5_VOR

        # Extração e backup organizado dos arquivos de trajetórias
        gunzip -f ${DATA}/VOR800_${SEAS}${YEAR}_T42/ff_trs_neg.gz
        cp ${DATA}/VOR800_${SEAS}${YEAR}_T42/ff_trs_neg ${DATT}/ff_trs/ff_trs_neg_${SEAS}${YEAR}

        gunzip -f ${DATA}/VOR800_${SEAS}${YEAR}_T42/tr_trs_neg.gz
        cp ${DATA}/VOR800_${SEAS}${YEAR}_T42/tr_trs_neg ${DATT}/tr_trs/tr_trs_neg_${SEAS}${YEAR}

        gunzip -f ${DATA}/VOR800_${SEAS}${YEAR}_T42/ff_trs_pos.gz
        cp ${DATA}/VOR800_${SEAS}${YEAR}_T42/ff_trs_pos ${DATT}/ff_trs/ff_trs_pos_${SEAS}${YEAR}

        gunzip -f ${DATA}/VOR800_${SEAS}${YEAR}_T42/tr_trs_pos.gz
        cp ${DATA}/VOR800_${SEAS}${YEAR}_T42/tr_trs_pos ${DATT}/tr_trs/tr_trs_pos_${SEAS}${YEAR}
    end
end