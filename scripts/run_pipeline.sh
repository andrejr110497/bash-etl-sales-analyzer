#!/bin/bash

echo "Iniciando pipeline ETL..."

bash extract.sh
bash transform.sh
bash load.sh

echo "Pipeline finalizado!"