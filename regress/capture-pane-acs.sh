#!/bin/sh

# capture-pane should output ACS line drawing characters as UTF-8

. ./input-common.inc

check()
{
	name=$1
	shift
	$TMUX capture-pane -t "$name:" "$@" >"$TMP"
	cmp -s "$TMP" "$EXP" || fail "$name ($*)"
}

start_pane g0 12 1 '\033(0mq\033(B> mq'
printf '└─> mq\n' >"$EXP"
check g0 -p
check g0 -pe
check g0 -peC

start_pane g1 12 1 '\033)0\016tq\017> tq'
printf '├─> tq\n' >"$EXP"
check g1 -p
check g1 -pe

# Attributes inside and next to line drawing.
start_pane attr 12 1 '\033(0m\033[1mq\033[0mq\033(B>'
printf '└\033[1m─\033[0m─>\n' >"$EXP"
check attr -pe

# Characters without an ACS mapping are unchanged.
start_pane unmapped 12 1 '\033(0q A\033(B!'
printf '─ A!\n' >"$EXP"
check unmapped -p
check unmapped -pe

exit $exit_status
