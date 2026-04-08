#!/bin/bash

raspistill -t 0 &
PREVIEW_PID=$!
sleep 2
kill $PREVIEW_PID
raspistill -t 1 --nopreview -o  "image_$(date +%s).jpg"

