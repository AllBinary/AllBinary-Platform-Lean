-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentException

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_error : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Exception" this #[l_error]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PaymentException",
    javaName := "org.allbinary.business.user.commerce.money.payment.PaymentException",
    super := "Exception",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentException


