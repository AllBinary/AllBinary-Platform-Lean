-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing.registration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LicenseRegistrationUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_registrationId : JV := (JR.arg jargs 1)
    try
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START_LABEL") (JV.str "License Registration")), (JV.str "LicenseRegistrationUtil"), (<- JR.getField l_commonStrings "PROCESS")])
        let mut l_registrationConfiguration : JV := (<- JR.callStatic "RegistrationConfiguration" "getInstance_0" #[])
        let _ := (<- JR.call l_registrationConfiguration "setRegistrationCode_1" #[l_registrationId])
        let _ := (<- JR.call l_registrationConfiguration "write_0" #[])
        let mut l_hashtable : JV := (<- JR.call l_abeClientInformation "toHashtable_0" #[])
        let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField (<- JR.callStatic "RegistrationConfiguration" "getInstance_0" #[]) "NAME"), l_registrationId])
        let _ := (<- JR.call l_hashtable "put_2" #[(JV.str "message"), (<- JR.call (<- JR.callStatic "SpecialMessageUtil" "getInstance_0" #[]) "get_0" #[])])
        let _ := (<- JR.call (<- JR.new "XmlRpcRemoteLicenseRegistrationClient" #[l_abeClientInformation]) "get_1" #[l_hashtable])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "License Registration Exception"), (JV.str "LicenseRegistrationUtil"), (JV.str "License Registration"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LicenseRegistrationUtil",
    javaName := "org.allbinary.logic.system.security.licensing.registration.LicenseRegistrationUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("process_2", #["AbeClientInformationInterface", "String"], true, m_process_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LicenseRegistrationUtil


