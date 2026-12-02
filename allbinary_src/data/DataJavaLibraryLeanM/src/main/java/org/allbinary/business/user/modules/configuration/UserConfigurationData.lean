-- Generated Code Do Not Modify
-- package org.allbinary.business.user.modules.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserConfigurationData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UserConfigurationData" "UNCRYPTED_EXTENSION" (<- JR.getField (<- JR.callStatic "CommonDataFileStrings" "getInstance_0" #[]) "UNCRYPTED_EXTENSION")
    JR.setStatic "UserConfigurationData" "ENCRYPTED_EXTENSION" (<- JR.getField (<- JR.callStatic "CommonDataFileStrings" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UserConfigurationData",
    javaName := "org.allbinary.business.user.modules.configuration.UserConfigurationData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "USER_CONFIGURATION_NAME")), ("UNCRYPTED_EXTENSION", JV.null), ("ENCRYPTED_EXTENSION", JV.null)],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserConfigurationData


