#!/bin/bash
# =================================
# Projeto: Monitor de Sistema Linux
# Desenvolvido por: NeonGhost
# =================================

VERDE='\033[0;32m'
AZUL='\033[0;34m'
CIANO='\033[0;36m'
AMARELO='\033[0;33m'
RESET='\033[0m'
while true
do

    echo -e "${CIANO}=========================${RESET}"
    echo -e "\033[32m====== MENU LINUX ======="
    echo -e "${AZUL}===== By NeonGhost =====  ${RESET}"
    echo -e "${CIANO}============================${RESET}"
    echo "1 - Informacoes do sistema"
    echo "2 - Espaco em disco"
    echo "3 - Memoria RAM"
    echo "4 - Gerar Relatorio Completo"
    echo -e "5 - Sair\033[0m"

    read -p "Escolha uma opcao: " opcao
   echo ""
    case "$opcao" in
        1)
    echo -e "${CIANO}============================"
    echo -e "${VERDE}== INFORMAÇOES DO SISTEMA =="
    echo -e "${CIANO}============================"
                echo -e "${AZUL}Computador:${RESET} $(hostname)"
                echo -e "${AZUL}Usuario:${RESET} $(whoami)"
                echo -e "${AZUL}Sistema:${RESET} $(uname -s)"
                echo -e "${AZUL}Kernel:${RESET} $(uname -r)"
                echo -e "${AZUL}Arquitetura:${RESET} $(uname -m)"
                echo -e "${AZUL}Processador:${RESET} $(uname -p)" 
                echo "" ;;
        2)
        
            echo -e "${CIANO}============================"
            echo -e "${VERDE}= ARMAZENAMENTO DO SISTEMA ="
            echo -e "${CIANO}============================"
            echo -e "${AZUL}Espaco nos discos:${RESET}"
    echo ""

    df -h -x tmpfs -x devtmpfs

    echo ""
            ;;
        3)
               echo -e "${CIANO}============================"
               echo -e "${VERDE}====== USO DE MEMORIA ======"
               echo -e "${CIANO}============================"
    echo ""
  free -h
    echo ""
            ;;
       4)       
                echo -e "${AMARELO}============================="
                echo -e "${AMARELO}===== RELATORIO SISTEMA ====="
                echo -e "${AMARELO}============================="
                echo -e ""
                echo -e "${VERDE}== INFORMAÇOES DO SISTEMA =="
                echo -e "${AZUL}Computador:${RESET} $(hostname)"
                echo -e "${AZUL}Usuario:${RESET} $(whoami)"
                echo -e "${AZUL}Sistema:${RESET} $(uname -s)"
                echo -e "${AZUL}Kernel:${RESET} $(uname -r)"
                echo -e "${AZUL}Arquitetura:${RESET} $(uname -m)"
                echo -e "${AZUL}Processador:${RESET} $(uname -p)"
  echo ""
                echo -e "${VERDE}==  ARMAZENAMENTO DO SISTEMA =="
                echo -e "${AZUL}Espaco nos discos:${RESET}"
    echo ""

    df -h -x tmpfs -x devtmpfs

    echo ""

               echo -e "${VERDE}==  USO DE MEMORIA ==${RESET}"
    echo ""
  free -h
    echo ""

            ;;
        5)
            echo "Saindo..."
            break
            ;;
        *)
            echo "Opcao invalida"
            ;;
    esac

done
