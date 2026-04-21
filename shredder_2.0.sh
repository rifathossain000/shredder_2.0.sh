#!/bin/bash

sleep 2s
echo "This script will remove your selected file content."

sleep 1s
echo -n "Type your file name "
read -p "> " selected_file



if [[ -e "$selected_file" ]]; then

	# A dots function
	dots() {
		for ((i=1; i<=3; i++))
		do
			sleep 1s
			echo -n "."

		done

	}
	

	if [[ ! -s "$selected_file" ]]; then
		echo -n "processing"
		# dots function call
		dots

		echo #for blank line
		echo ":0	File already empty."

	else


		sleep 1s
		echo "Yes, file exist."

		sleep 1s
		echo -n "processing"

		#dots function call
		dots

		# exact script
		cat /dev/null > "$selected_file"


		echo #for next line
		echo "File empty successfully >>>"

	fi

else

	sleep 1s
	echo "No! File not exist."

	rm "$selected_file" > /dev/null 2>&1 

	sleep 1s
	echo "Use file path and try again..."


fi


cat "$selected_file"

echo -e "\n"

sleep 5s
clear
