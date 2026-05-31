#!/bin/bash

file="tekst.txt"
signature="sig.txt"
key_public="public_key.txt"

openssl dgst -sha256 -verify "$key_public" -signature "$signature" "$file"
