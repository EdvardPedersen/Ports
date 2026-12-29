#!/bin/sh

foot -F -o font=monospace:size=28 -e sh -c '
	printf "a = enter\nb = esc\nup = up\ndown = down\n" > /tmp/set_bright.gptk
	/usr/bin/gptokeyb -1 sh -c /tmp/set_bright.gptk >/dev/null 2>&1 &
	G=$!
	ANS=""
	while [ "${ANS}" != "quit" ] ; do
		ANS=$(dialog --stdout --menu "Hacks" 0 0 0 "bdown" "Brightness down" "quit" "Quit") || break
		if [ "${ANS}" = "bdown" ]; then
			B=/sys/class/backlight/ae94000.dsi.0/brightness
			echo $(( $(cat $B) / 2 + 1 )) > $B
		fi
	done
	kill $G
'
