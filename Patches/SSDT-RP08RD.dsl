DefinitionBlock ("", "SSDT", 2, "HPDIAG", "RP08READ", 1)
{
 External (\_SB.PC00.RP08, DeviceObj)
 External (\_SB.PC00.RP08.RD3S, FieldUnitObj)
 External (\_SB.PC00.RP08.S0WS, FieldUnitObj)
 External (\_SB.PC00.RP08.RSTS, FieldUnitObj)
 External (\_SB.PC00.RP08.RSTA, FieldUnitObj)
 External (\_SB.PC00.RP08.PWRS, FieldUnitObj)
 External (\_SB.PC00.RP08.PWRA, FieldUnitObj)
 External (\_SB.PC00.RP08.WAKS, FieldUnitObj)
 External (\_SB.PC00.RP08.WAKA, FieldUnitObj)
 External (\_SB.PC00.RP08.CLQS, FieldUnitObj)
 External (\_SB.PC00.RP08.CLQN, FieldUnitObj)
 External (\_SB.PC00.RP08.DS4S, FieldUnitObj)
 External (\_SB.PC00.RP08.RSTP, FieldUnitObj)
 External (\_SB.PC00.RP08.PWRP, FieldUnitObj)
 External (\_SB.PC00.RP08.WAKP, FieldUnitObj)
 Scope (\_SB.PC00.RP08)
 {
  Method (Z800, 0, Serialized) { If (CondRefOf (RD3S)) { Return (RD3S) } Return (Ones) }
  Method (Z801, 0, Serialized) { If (CondRefOf (S0WS)) { Return (S0WS) } Return (Ones) }
  Method (Z802, 0, Serialized) { If (CondRefOf (RSTS)) { Return (RSTS) } Return (Ones) }
  Method (Z803, 0, Serialized) { If (CondRefOf (RSTA)) { Return (RSTA) } Return (Ones) }
  Method (Z804, 0, Serialized) { If (CondRefOf (PWRS)) { Return (PWRS) } Return (Ones) }
  Method (Z805, 0, Serialized) { If (CondRefOf (PWRA)) { Return (PWRA) } Return (Ones) }
  Method (Z806, 0, Serialized) { If (CondRefOf (WAKS)) { Return (WAKS) } Return (Ones) }
  Method (Z807, 0, Serialized) { If (CondRefOf (WAKA)) { Return (WAKA) } Return (Ones) }
  Method (Z808, 0, Serialized) { If (CondRefOf (CLQS)) { Return (CLQS) } Return (Ones) }
  Method (Z809, 0, Serialized) { If (CondRefOf (CLQN)) { Return (CLQN) } Return (Ones) }
  Method (Z810, 0, Serialized) { If (CondRefOf (DS4S)) { Return (DS4S) } Return (Ones) }
  Method (Z811, 0, Serialized) { If (CondRefOf (RSTP)) { Return (RSTP) } Return (Ones) }
  Method (Z812, 0, Serialized) { If (CondRefOf (PWRP)) { Return (PWRP) } Return (Ones) }
  Method (Z813, 0, Serialized) { If (CondRefOf (WAKP)) { Return (WAKP) } Return (Ones) }
 }
}
