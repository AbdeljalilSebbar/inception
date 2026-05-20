#!/bin/sh

systemctl start nginx
systemctl enable nginx

nginx -g "daemon off;"
