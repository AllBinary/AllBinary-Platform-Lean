-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AuthorizeNetAimData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AuthorizeNetAimData",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim.AuthorizeNetAimData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("X_DELIM_DATA", (JV.str "x_delim_data")), ("X_DELIM_CHAR", (JV.str "x_delim_char")), ("X_ENCAP_CHAR", (JV.str "x_encap_char")), ("X_AUTHENTICATION_INDICATOR", (JV.str "x_authentication_indicator")), ("X_CARDHOLDER_AUTHENTICATION_VALUE", (JV.str "x_cardholder_authentication_value")), ("X_DRIVERS_LICENSE_NUM", (JV.str "x_drivers_license_num")), ("X_DRIVERS_LICENSE_STATE", (JV.str "x_drivers_license_state")), ("X_DRIVERS_LICENSE_DOB", (JV.str "x_drivers_license_dob"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AuthorizeNetAimData


