#!/bin/bash

echo "Transformando dados..."

# Remove cabeçalho
tail -n +2 temp.csv > clean.csv