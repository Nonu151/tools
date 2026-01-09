#!/bin/bash
clear
figlet -c "vikas solution"
read -p "enter the domain:" domain
echo "1.Nmap scan"
echo "2.subdomain finder"
echo "3.Reverse-ip"
echo "4.Nikto"
echo "5.Web response"
echo "6.system update "
echo "7.A for all"


read -p "enter an option to continue with:" option

case $option in 
	1)
		nmap -sV -p- -v $domain
		;;
	2)
		sublist3r -d $domain
		;;
	3)
		reverse-ip
		;;
	4)
		nikto -h $domain
		;;
	5)
		curl $domain
		;;
	6)
		sudo apt upgrade
		;;
	7)
		nmap -sV -p- -v $domain
		sublist3r -d $domain
		reverse-ip
		nikto -h $domain
		curl $domain
		apt upgrade
		;;
	*)
		echo "invalid option"
		exit
		;;
esac


