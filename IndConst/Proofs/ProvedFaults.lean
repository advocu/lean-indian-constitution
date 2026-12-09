/-
  IndConst/Proofs/ProvedFaults.lean
  Kernel-checked failure theorems proving every structural, reference,
  and designation fault against `constitutionIndex`.
-/
import IndConst.Core.IndexData
import IndConst.Core.Faults

namespace IndConst.Proofs

def provedFaults : List ProvedFault := [
  { faultId := "F-0001", faultClass := .designation, faultKind := .levelSlip, severity := .slip, primaryCulprit := "art/7", affected := ["art/7", "art/6/scl/b"], evidence := .levelMismatch "art/7" "art/6/scl/b" .clause .subClause "clause (b) of article 6" },
  { faultId := "F-0002", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/22/cl/7", affected := ["art/22/cl/7", "art/22/cl/4"], evidence := .inactiveTarget "art/22/cl/7" "art/22/cl/4" .notYetCommenced "clause (4)" },
  { faultId := "F-0003", faultClass := .reference, faultKind := .inactiveRef, severity := .substantiveLoophole, primaryCulprit := "art/124/cl/2", affected := ["art/124/cl/2", "art/124A"], evidence := .inactiveTarget "art/124/cl/2" "art/124A" .judiciallyStruckDown "article 124A and " },
  { faultId := "F-0004", faultClass := .reference, faultKind := .inactiveRef, severity := .substantiveLoophole, primaryCulprit := "art/217/cl/1", affected := ["art/217/cl/1", "art/124A"], evidence := .inactiveTarget "art/217/cl/1" "art/124A" .judiciallyStruckDown "article 124A, " },
  { faultId := "F-0005", faultClass := .reference, faultKind := .inactiveRef, severity := .substantiveLoophole, primaryCulprit := "art/222/cl/1", affected := ["art/222/cl/1", "art/124A"], evidence := .inactiveTarget "art/222/cl/1" "art/124A" .judiciallyStruckDown "article 124A, " },
  { faultId := "F-0006", faultClass := .designation, faultKind := .levelSlip, severity := .slip, primaryCulprit := "art/305", affected := ["art/305", "art/19/cl/6/item/ii"], evidence := .levelMismatch "art/305" "art/19/cl/6/item/ii" .subClause .item "sub-clause (ii) of clause (6) of article 19" },
  { faultId := "F-0007", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/312A/cl/3", affected := ["art/312A/cl/3", "art/314"], evidence := .inactiveTarget "art/312A/cl/3" "art/314" .omitted "article 314" },
  { faultId := "F-0008", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/312A/cl/4", affected := ["art/312A/cl/4", "art/314"], evidence := .inactiveTarget "art/312A/cl/4" "art/314" .omitted "article 314" },
  { faultId := "F-0009", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/323B/cl/2", affected := ["art/323B/cl/2", "art/329A"], evidence := .inactiveTarget "art/323B/cl/2" "art/329A" .omitted "article 329A" },
  { faultId := "F-0010", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/370/cl/1", affected := ["art/370/cl/1", "art/238"], evidence := .inactiveTarget "art/370/cl/1" "art/238" .repealed "article 238" },
  { faultId := "F-0011", faultClass := .reference, faultKind := .missingSubdivision, severity := .structural, primaryCulprit := "art/372/cl/3", affected := ["art/372/cl/3", "art/382"], evidence := .missingSubdiv "art/372/cl/3" "art/382" "art/382/cl/1" "clause (1) of article 382" },
  { faultId := "F-0012", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/372/cl/3", affected := ["art/372/cl/3", "art/382"], evidence := .inactiveTarget "art/372/cl/3" "art/382" .omitted "article 382, " },
  { faultId := "F-0013", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/392/cl/3", affected := ["art/392/cl/3", "art/391"], evidence := .inactiveTarget "art/392/cl/3" "art/391" .omitted "article 391" },
  { faultId := "F-0014", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/394", affected := ["art/394", "art/379"], evidence := .inactiveTarget "art/394" "art/379" .omitted "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393" },
  { faultId := "F-0015", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/394", affected := ["art/394", "art/380"], evidence := .inactiveTarget "art/394" "art/380" .omitted "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393" },
  { faultId := "F-0016", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/394", affected := ["art/394", "art/388"], evidence := .inactiveTarget "art/394" "art/388" .omitted "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393" },
  { faultId := "F-0017", faultClass := .reference, faultKind := .inactiveRef, severity := .structural, primaryCulprit := "art/394", affected := ["art/394", "art/391"], evidence := .inactiveTarget "art/394" "art/391" .omitted "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393" }
]

theorem provedFaults_hold : allFaultsHold constitutionIndex provedFaults = true := by decide

def F_0001 : ProvedFault := provedFaults[0]
theorem fault_F_0001_holds : checkFaultEvidence constitutionIndex (F_0001).evidence = true := by decide

def F_0002 : ProvedFault := provedFaults[1]
theorem fault_F_0002_holds : checkFaultEvidence constitutionIndex (F_0002).evidence = true := by decide

def F_0003 : ProvedFault := provedFaults[2]
theorem fault_F_0003_holds : checkFaultEvidence constitutionIndex (F_0003).evidence = true := by decide

def F_0004 : ProvedFault := provedFaults[3]
theorem fault_F_0004_holds : checkFaultEvidence constitutionIndex (F_0004).evidence = true := by decide

def F_0005 : ProvedFault := provedFaults[4]
theorem fault_F_0005_holds : checkFaultEvidence constitutionIndex (F_0005).evidence = true := by decide

def F_0006 : ProvedFault := provedFaults[5]
theorem fault_F_0006_holds : checkFaultEvidence constitutionIndex (F_0006).evidence = true := by decide

def F_0007 : ProvedFault := provedFaults[6]
theorem fault_F_0007_holds : checkFaultEvidence constitutionIndex (F_0007).evidence = true := by decide

def F_0008 : ProvedFault := provedFaults[7]
theorem fault_F_0008_holds : checkFaultEvidence constitutionIndex (F_0008).evidence = true := by decide

def F_0009 : ProvedFault := provedFaults[8]
theorem fault_F_0009_holds : checkFaultEvidence constitutionIndex (F_0009).evidence = true := by decide

def F_0010 : ProvedFault := provedFaults[9]
theorem fault_F_0010_holds : checkFaultEvidence constitutionIndex (F_0010).evidence = true := by decide

def F_0011 : ProvedFault := provedFaults[10]
theorem fault_F_0011_holds : checkFaultEvidence constitutionIndex (F_0011).evidence = true := by decide

def F_0012 : ProvedFault := provedFaults[11]
theorem fault_F_0012_holds : checkFaultEvidence constitutionIndex (F_0012).evidence = true := by decide

def F_0013 : ProvedFault := provedFaults[12]
theorem fault_F_0013_holds : checkFaultEvidence constitutionIndex (F_0013).evidence = true := by decide

def F_0014 : ProvedFault := provedFaults[13]
theorem fault_F_0014_holds : checkFaultEvidence constitutionIndex (F_0014).evidence = true := by decide

def F_0015 : ProvedFault := provedFaults[14]
theorem fault_F_0015_holds : checkFaultEvidence constitutionIndex (F_0015).evidence = true := by decide

def F_0016 : ProvedFault := provedFaults[15]
theorem fault_F_0016_holds : checkFaultEvidence constitutionIndex (F_0016).evidence = true := by decide

def F_0017 : ProvedFault := provedFaults[16]
theorem fault_F_0017_holds : checkFaultEvidence constitutionIndex (F_0017).evidence = true := by decide

end IndConst.Proofs
