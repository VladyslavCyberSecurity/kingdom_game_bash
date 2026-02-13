#!/bin/bash

faith=0
honor=0
darkness=0
current_scene="castle"
game_running=true

-------------------------------------
       M A I N   S C E N E
-------------------------------------
castle() {
    clear
    echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
    echo "You are in castle. King is dying."
    echo
    echo "1) Go to monastery"
    echo "2) Marry princess"
    echo "3) Kill everyone"
    read choice

    case $choice in
        1) faith=$((faith+20)); current_scene="monastery" ;;
        2) honor=$((honor+10)); current_scene="marrige" ;;
        3) darkness=$((darkness+30)); current_scene="start_tyrany" ;;
        *) echo "Invalid choice"; sleep 1 ;;
    esac
}

---------------------------------------
	M O N A S T E R Y 
---------------------------------------
monastery() {
    clear
    echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
    echo "Old monk speaks about temple."
    echo
    echo "1) Pray"
    echo "2) Return to castle"
    read choice

    case $choice in
        1) faith=$((faith+40)); current_scene="temple" ;;
        2) honor=$((honor+20)); current_scene="castle_fire" ;;
        *) echo "Invalid choice"; sleep 1 ;;
    esac
}

temple() {
    clear
    echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
    echo "You enter the temple..."
    echo

    if [ $faith -gt 50 ]; then
        echo "You become holy knight."
        current_scene="ending_light"
    else
        echo "You are not worthy."
        current_scene="ending_neutral"
    fi

    sleep 3
}

castle_fire() {
	clear
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	echo "City in war. Fire, blood, death everywhere"
	echo
	echo "1) Join to munity"
	echo "2) Save princess"
	read choice
	
	case $choice in
		1) darkness=$((darkness+30)); current_scene="ending_dark" ;;
		2) honor=$((honor+30)); current_scene="ending_peace" ;;
		*) echo "Invalid choice"; sleep 1;;
	esac
}

-----------------------------------------------
	M A R R Y  S C E N E
-----------------------------------------------
marrige() {
	clear
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	echo "You marrige with princess."
	echo "But traitors have rebelled."
	echo "You need to make a choice."
	echo
	echo "1) Save princess"
	echo "2) Join to your brave army"
	read choice
	
	case $choice in 
		1) honor=$((honor+10)); current_scene="scene_fall";;
		2) honor=$((honor+20)); current_scene="ending_brave";;
		*) echo "Invalid choice"; sleep 1;;
	esac
}

scene_fall() {
	clear
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	echo "Your army is fall,"
	echo "and traitors is come."
	echo
	echo "1) Escape with princess"
	echo "2) Battle to end"
	read choice
	
	case $choice in
		1) darkness=$((darkness+10)); current_scene="forest";;
		2) honor=$((honor+20)); current_scene="ending_fall";;
		*) echo "Invalid choice"; sleep 1;;
	esac
}

forest() {
	clear
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	echo "You escape from kingdom,"
	echo "You with your princess."
	echo "And now there is an opportunity to"
	echo "start a peaceful life"
	echo
	echo "1) Built a house, make a bread, love you princess"
	echo "2) Return and kill a traitor"
	read choice
	
	case $choice in
		1) faith=$((faith+20)); current_scene="ending_best";;
		2) honor=$((honor+10)); current_scene="ending_stupid";;
		*) echo "Invalid choice"; sleep 1;;
	esac
}

------------------------------------------------
		T Y R A N Y
------------------------------------------------
start_tyrany() {
	clear
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	echo "You join to traitor."
	echo "You kill everyone."
	echo "Kill childs, womens, slave princess"
	echo
	echo "1)Kill the princess"
	echo "2)Rape princess"
	read choice
	
	case $choice in 
		1) darkness=$((darkness+20)); current_scene="ending_dark";;
		2) darkness=$((darkness+50)); current_scene="ending_rape";;
		*) echo "Invalid choice"; sleep 1;;
	esac
}


------------------------------------------------
	        E N D I N G
------------------------------------------------
ending_best() {
	clear
	echo "BEST ENDING"
	echo "You live beautiful live with your love"
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	game_running=false
}

ending_stupid() {
	clear
	echo "STUPID ENDING"
	echo "You return in kingdom"
	echo "Traitor kill you"
	echo "You die"
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	game_running=false
}

ending_fall() {
	clear
	echo "FALL ENDING"
	echo "You die with your love, army and all kingdom"
	echo "Tyrany won"
	echo "The last thing you saw,"
	echo "is your beautiful princess"
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	game_running=false
}

ending_brave() {
	clear
	echo "BRAVE ENDING"
	echo "You won, but were mortally wounded."
	echo "You die contemplating sunset."
	echo "Everyone liked you. Thousands pf peasants came to your funeral."
	echo "Even the kings came to respect you"
	echo "The memory of you will always live"
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	game_running=false
}



ending_dark() {
    clear
    echo "DARK ENDING"
    echo "You become tyrant. Kill everyone. Noone like you"
    echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
    game_running=false
}

ending_rape() {
	clear
	echo "WORST ENDING"
	echo "You rape princess, fucking shame."
	echo "Princess  birth son before die."
	echo "Boy frow up and kill you."
	echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
	game_running=false
}



ending_peace() {
    clear
    echo "PEACE ENDING"
    echo "You saved kingdom, saved and marrige princess."
    echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
    game_running=false
}

ending_light() {
    clear
    echo "LIGHT ENDING"
    echo "You saved the kingdom."
    echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
    game_running=false
}

ending_neutral() {
    clear
    echo "NEUTRAL ENDING"
    echo "You disappear in history."
    echo "Honor: $honor | Darkness: $darkness | Faith: $faith"
    game_running=false
}


while $game_running; do
    $current_scene
done
