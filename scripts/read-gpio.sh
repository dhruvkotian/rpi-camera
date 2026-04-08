#!/bin/bash

PIN=26

# creates gpio file to read status, once
if [ ! -d /sys/class/gpio/gpio$PIN ]; then
    echo $PIN > /sys/class/gpio/export
    echo in > /sys/class/gpio/gpio$PIN/direction
fi

# camera preview on
raspistill -t 0 -p 0,0,1280,720 &
PIDST=$!

# loop
while true; do
   LEVEL=$(cat /sys/class/gpio/gpio$PIN/value)

  if [[ "$LEVEL" -eq 1 ]]; then
   echo "GPIO $PIN HIGH"
   kill $PIDST
   kill $PIDND
   raspistill -o image_$(date +%Y%m%d_%H%M%S).jpg
   raspistill -t 0 -p 0,0,1280,720 &
   PIDND=$!
  else
     echo "GPIO $PIN LOW"
  fi

  sleep 1 # 50ms
done
