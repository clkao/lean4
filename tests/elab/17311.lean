module
public import Lean

/-! Long let chains with pending numeral instances elaborate at default limits. See #17311. -/

open Lean Elab Command

elab "#longLets " n:num : command => do
  let mut src := "def chain : Nat :=\n"
  for i in [:n.getNat] do
    src := src ++ s!"  let x{i} := 1 + {i}\n"
  src := src ++ "  x0\n"
  let stx ← Lean.ofExcept <| Parser.runParserCategory (← getEnv) `command src
  elabCommand stx

#longLets 200
#guard chain == 1
