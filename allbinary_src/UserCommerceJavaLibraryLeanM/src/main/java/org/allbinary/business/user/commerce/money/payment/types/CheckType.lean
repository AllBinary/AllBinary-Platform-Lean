-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CheckType

def jfields (this : JV) : JM JV := do
    JR.setField this "types" (<- JR.arrayOf "L" #[(JV.str "Check"), (JV.str "Money Order"), (JV.str "Cashiers Check")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CheckType",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.CheckType",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("types", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CheckType


