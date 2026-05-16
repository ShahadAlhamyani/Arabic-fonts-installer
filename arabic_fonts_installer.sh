#!/bin/bash


echo  " 
        Heey,This script downloads Arabic fonts for Ubuntu by Shahad Alhamyani 
        All fonts are from this site https://arbfonts.com/?utm_source=chatgpt.com 
        These are a few fonts the author personally likes, However u can change them"

printf "\n"
echo "                        🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬"
printf "\n"

mkdir -p ~/arabic_fonts ~/.local/share/fonts #folder contains fonts

DATA="
tasees_saudi_font|Installing tasees font|arbfonts.com//wp-content/fonts/ruqaa-arabic-fonts//Tasees-Saudi.ttf
Aref_Ruqaa|Installing Ruqaa font|arbfonts.com//wp-content/fonts/ruqaa-arabic-fonts//aref-regular.ttf
hawi_t_Diwany|Installing Diwany font|arbfonts.com//wp-content/fonts/unlimited-free-arabic-fonts//hawi_t_Diwany.ttf
Arabic_Typesetting|Installing Typesetting font|arbfonts.com//wp-content/fonts/new-arabic-fonts//4_3D.ttf
A_Thuluth|Installing Thuluth  font|arbfonts.com//wp-content/fonts/unlimited-free-arabic-fonts//A.Thuluth_p30download.com_.ttf
"

echo "$DATA" | while IFS='|' read name message URL 
do 

  if [ -z "$name" ] || [ -z "$URL" ]; then
    continue
  fi

  echo "$message"
  echo "downloading: $name"
  wget -P ~/arabic_fonts "$URL"


  if [ $? -eq 0 ]; then 
    echo "$name installed successfully"
  else
    echo "failed to instsall $name"  
  fi

  done

printf "\n"
printf "\n"

  cp ~/arabic_fonts/*.ttf ~/.local/share/fonts/ > /dev/null

  echo "refreshing font cache.."
  fc-cache -fv > /dev/null

printf "\n"
printf "\n"
echo "                        🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬🌊🐬"
printf "\n"
echo "That's it, see you whenever something tickles me (;"  