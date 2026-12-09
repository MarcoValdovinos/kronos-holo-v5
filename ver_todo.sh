#!/bin/bash
echo "===== GIT ====="
git log --oneline -5
git status --short
echo ""
echo "===== ESTRUCTURA ====="
find . -maxdepth 2 -type d | sort
echo ""
echo "===== ARCHIVOS ====="
find . -type f -not -path "./lib/*" -not -path "./out/*" -not -path "./cache/*" -not -path "./.git/*" | sort
echo ""
echo "===== FORGE BUILD ====="
forge build 2>&1 | tail -20
echo ""
echo "===== FORGE TEST ====="
forge test 2>&1 | tail -30
echo ""
echo "===== MANIFIESTO SHA ====="
sha256sum manifiesto_kronos_2026.md
cat PRUEBA_FINAL_7_CONTRATOS.json
echo ""
echo "===== CONTRATOS ONCHAIN ====="
export SEPOLIA_RPC="https://ethereum-sepolia-rpc.publicnode.com"
for c in 0xd34Dd23779567c2Fa807FDa10786A3d780f9dDF8 0xC17d2A5FAddD8AFd7E5B51E68e64aa1862d2A119 0x34c09e700E9f927C67793B78513cefD1657ef6Fd 0x2b99551481E4639E83eE4548F7F1BBeD04A140F7 0x93c450ac582a73cd3e88372d9476eb8d90a99d89 0xa9fBFF834B948cA24A24d1b5f798b0A0dDa8d1d3 0xc0D0CD026E950e9c71B18FE3cB4658A82f0dE5DC; do
  echo "$c : $(cast code --rpc-url $SEPOLIA_RPC $c | wc -c) bytes de codigo"
done
