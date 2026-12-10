#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR=$(git rev-parse --show-toplevel)
readonly ROOT_DIR

# Stop the whole script when file discovery fails, even after find produced a partial list.
die() {
	echo "$*" >&2
	exit 1
}

# Return true when an executable command is available on PATH.
is_installed() {
	[[ -x $(command -v "$1") ]]
}

ensure_dependencies() {
	# Check every formatter before the first one can modify the working tree.
	for tool in pyupgrade isort black; do
		if ! is_installed "$tool"; then
			die "Missing required formatter: $tool"
		fi
	done
}

# Run checks without changing files, or finish every fix step even when pyupgrade rewrites files.
# Reference: https://github.com/Ajatt-Tools/ajt_common/blob/4cc6ff57e8e7a174b1c225028b47ed1d319bbd98/format.sh#L92-L108
run_format_tools() {
	local -r check=$1
	shift
	if "$check"; then
		black --check --diff "$@"
		isort --check-only --diff "$@"
		return
	fi
	echo "Running pyupgrade"
	# Unlike Black, pyupgrade cannot read the Python target from pyproject.toml.
	# Successful rewrites must not stop fix mode before isort and Black run.
	pyupgrade --exit-zero-even-if-changed --py313-plus "$@"
	echo "Running isort"
	isort "$@"
	echo "Running black"
	black "$@"
}

# Check and fix modes share one file list, including paths with spaces or newlines.
format_sources() {
	local -r check=$1
	local -a files=()
	# Limit discovery to project Python code and skip Hatch's generated version file.
	mapfile -d '' -t files < <(
		find "$ROOT_DIR/lancet" "$ROOT_DIR/tests" \
		-type f -iname '*.py' ! -path "$ROOT_DIR/lancet/__about__.py" -print0
	)
	# Process substitution runs asynchronously. Wait for find so partial or empty output cannot hide a failure.
	# https://www.gnu.org/software/bash/manual/html_node/Process-Substitution.html
	local -r find_pid=$!
	wait "$find_pid" || die "find returned a non-zero exit code"
	readonly files
	if ((${#files[@]} == 0)); then
		die "No Python files found."
	fi
	echo "Formatting $ROOT_DIR"
	run_format_tools "$check" "${files[@]}"
}

# Keep option traversal here so additional options can stay together as they are added.
main() {
	ensure_dependencies
	cd -- "$ROOT_DIR" || die "can't cd to $ROOT_DIR"
	local check="false" argument=""
	for argument in "$@"; do
		case "$argument" in
		--check)
			check=true
			;;
		*)
			die "Unknown argument: $argument"
			;;
		esac
	done
	readonly check
	format_sources "$check"
}

main "$@"
