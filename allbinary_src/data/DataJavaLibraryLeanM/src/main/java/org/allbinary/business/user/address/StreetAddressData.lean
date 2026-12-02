-- Generated Code Do Not Modify
-- package org.allbinary.business.user.address
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StreetAddressData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StreetAddressData",
    javaName := "org.allbinary.business.user.address.StreetAddressData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("MAX", (JR.asI (JV.int 255))), ("MIN", (JR.asI (JV.int 0))), ("FORM", (JV.str "FORM")), ("STATES", (JV.str "STATES")), ("NUMBEROFADDRESSES", (JV.str "STREETADDRESS_NUMBEROFADDRESSES")), ("ID", (JV.str "STREETADDRESS_ID")), ("DEFAULT", (JV.str "STREETADDRESS_DEFAULT_ADDRESS")), ("ADDRESS", (JV.str "STREETADDRESS_ADDRESS")), ("NAME", (JV.str "STREETADDRESS_NAME")), ("STREET", (JV.str "STREETADDRESS_STREET")), ("CITY", (JV.str "STREETADDRESS_CITY")), ("STATE", (JV.str "STREETADDRESS_STATE")), ("CODE", (JV.str "STREETADDRESS_CODE")), ("COUNTRY", (JV.str "STREETADDRESS_COUNTRY"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StreetAddressData


