#!/bin/bash
# Colours
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"

#Control C 
function ctrl_c(){
  echo -e "\n\n${redColour}[!] Saliendo....${endColour}"
  exit 1
}

function decrypt(){
if [ -f registro.log ]; then
  encode="$(cat registro.log |awk '/^[0-9]{4}-[0-9]{2}-[0-9]{2}/ {i=NR} {line[NR]=$0} END {for (j=i; j<=NR; j++) print line[j]}' | cut -d ' ' -f2)"
  echo "$encode" | base64 -d  >pass.txt.gpg
  gpg -d pass.txt.gpg >pass.txt
  rm -rf pass.txt.gpg

else
  echo -e "\n\n${yellowColour} [!]${endColour}${greenColour} No se han encotrado registros \n${endColour}"
  echo -e "\n\n${yellowColour}[+]${endColour}${greenColour} Se va a porceder a crear un nuevo registro \n${endColour}"


  touch registro.log
  touch pass.txt

  echo "La fecha de creacion es $(date '+%Y-%m-%d')" >>pass.txt
  read -p "Establece la contraseña del Gestor de Contraseñas:" Main_passwd
  echo "$Main_passwd"|sha512sum >registro.log
   gpg -c --batch --yes --passphrase "$Main_passwd" pass.txt
   rm -rf pass.txt
   code="$(base64 pass.txt.gpg)"
   echo "$(date '+%Y-%m-%d') $code" >>registro.log
   rm -rf pass.txt.gpg
   echo -e "\n\n${yellowColour}[+]${endColour}${greenColour} El registro se ha creado de forma Exitosa \n${endColour}"

fi
}


function ecryptNew() {
  if [ -f pass.txt ]; then
    Main_passwd="$(cat registro.log | head -n1 | cut -d ' ' -f1)"
    read -p "Introduce la contraseña: " user_passwd
    sleep 3
    clear
    user_passwd_Hash="$(echo "$user_passwd"|sha512sum | cut -d ' ' -f1)"
    #echo "$Main_passwd - $user_passwd_Hash"

    if [[ "$Main_passwd" == "$user_passwd_Hash" ]]; then
      echo -e "\n\n${yellowColour}[+]${endColour}${greenColour} La contraseña es correcta \n${endColour}"

      gpg -c --batch --yes --passphrase "$user_passwd" pass.txt
      rm -f pass.txt
      code="$(base64 pass.txt.gpg)"
      echo "$(date '+%Y-%m-%d') $code" >>registro.log
      rm -f pass.txt.gpg

      echo -e "\n\n${yellowColour}[+]${endColour}${greenColour} El registro se ha creado de forma Exitosa \n${endColour}"
    else
      echo -e "\n\n${redColour}[!] Contraseña Incorrecta${endColour}\n"
      echo -e "\n\n${redColour}[!] Operación cancelada${endColour}\n"
    fi
  else
    echo -e "\n\n${redColour}[!] Ha ocurrido un problema${endColour}\n"
    # exit 1
  fi
}


function addEntry(){
echo -e "\n\n${yellowColour} [+]${endColour} ${greenColour} Añadiendo una nueva entrada \n${endColour}"
read -p "Introduce el nombre del servico:" name
read -p "Introduce la URL/Ip del servicio:" link
read -p "Introduce el nombre de usuario:" user
read -p "Introduce la contraseña del servicio:" password
#echo "$name $link $user $password" 
echo "$name $link $user $password" >> pass.txt

echo -e "\n\n${yellowColour} [+]${endColour} ${greenColour} Se ha creado la entrada correctamente  \n${endColour}"
}

function searchEntry(){
echo -e "\n\n${yellowColour} [+]${endColour} ${greenColour} Buscando entrada\n${endColour}"
#cat pass.txt
read -p "Buscar por nombre de servicio , por nombre de usario por URL/Ip o por contraseña:" search 
cat pass.txt | grep "$search"
rm -rf pass.txt
}

function deleteEntry(){
read -p "Introduce el nombre del servico a eliminar:" name
read -p "Introduce la URL/Ip del servicio:" link
read -p "Introduce el nombre de usuario:" user

  Number_Line_delete="$(cat pass.txt | grep -n -E "$name|$link|$user"|head -n1 | cut -d ':' -f1)"

  sed  -i "${Number_Line_delete}d" pass.txt
}

trap ctrl_c INT

while true ; do 
echo -e "\n\n${yellowColour} [+]${endColour} ${greenColour} Selecione una Opción\n${endColour}"
echo -e "${purpleColour} 1) ${endColour} ${grayColour} Crear nueva entrada ${endColour}"
echo -e "${purpleColour} 2) ${endColour} ${grayColour} Consultar una entrada  ${endColour}"
echo -e "${purpleColour} 3) ${endColour} ${grayColour} Eliminar una entrada entrada ${endColour}"
echo -e "${purpleColour} 9) ${endColour} ${grayColour} Salir  ${endColour}"
read options 

case $options in
  1)
   decrypt ;addEntry ; ecryptNew;  break ;;
  2)
    decrypt ;searchEntry ;  break ;;
  3)
   decrypt ;deleteEntry ;  ecryptNew; break ;; 
  9)
   break ;;

esac 
done

