#!/bin/bash

echo "Gerando relatório..."

echo "Relatório de Vendas" > ../output/report.txt
echo "-------------------" >> ../output/report.txt

# Soma total
total=$(awk -F',' '{sum += $3} END {print sum}' clean.csv)

echo "Total vendido: R$ $total" >> ../output/report.txt

# Produto mais vendido
awk -F',' '{count[$2]++} END {for (p in count) print count[p], p}' clean.csv | sort -nr | head -1 >> ../output/report.txt