#!/bin/bash

file="tekst.txt"
key_private="key.txt"
signature="sig.txt"

#Sprawdzenie czy plik istnieje
if [ ! -f "$file" ]; then
	echo "Plik nie istnieje"
	exit 1
fi

#Generowanie klucza prywatnego jeśli nie istnieje
if [ ! -f "$key_private" ]; then 
	openssl genpkey -algorithm RSA -out "$key_private" -pkeyopt rsa_keygen_bits:2048
	echo "Wygenerowano nowy klucz prywatny"
fi

#Wyciągnięcie klucza publiczego
openssl rsa -in "$key_private" -pubout -out public_key.txt

#Podpisanie pliku
openssl dgst -sha256 -sign "$key_private" -out "$signature" "$file"

echo "Plik podpisany: $signature"

