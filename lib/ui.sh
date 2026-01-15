#!/bin/bash

function showTitle(){
	local title="$*";

	echo "   ___ _    ___ _____ _   ___ _  _____ ";
	echo "  / __| |  |_ _|_   _/_\\ / __| |/ / __|";
	echo " | (__| |__ | |  | |/ _ \\\\__ \\ ' <\\__ \\";
	echo "  \\___|____|___| |_/_/ \\_\\___/_|\\_\\___/";
	echo "                                       ";

	echo " Current tasks list:";
	echo "";
	echo " Name";
	echo " ====";
	echo "$title";
}

currentTasksList="Task 1";

showTitle $currentTasksList;
