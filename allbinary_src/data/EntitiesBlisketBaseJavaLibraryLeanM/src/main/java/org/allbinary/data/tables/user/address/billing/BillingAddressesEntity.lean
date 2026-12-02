-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.address.billing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BillingAddressesEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "TABLENAME" (JV.str "billing")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "StreetAddressesEntity" this #[l_userName]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "BillingAddressesEntity" "setTableName_1" #[(<- JR.getField this "TABLENAME")])
    pure this

initialize JR.registerClass {
    name := "BillingAddressesEntity",
    javaName := "org.allbinary.data.tables.user.address.billing.BillingAddressesEntity",
    super := "StreetAddressesEntity",
    interfaces := #[],
    isInterface := false,
    fields := #[("TABLENAME", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BillingAddressesEntity


