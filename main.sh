#!/bin/bash

BASE_DIR=$(pwd)
CONFIG_DIR="$BASE_DIR/config"
LIB_DIR="$BASE_DIR/lib"
STATE_DIR="$BASE_DIR/state"
TOKEN_FILE="$STATE_DIR/token.json"
CALLBACK_HTML="$LIB_DIR/callback.html"

mkdir -p "$STATE_DIR"

source "$CONFIG_DIR/config.sh"
source "$LIB_DIR/oauth.sh"

oauth_login
