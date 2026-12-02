-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MobileClientInformation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MobileClientInformation" "ANDROID_DESC" (<- JR.concat (JV.str "Android") (<- JR.getStatic "MobileClientInformation" "DESC"))
    pure JV.null


def m_toHashtable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashtable : JV := (<- JR.callSuper "AbeClientInformation" this "toHashtable_0" #[])
    let mut l_registrationConfiguration : JV := (<- JR.callStatic "RegistrationConfiguration" "getInstance_0" #[])
    let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField l_registrationConfiguration "NAME"), (<- JR.call l_registrationConfiguration "getRegistrationCode_0" #[])])
    return l_hashtable


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_version : JV := (JR.arg jargs 1)
    let mut l_specialName : JV := (JR.arg jargs 2)
    let mut l_shortName : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "AbeClientInformation" this #[l_name, l_version, (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[l_specialName]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.call (<- JR.callStatic "PartnerIdentifierFileUtil" "getInstance_0" #[]) "get_0" #[])]) "toString_0" #[]), l_shortName]
    let _ <- jfields this
    let mut l_string : JV := (<- JR.callInherited this "MobileClientInformation" "getSpecialName_0" #[])
    let mut l_number : JV := (<- JR.call l_string "substring_1" #[(<- JR.sub (<- JR.call l_string "length_0" #[]) (JV.int 1))])
    if JR.truth (<- JR.eq (<- JR.callStatic "Integer" "getInteger_1" #[l_number]) JV.null) then
        let _ := (<- JR.callInherited this "MobileClientInformation" "setHardSale_1" #[(JV.bool false)])
        pure ()
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    if JR.truth (<- JR.callInherited this "MobileClientInformation" "isHardSale_0" #[]) then
        let _ := (<- JR.call (<- JR.getInherited this "MobileClientInformation" "logUtil") "putF_3" #[(JV.str "Use Hard Coded Selling"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getInherited this "MobileClientInformation" "logUtil") "putF_3" #[(JV.str "Don't Use Hard Coded Selling"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "MobileClientInformation",
    javaName := "org.allbinary.logic.system.security.licensing.MobileClientInformation",
    super := "AbeClientInformation",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("DESC", (JV.str "Mobile")), ("ANDROID_DESC", JV.null)],
    methods := #[
        ("toHashtable_0", #[], false, m_toHashtable_0), 
        ("jinit_4", #["String", "String", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MobileClientInformation


