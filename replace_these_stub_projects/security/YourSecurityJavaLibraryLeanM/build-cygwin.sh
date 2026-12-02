#!/usr/bin/env bash

# Checks the Lean 4 files the Lean converter generated with lean (the Lean 4 compiler of the elan toolchain).
# A converted file imports only the runtime module AllBinaryJava: classes, methods and fields are looked up by name at
# run time, so the files of a project never import each other or the files of the dependencies. The project's files are
# joined in groups of at most LEAN_JOIN_LINES lines (one import line each, one lean process per group, so no lean process
# grows past about 2 GB) and elaborated with lean against the runtime oleans. The hand written runtime
# (JRCore and the java.* modules) is compiled to oleans once for each runtime content (cached by its md5 in /tmp).
# This project's sources are written to <output>/src. An error line of the joined file is shown with the converted file
# and line it came from.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No Lean sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$object_dir"
cp -R "$source_dir/." "$output_dir/src/"

short_tree="$(mktemp -d /tmp/leancheckXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT

# The runtime oleans, compiled once for each runtime content: each module after the runtime modules it imports
runtime_hash="$(cd "$runtime_dir" && find . -type f -name '*.lean' | sort | xargs cat | md5sum | cut -d' ' -f1)"
runtime_cache="/tmp/lean_runtime_cache/$runtime_hash"
if [ ! -f "$runtime_cache/AllBinaryJava.olean" ]; then
    building="$runtime_cache.building.$$"
    rm -rf "$building"
    mkdir -p "$building"
    pending="$(cd "$runtime_dir" && find . -type f -name '*.lean' | sed 's#^\./##' | sort)"
    while [ -n "$pending" ]; do
        progress=""
        remaining=""
        for file in $pending; do
            ready="true"
            for module in $(grep -E '^import ' "$runtime_dir/$file" | awk '{print $2}' | tr -d '\r'); do
                module_file="$(echo "$module" | tr '.' '/').lean"
                if [ -f "$runtime_dir/$module_file" ] && [ ! -f "$building/$(echo "$module" | tr '.' '/').olean" ]; then
                    ready=""
                fi
            done
            if [ -z "$ready" ]; then
                remaining="$remaining $file"
                continue
            fi
            olean="$building/${file%.lean}.olean"
            mkdir -p "$(dirname "$olean")"
            output="$(cd "$runtime_dir" && LEAN_PATH="$(cygpath -m "$building")" "$compiler" -o "$(cygpath -m "$olean")" "$file" 2>&1 | tr -d '\r')"
            if [ ! -f "$olean" ]; then
                echo "$output" | grep -E 'error' | head -20
                echo "Lean runtime build failed: $runtime_dir/$file" >&2
                rm -rf "$building"
                exit 1
            fi
            progress="true"
        done
        if [ -z "$progress" ]; then
            echo "Lean runtime import cycle or missing module:$remaining" >&2
            rm -rf "$building"
            exit 1
        fi
        pending="$(echo "$remaining" | xargs -n1 2>/dev/null)"
    done
    mkdir -p "$(dirname "$runtime_cache")"
    rm -rf "$runtime_cache"
    mv "$building" "$runtime_cache" 2>/dev/null || rm -rf "$building"
fi

own_count="$(find "$source_dir" -type f -name '*.lean' | wc -l)"
echo "Lean files: $own_count"
if [ "$own_count" = "0" ]; then
    echo "Lean checked: $artifact"
    exit 0
fi

# Memory: lean keeps the whole elaborated file, about 0.4 GB + 0.06 GB per 1000 joined lines (the 787 files / 242000
# lines of swt joined needed 13 GB). The files never import each other, so the project's files (sorted, whole files) are
# checked in groups of at most LEAN_JOIN_LINES lines (default 25000, about 2 GB), one lean process after the other. A
# declaration two files share would fail one joined file ("already declared"), so that is checked over all files first.
find "$source_dir" -type f -name '*.lean' | sort > "$short_tree/files.txt"
group_count="$(perl -e '
    my ($list, $limit, $prefix) = @ARGV;
    open(my $in, "<", $list) or die;
    my @files = map { chomp; $_ } <$in>;
    close($in);
    my ($group, $lines, $out) = (0, 0, undef);
    for my $file (@files) {
        open(my $f, "<", $file) or die "can not read $file\n";
        my $count = 0; $count++ while <$f>;
        close($f);
        if (!defined $out || ($lines > 0 && $lines + $count > $limit)) {
            close($out) if defined $out;
            $group++; $lines = 0;
            open($out, ">", "$prefix$group.txt") or die;
        }
        print $out "$file\n";
        $lines += $count;
    }
    close($out) if defined $out;
    print "$group\n";
' "$short_tree/files.txt" "${LEAN_JOIN_LINES:-25000}" "$short_tree/group")"
if [ -z "$group_count" ] || [ "$group_count" -lt 1 ]; then
    echo "Lean file grouping failed: $artifact" >&2
    exit 1
fi
duplicates="$(perl -e '
    my %seen; my @namespaces;
    for my $file (@ARGV) {
        open(my $in, "<", $file) or next;
        my $number = 0;
        @namespaces = ();
        while (my $text = <$in>) {
            $number++;
            $text =~ s/\r?\n$//;
            if ($text =~ /^namespace\s+(\S+)/) { push @namespaces, $1; next; }
            if ($text =~ /^end\s+(\S+)/ && @namespaces && $namespaces[-1] eq $1) { pop @namespaces; next; }
            if ($text =~ /^(?:private\s+|protected\s+)?(?:noncomputable\s+)?(?:partial\s+|unsafe\s+)?(?:def|abbrev|theorem|opaque|structure|inductive|class)\s+([^\s(:]+)/) {
                my $name = join(".", @namespaces, $1);
                if (exists $seen{$name}) { print "$file:$number: error: $name already declared in $seen{$name}\n"; }
                else { $seen{$name} = "$file:$number"; }
            }
        }
        close($in);
    }
' $(cat "$short_tree/files.txt"))"
if [ -n "$duplicates" ]; then
    echo "$duplicates" | head -${LEAN_ERROR_LINES:-60}
    echo "Lean errors: $(echo "$duplicates" | wc -l)"
    echo "Lean build failed: $artifact" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
    exit 0
fi
echo "Lean check groups: $group_count (at most ${LEAN_JOIN_LINES:-25000} lines each)"

# Checks one group: its files joined into one file with one import line. Returns 0 when lean checked it.
check_group() {
local group="$1"
local suffix=""
[ "$group_count" -gt 1 ] && suffix="_g$group"
project_joined="$short_tree/$(echo "$artifact" | tr -c 'A-Za-z0-9_\n' '_')$suffix.lean"
project_map="$short_tree/project$suffix.map"
perl -e '
    my ($joined, $map, @files) = @ARGV;
    open(my $out, ">", $joined) or die;
    open(my $lines, ">", $map) or die;
    print $out "import AllBinaryJava\n";
    my $line = 1;
    for my $file (@files) {
        open(my $in, "<", $file) or next;
        my $number = 0;
        while (my $text = <$in>) {
            $number++;
            $text =~ s/\r?\n$//;
            if ($text =~ /^import\s/) { next; }
            print $out "$text\n";
            $line++;
            print $lines "$line\t$file\t$number\n";
        }
        close($in);
    }
    close($out);
    close($lines);
' "$project_joined" "$project_map" $(cat "$short_tree/group$group.txt")

# Lean's do elaboration is superlinear in the length of a do block (a constructor that fills a 360 entry table such as
# NoDecimalTrigTable's 1089 JR.aset lines took 155 s; in helper defs of 100 lines 12 s). For the check only (the shipped
# sources are not changed), a run of at least 50 top level statements JR.aset/setField/setStatic that use no local
# variable (no l_ name) is moved into helper defs <def>_jchunk_<n> with the parameters of its def, called in its place.
# The line map follows the moved lines, so errors still name the converted file and line. LEAN_CHUNK=false disables it.
if [ "${LEAN_CHUNK:-true}" != "false" ]; then
    perl -e '
        my ($joined, $map) = @ARGV;
        my $min = 50; my $size = 100;
        open(my $in, "<", $joined) or die; my @text = <$in>; close($in);
        my %origin;
        open(my $m, "<", $map) or die;
        while (my $line = <$m>) { chomp $line; my ($at, $rest) = split(/\t/, $line, 2); $origin{$at} = $rest; }
        close($m);
        my @out; my @def; my @chunks; my @run; my ($name, $params, $args) = ("", "", ""); my $count = 0;
        sub flushRun {
            if (@run >= $min) {
                while (@run) {
                    my @part = splice(@run, 0, $size);
                    $count++;
                    my $chunk = "${name}_jchunk_$count";
                    push @chunks, ["def $chunk$params : JM Unit := do\n", $part[0][1]], @part, ["    pure ()\n", $part[-1][1]], ["\n", ""];
                    push @def, ["    $chunk$args\n", $part[0][1]];
                }
            } else {
                push @def, @run;
            }
            @run = ();
        }
        sub flushDef { flushRun(); push @out, @chunks, @def; @chunks = (); @def = (); $name = ""; }
        for my $i (0 .. $#text) {
            my $line = $text[$i];
            my $at = defined $origin{$i + 1} ? $origin{$i + 1} : "";
            if ($line =~ /^def (\S+)((?: \([A-Za-z_][A-Za-z0-9_]* : [^()]*\))*) : JM JV := do\s*$/) {
                flushDef();
                ($name, $params) = ($1, $2);
                $args = join("", map { " $_" } ($params =~ /\(([A-Za-z_][A-Za-z0-9_]*) :/g));
                push @def, [$line, $at];
                next;
            }
            if ($name ne "" && $line =~ /^\S/) { flushDef(); }
            if ($name ne "" && $line =~ /^    JR\.(aset|setField|setStatic) / && $line !~ /\bl_\w/) { push @run, [$line, $at]; next; }
            if ($name ne "") { flushRun(); push @def, [$line, $at]; } else { push @out, [$line, $at]; }
        }
        flushDef();
        exit 0 if $count == 0;
        open(my $o, ">", $joined) or die; open(my $n, ">", $map) or die;
        my $number = 0;
        for my $entry (@out) { $number++; print $o $entry->[0]; print $n "$number\t$entry->[1]\n" if $entry->[1] ne ""; }
        close($o); close($n);
    ' "$project_joined" "$project_map"
fi

local status
output="$(cd "$short_tree" && LEAN_PATH="$(cygpath -m "$runtime_cache")" "$compiler" "${compiler_flags[@]}" "$(cygpath -m "$project_joined")" 2>&1 | tr -d '\r')"
status="$?"
cp "$project_joined" "$project_map" "$object_dir/" 2>/dev/null
error_count="$(echo "$output" | grep -c -E ':[0-9]+:[0-9]+: error')"
if [ "$status" = "0" ] && [ "$error_count" = "0" ] && ! echo "$output" | grep -q -E 'error: |PANIC|Stack overflow|out of memory'; then
    return 0
fi
# lean ended without an error line (killed, crashed): still a failure
if [ "$error_count" = "0" ]; then
    echo "lean exit $status for group $group of $artifact"
    error_count=1
fi
echo "$output" | grep -E 'error|PANIC|Stack overflow|out of memory' -A2 | head -${LEAN_ERROR_LINES:-60} | perl -e '
    my ($joined, $map) = @ARGV;
    my %where;
    open(my $in, "<", $map) or die;
    while (my $line = <$in>) { chomp $line; my ($joinedLine, $file, $number) = split(/\t/, $line); $where{$joinedLine} = "$file:$number"; }
    my $name = $joined; $name =~ s{.*/}{};
    while (my $line = <STDIN>) {
        if ($line =~ /\Q$name\E:(\d+):(\d+)/) { my $at = $where{$1}; $line = "[$at] $line" if $at; }
        print $line;
    }
' "$project_joined" "$project_map"
total_errors=$((total_errors + error_count))
return 1
}

total_errors=0
failed_groups=0
for group in $(seq 1 "$group_count"); do
    check_group "$group" || failed_groups=$((failed_groups + 1))
done
if [ "$failed_groups" = "0" ]; then
    echo "Lean checked: $artifact"
    exit 0
fi
echo "Lean errors: $total_errors (in $failed_groups of $group_count groups)"
echo "Lean build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
