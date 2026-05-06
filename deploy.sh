#!/bin/bash
npm run build && docker exec 1Panel-openresty-gSIW nginx -s reload && echo "https://rain.bored-windyar.cn"
