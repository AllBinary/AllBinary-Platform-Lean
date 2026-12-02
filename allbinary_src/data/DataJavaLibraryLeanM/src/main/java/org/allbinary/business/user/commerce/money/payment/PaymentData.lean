-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PaymentData",
    javaName := "org.allbinary.business.user.commerce.money.payment.PaymentData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("MIN", (JR.asI (JV.int 4))), ("MAX", (JR.asI (JV.int 19))), ("ADDNEW", (JV.str "Add New Payment")), ("VIEW", (JV.str "View Payment")), ("SELECT", (JV.str "Select Payment")), ("CHANGE", (JV.str "Change Payment")), ("PAYMENT", (JV.str "PAYMENT")), ("METHOD", (JV.str "PAYMENT_METHOD")), ("ID", (JV.str "PAYMENT_ID")), ("NUMBER", (JV.str "PAYMENT_NUMBER")), ("NAME", (JV.str "PAYMENT_NAME")), ("TYPE", (JV.str "PAYMENT_TYPE")), ("EXPIRATION", (JV.str "PAYMENT_EXPIRATION")), ("TENDERTYPE", (JV.str "PAYMENT_TENDERTYPE")), ("TRANSACTIONTYPE", (JV.str "PAYMENT_TRANSACTIONTYPE")), ("ABA", (JV.str "PAYMENT_ABA")), ("ACCOUNT", (JV.str "PAYMENT_ACCOUNT")), ("ACCOUNTTYPE", (JV.str "PAYMENT_ACCOUNTTYPE")), ("AUTHORIZATIONCODE", (JV.str "PAYMENT_AUTHORIZATIONCODE")), ("CHECKNUMBER", (JV.str "PAYMENT_CHECKNUMBER")), ("CHECKTYPE", (JV.str "PAYMENT_CHECKTYPE")), ("DRIVERSLICENSE", (JV.str "PAYMENT_DRIVERSLICENSE")), ("MAGNETICINKCHECKREADER", (JV.str "PAYMENT_MAGNETICINKCHECKREADER"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentData


