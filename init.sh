#!/bin/bash

unzip data.csv.zip
iconv -f ISO-8859-1 -t UTF-8 data.csv > data_utf8.csv
sqlite3 dataset.db < sql/import.sql
