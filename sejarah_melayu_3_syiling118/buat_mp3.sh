#!/data/data/com.termux/files/usr/bin/bash
set -e
cd "$(dirname "$0")"
pip install -q edge-tts
mkdir -p audio
buat(){ echo ">> $1"; edge-tts --voice "$2" --rate="$3" --pitch="$4" --file "teks/$1.txt" --write-media "audio/$1.mp3"; }
buat 01_MM_Pembuka ms-MY-YasminNeural -5% +0Hz
buat 02_TuanSyed ms-MY-OsmanNeural -8% -5Hz
buat 03_ProfSolehah ms-MY-YasminNeural -5% -2Hz
buat 04_ProfSolehah_Hujah ms-MY-YasminNeural -5% -2Hz
buat 05_MM_Penutup ms-MY-YasminNeural -5% +0Hz
printf "file 'audio/01_MM_Pembuka.mp3'\nfile 'audio/02_TuanSyed.mp3'\nfile 'audio/03_ProfSolehah.mp3'\nfile 'audio/04_ProfSolehah_Hujah.mp3'\nfile 'audio/05_MM_Penutup.mp3'\n" > senarai.txt
ffmpeg -y -f concat -safe 0 -i senarai.txt -af loudnorm=I=-16:TP=-1.5:LRA=11 -c:a libmp3lame -b:a 192k audio/00_GABUNG_SEMUA_WATAK.mp3
ls -lh audio/
