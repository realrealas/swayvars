#!/usr/bin/env bash
#
# Put Sway variables into a Bash associative array

swayvars() {
	local prefix="${*:-}"
	local pattern='^.+[[:blank:]]*set[[:blank:]]*\$([[:graph:]]+)[[:blank:]]*(.+)$'
	local -A SWAYVARS
	local -a logs

	readarray -t logs < <(sway --validate --verbose 2>&1)

	for line in "${logs[@]}"
	do
		if [[ "${line}" =~ ${pattern} ]]
		then
			key="${prefix}${BASH_REMATCH[1]}"
			value="${BASH_REMATCH[2]//\~/${HOME}}"
			SWAYVARS+=(["${key}"]="${value}")
		fi
	done

	declare -p SWAYVARS || return
}

# Return trick from Dave Eddy (YSAP)
if ( return 0 &>/dev/null )
then
	# Script is being sourced
	true
else
	# Script is being executed directly
	swayvars "${@}"
fi
