#!/bin/bash
# The game's fix passes over a converted tree, in the order kpp-UnrealEngine's kpp/run-core.sh runs them (explicit
# by default twice, null, this, this-reference, unused, static members and overrides twice), then explicit by default
# once more from a build of the IR, then the final check. Each check is a test build's (--tests): the converted Catch2
# tests and their helpers are checked and fixed too.
# usage: fixpasses.sh KPP KPP_CHECKOUT OUT_SRC_DIR LOGDIR [PORTED_SRC_DIR]   (the tree is changed in place)
#   PORTED_SRC_DIR  code written in kpp (kpp/ported/src: OpenTTD's libraries ported by hand), copied into the tree once
#                   `this` is a reference there: the passes before read the tree's `this` as C++'s pointer, and would
#                   read and rewrite its `this` as one
K=$1; F=$2/programs/factorio; U=$2/tools/unused/fix.py; OUT=$3; L=$4; PORTED=$5; mkdir -p "$L"
# (the nullptr pass is kpp's tools/ports/fix-null.py since kpp d55cdc54, 2026-12-03; programs/factorio/ before)
NULLS=$2/tools/ports/fix-null.py; [ -f "$NULLS" ] || NULLS=$F/fix-null.py
for r in 1 2; do
  "$K" --this-pointer --diagnostic-columns --errors 0 --unresolved 0 --tests --check "$OUT" > /dev/null 2> "$L/fix-ebd-$r.txt"
  python3 -I "$F/apply-fixes.py" "$L/fix-ebd-$r.txt" | tail -1
done
"$K" --this-pointer --zero-null-warnings --diagnostic-columns --errors 0 --tests --check "$OUT" > /dev/null 2> "$L/fix-null.txt"
python3 -I "$NULLS" "$L/fix-null.txt" "$OUT" | tail -1
"$K" --this-pointer --this-warnings --diagnostic-columns --errors 0 --unresolved 0 --tests --check "$OUT" > /dev/null 2> "$L/fix-this.txt"
python3 -I "$F/apply-fixes.py" --this "$L/fix-this.txt" | tail -1
"$K" --convert-this-reference "$OUT" | tail -1
[ -z "$PORTED" ] || cp -r "$PORTED/." "$OUT/"
"$K" --unused-checks --diagnostic-columns --errors 0 --unresolved 0 --tests --check "$OUT" > /dev/null 2> "$L/fix-unused.txt"
python3 -I "$U" "$OUT" "$L/fix-unused.txt" | tail -1
for r in 1 2; do
  "$K" --diagnostic-columns --errors 0 --tests --check "$OUT" > /dev/null 2> "$L/fix-static-$r.txt"
  grep -E "is a static member: write|is a member function: write|is a data member: write" "$L/fix-static-$r.txt" \
    | sed 's/ (design.md 23c)$//; s/: error: /: warning: /' > "$L/fix-static-$r-w.txt"
  python3 -I "$F/apply-fixes.py" --this "$L/fix-static-$r-w.txt" | tail -1
  grep -E "overrides a virtual function: write|where its C function takes a .*: write" "$L/fix-static-$r.txt" \
    | sed 's/$/ (design.md "Explicit by default")/' > "$L/fix-override-$r.txt"
  python3 -I "$F/apply-fixes.py" "$L/fix-override-$r.txt" | tail -1
done
# (the instances that only code generation asks for, a member a call of another instance names: `kpp --check` generates
# no code once the front end has found an error, so their explicit-by-default errors come from a build of the IR alone)
"$K" --diagnostic-columns --errors 0 --tests --emit-llvm "$L/fix-ebd-ir.ll" "$OUT" > "$L/fix-ebd-ir.txt" 2>&1
rm -f "$L/fix-ebd-ir.ll"
python3 -I "$F/apply-fixes.py" "$L/fix-ebd-ir.txt" | tail -1
"$K" --tests --check --errors 0 "$OUT" > "$L/check-final.log" 2>&1
echo "final check exit $?, $(grep -c ': error: ' "$L/check-final.log") errors"
