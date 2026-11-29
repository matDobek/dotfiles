#!/usr/bin/env bash

# xev | grep button
#
# FOR W/E reason when I set button 3 it actually sets button 2
# ratbagctl logitech-g600 button 8 action set button 3

# Middle click (ratbag button 3 corresponds to X11 button 2).

ratbagctl "Logitech Gaming Mouse G600" button 8 action set macro 'KEY_F1'
ratbagctl "Logitech Gaming Mouse G600" button 9 action set macro 'KEY_F2'
ratbagctl "Logitech Gaming Mouse G600" button 10 action set macro 'KEY_F3'

ratbagctl "Logitech Gaming Mouse G600" button 11 action set macro 'KEY_HOME'
# ratbagctl "Logitech Gaming Mouse G600" button 11 action set button 3

ratbagctl "Logitech Gaming Mouse G600" button 12 action set macro 'KEY_F5'
ratbagctl "Logitech Gaming Mouse G600" button 13 action set macro 'KEY_F6'
ratbagctl "Logitech Gaming Mouse G600" button 14 action set macro 'KEY_F7'
ratbagctl "Logitech Gaming Mouse G600" button 15 action set macro 'KEY_F8'
ratbagctl "Logitech Gaming Mouse G600" button 16 action set macro 'KEY_F9'
ratbagctl "Logitech Gaming Mouse G600" button 17 action set macro 'KEY_F10'
ratbagctl "Logitech Gaming Mouse G600" button 18 action set macro 'KEY_F11'
ratbagctl "Logitech Gaming Mouse G600" button 19 action set macro 'KEY_F12'
