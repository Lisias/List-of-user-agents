#!/usr/bin/env bash

{
	find $1 -maxdepth 1 -type f -name '*_access.log*' ! -name '*.bz2' -exec cat {} \;
	find $1 -maxdepth 1 -type f -name '*_access.log*.bz2' -exec bzcat {} \;
} | cut -d'"' -f6 | sort | uniq \
	 | grep -Fxvf Android+Webkit+Browser.txt \
	 | grep -Fxvf Chrome.txt \
	 | grep -Fxvf Edge.txt \
	 | grep -Fxvf Firefox.txt \
	 | grep -Fxvf Internet+Explorer.txt \
	 | grep -Fxvf Opera.txt \
	 | grep -Fxvf Safari.txt \
	 | grep -Fxvf attic.txt \
	 | grep -Fxvf misc.txt \
	 | grep -Fxvf newest.txt \


