# Show Object ID from App (client) ID:
az ad app show --id "▓▓▓▒▒▒▒░-░▓░▒-▒░▒▓-▒▓░▓-▒▒▒░▒▒" --query id -o tsv
 
# Generate a new secret
az ad app credential reset \
    --id "▓▓▓▒▒▒▒░-░▓░▒-▒░▒▓-▒▓░▓-▒▒▒░▒▒" --append \
    --display-name $SECRET_NAME \
    --years 1

