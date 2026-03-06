#!/bin/bash
#led-hw4.sh
# A small Bash script that takes 2 command line args to set up User LED3 to 
# blink n times with 1 second delay

#Setup path to led3
LED3_PATH=/sys/class/leds/beaglebone:green:usr3

#Setup path to other LEDs
LED0_PATH=/sys/class/leds/beaglebone:green:usr0
LED1_PATH=/sys/class/leds/beaglebone:green:usr1
LED2_PATH=/sys/class/leds/beaglebone:green:usr2


# Set trigger to [none]
function removeTrigger
{
  echo "none" >> "$LED3_PATH/trigger"
}
# Set trigger to [none] for other LEDs and turn them off to better visualize
echo "none" >> "$LED0_PATH/trigger"
echo "none" >> "$LED1_PATH/trigger"
echo "none" >> "$LED2_PATH/trigger"

echo "0" >> "$LED0_PATH/brightness"
echo "0" >> "$LED1_PATH/brightness"
echo "0" >> "$LED2_PATH/brightness"

echo "Starting the LED Bash Script"
if [ $# -eq 0 ]; then
  echo "There are no arguments. Usage is:"
  echo -e " $0 Command \n  where command is one of "
  echo -e " on, off, flash, status, or blink n  \n e.g. bashLED blink 10 "
  exit 2
fi
echo "The LED Command that was passed is: $1"
if [ "$1" == "on" ]; then
  echo "Turning the LED on"
  removeTrigger
  echo "1" >> "$LED3_PATH/brightness"
elif [ "$1" == "off" ]; then
  echo "Turning the LED off"
  removeTrigger
  echo "0" >> "$LED3_PATH/brightness"
elif [ "$1" == "flash" ]; then
  echo "Flashing the LED"
  removeTrigger
  echo "timer" >> "$LED3_PATH/trigger"
  sleep 1
  echo "100" >> "$LED3_PATH/delay_off"
  echo "100" >> "$LED3_PATH/delay_on"
elif [ "$1" == "status" ]; then
  cat "$LED3_PATH/trigger";
elif [ "$1" == "blink"  ]; then
  if [ "$#" -lt 2 ]; then
    echo -e "Error: Missing Argument for amount of blinks"
    echo -e "e.g: $0 blink <n> "
    exit 3
  fi
  echo -e "Now Blinking the LED $2 times"
  removeTrigger
  for((i=0; i<$2; i++))
  do
    echo "1" >> "$LED3_PATH/brightness"
    sleep 1
    echo "0" >> "$LED3_PATH/brightness"
    sleep 1
  done

fi
echo "End of the LED Bash Script"
