#!/bin/sh
# BinRel launcher: checks the program against this plugin's checksums.txt, then runs it.
# It writes nothing to stdout: the agent program reads the MCP frames there.
set -eu
repo="start-hr/binrel"

copy= tmp= rtmp= said=
say() { printf 'binrel: %s\n' "$1" >&2; said=1; }
die() { say "$1"; exit 1; }
trap 'rc=$?; rm -f ${copy:+"$copy"} ${tmp:+"$tmp"} ${rtmp:+"$rtmp"}; [ "$rc" = 0 ] || [ -n "$said" ] || say "could not install the BinRel program in ${B:-?}"; exit "$rc"' EXIT
trap 'exit 1' HUP INT TERM

# The plugin folder is the parent of this script's folder; no harness variable is read.
nosums="the plugin folder of this launcher has no checksums.txt, so BinRel does not start. Install the BinRel plugin again."
case $0 in */*) ;; *) die "$nosums" ;; esac
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." 2>/dev/null && pwd -P) || die "$nosums"
[ -f "$root/checksums.txt" ] || die "$nosums"
[ -n "${BINREL_HOME:-}${HOME:-}" ] || die "could not install the BinRel program in ~/.binrel/bin"
B="${BINREL_HOME:-$HOME/.binrel}/bin"
prog="$B/binrel" rec="$B/binrel.release"

# 1. The target
u="$(uname -s) $(uname -m)"
case $u in
"Darwin arm64") t=aarch64-apple-darwin ;;
"Darwin x86_64") t=x86_64-apple-darwin ;;
"Linux x86_64") t=x86_64-unknown-linux-musl ;;
"Linux aarch64" | "Linux arm64") t=aarch64-unknown-linux-musl ;;
*) die "this computer ($u) has no BinRel release" ;;
esac

# 2. own and want from the plugin's checksums.txt only; a second matching line is a newline: refused
sums="$root/checksums.txt"
bad() { die "the plugin's checksums.txt has no valid line for $1, so BinRel does not start. Update the BinRel plugin in your agent program. In Claude Code: claude plugin update binrel@binrel"; }
own=$(sed -n 's/^version \([0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\)$/\1/p' "$sums" 2>/dev/null) || bad version
case $own in '' | *[!0-9.]*) bad version ;; esac
line=$(grep -E "^$t [0-9a-f]{64} [0-9a-f]{64}\$" "$sums" 2>/dev/null) || bad "$t"
case $line in *[!0-9a-z_\ -]*) bad "$t" ;; esac
arch=${line#* } arch=${arch%% *} want=${line##* }

# 3. The hash tool; none: refuse (fail closed)
if command -v sha256sum >/dev/null 2>&1; then
    h() { sha256sum 2>/dev/null <"$1" | cut -d ' ' -f 1; }
elif command -v shasum >/dev/null 2>&1; then
    h() { shasum -a 256 2>/dev/null <"$1" | cut -d ' ' -f 1; }
else
    die "this computer has no sha256sum or shasum command, so BinRel cannot check its program and does not start"
fi

# Writes the record "own want" when it differs: a new file in $B, then mv.
record() {
    [ "$(cat "$rec" 2>/dev/null || :)" = "$own $want" ] && return 0
    rtmp=$(mktemp "$B/.binrel.XXXXXX" 2>/dev/null)
    printf '%s %s\n' "$own" "$want" >"$rtmp"
    mv -f "$rtmp" "$rec" 2>/dev/null
    rtmp=
}

# 0 when version $1 is newer than $2 (X.Y.Z, numeric compare)
newer() {
    a=$1 b=$2
    for _ in 1 2 3; do
        [ "${a%%.*}" -gt "${b%%.*}" ] && return 0
        [ "${a%%.*}" -lt "${b%%.*}" ] && return 1
        a=${a#*.} b=${b#*.}
    done
    return 1
}

# 5. Refuse when the record names the file in place ($1 = its SHA-256) and a newer version
older_refused() {
    r=$(cat "$rec" 2>/dev/null) || return 0
    case $r in '' | *[!0-9a-f.\ ]*) return 0 ;; esac
    printf '%s\n' "$r" | grep -Eqx '[0-9]+\.[0-9]+\.[0-9]+ [0-9a-f]{64}' || return 0
    [ "${r#* }" = "$1" ] && newer "${r%% *}" "$own" &&
        die "BinRel ${r%% *} is installed, and this plugin version brings the older $own. Update the BinRel plugin in your agent program. In Claude Code: claude plugin update binrel@binrel"
    return 0
}

# 4. Reuse: one hash of the program
have=
[ -f "$prog" ] && have=$(h "$prog")
if [ "$have" = "$want" ]; then
    record
    exec "$prog" "$@"
fi
[ -n "$have" ] && older_refused "$have"

# 6. Fetch into a temp file in $B; the source path is read once
mkdir -p "$B" 2>/dev/null
copy=$(mktemp "$B/.binrel.XXXXXX" 2>/dev/null)
file="binrel-$t.tar.gz"
if [ -n "${BINREL_RELEASE_DIR:-}" ]; then
    src="$BINREL_RELEASE_DIR/$file"
    cp "$src" "$copy" 2>/dev/null || die "could not get the BinRel $own release file from $src"
else
    src="https://github.com/$repo/releases/download/v$own/$file"
    if command -v curl >/dev/null 2>&1; then
        curl --proto '=https' --proto-redir '=https' --tlsv1.2 -fsSL -o "$copy" "$src" 2>/dev/null ||
            die "could not get the BinRel $own release file from $src"
    elif command -v wget >/dev/null 2>&1; then
        wget --https-only -q -O "$copy" "$src" 2>/dev/null ||
            die "could not get the BinRel $own release file from $src"
    else
        die "could not get the BinRel $own release file from $src"
    fi
fi

# 7. Check the archive, extract only the member to stdout, check the program
nomatch="the BinRel release file does not match the plugin's checksums.txt, so it does not start"
[ "$(h "$copy")" = "$arch" ] || die "$nomatch"
tmp=$(mktemp "$B/.binrel.XXXXXX" 2>/dev/null)
tar -xzOf "$copy" "binrel-$t/binrel" >"$tmp" 2>/dev/null || die "$nomatch"
[ "$(h "$tmp")" = "$want" ] || die "$nomatch"
chmod 0755 "$tmp" 2>/dev/null

# 8. Re-read the record, then put the checked file in place
[ -f "$prog" ] && older_refused "$(h "$prog")"
mv -f "$tmp" "$prog" 2>/dev/null
tmp=
record
rm -f "$copy"
copy=
exec "$prog" "$@"
