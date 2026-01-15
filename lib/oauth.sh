#!/bin/bash

function oauth_login(){
	firefox "https://accounts.google.com/o/oauth2/v2/auth?scope=https://www.googleapis.com/auth/tasks&response_type=code&state=security_token%3D138r5719ru3e1%26url%3Dhttps%3A%2F%2Foauth2.example.com%2Ftoken&redirect_uri=http://127.0.0.1:9004&client_id=$CLIENT_ID"

	echo "Waiting for authorization on port 9004..."

	local HEADER="HTTP/1.1 200 OK\r\nContent-Type: text/html; charset=UTF-8\r\nConnection: close\r\n\r\n"

	local RESPONSE="${HEADER}$(cat "$CALLBACK_HTML")"

	local RAW_REQUEST=$(echo -e "$RESPONSE" | nc -lN 127.0.0.1 9004)

	local AUTH_CODE=$(echo "$RAW_REQUEST" | grep -oE "code=[^& ]+" | cut -d'=' -f2)

	if [ -n "$AUTH_CODE" ]; then
		echo "Authorization Code Received: $AUTH_CODE"
	else
		echo "Failed to capture authorization code."
		exit 1;
	fi

	local TOKEN=$(curl -X POST "https://oauth2.googleapis.com/token?client_id=$CLIENT_ID&client_secret=$CLIENT_SECRET&code=$AUTH_CODE&grant_type=authorization_code&redirect_uri=http://127.0.0.1:9004")

	if [ ! -d "$BASE_DIR/state" ]; then
		mkdir "$BASE_DIR/state"
	fi

	echo "$TOKEN" >> "$TOKEN_FILE"
}
