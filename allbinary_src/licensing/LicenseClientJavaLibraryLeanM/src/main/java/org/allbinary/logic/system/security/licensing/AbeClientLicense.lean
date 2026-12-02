-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbeClientLicense

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_hasRequiredKeys_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resultHashtable : JV := (JR.arg jargs 0)
    let mut l_abeClientInformationData : JV := (<- JR.callStatic "AbeClientInformationData" "getInstance_0" #[])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.call l_resultHashtable "containsKey_1" #[(<- JR.getField l_abeClientInformationData "LICENSEID")]) (do pure (<- JR.call l_resultHashtable "containsKey_1" #[(<- JR.getField l_abeClientInformationData "LICENSESERVERS")]))) (do pure (<- JR.call l_resultHashtable "containsKey_1" #[(<- JR.getField l_abeClientInformationData "KEY")]))) (do pure (<- JR.call l_resultHashtable "containsKey_1" #[(<- JR.getField l_abeClientInformationData "LICENSE_TYPE")]))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_hasKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "isValid_0" #[])


def m_getKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyName : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "hashtable") "get_1" #[l_keyName])


def m_getLicenseId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "id")


def m_getServers_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "servers")


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.call this "getKey_1" #[(<- JR.getField (<- JR.callStatic "AbeClientInformationData" "getInstance_0" #[]) "KEY")])])) then
        return (JV.bool true)
    return (JV.bool false)


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_BREAK : JV := (JV.str "<br/>")
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "License Id: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getLicenseId_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_BREAK])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Is Valid: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isValid_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_BREAK])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Keys: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "hashtable") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_BREAK])
    let mut l_serverVector : JV := (<- JR.call this "getServers_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_serverVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_nextServerString : JV := (<- JR.call l_serverVector "get_1" #[l_index])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Server: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_nextServerString])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_BREAK])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_setSpecial_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_special : JV := (JR.arg jargs 0)
    JR.setField this "special" l_special
    pure JV.null


def m_getSpecial_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special")


def m_getLicenseType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "licenseType")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashtable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "hashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    let mut l_abeClientInformationData : JV := (<- JR.callStatic "AbeClientInformationData" "getInstance_0" #[])
    let mut l_keyValue : JV := (<- JR.call l_hashtable "get_1" #[(<- JR.getField l_abeClientInformationData "KEY")])
    if JR.truth (<- JR.ne l_keyValue JV.null) then
        if JR.truth (<- JR.instanceOf l_keyValue "String") then
            let _ := (<- JR.call (<- JR.getField this "hashtable") "put_2" #[(<- JR.getField l_abeClientInformationData "KEY"), l_keyValue])
            pure ()
        pure ()
    JR.setField this "id" (<- JR.call l_hashtable "get_1" #[(<- JR.getField l_abeClientInformationData "LICENSEID")])
    let mut l_vector : JV := (<- JR.call l_hashtable "get_1" #[(<- JR.getField l_abeClientInformationData "LICENSESERVERS")])
    JR.setField this "servers" (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "servers") "add_1" #[(<- JR.call l_vector "get_1" #[l_index])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let _ := (<- JR.call this "setSpecial_1" #[(<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashtable "get_1" #[(<- JR.getField l_abeClientInformationData "SPECIAL")])])])
    let mut l_licenseTypeString : JV := (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashtable "get_1" #[(<- JR.getField l_abeClientInformationData "LICENSE_TYPE")])])
    JR.setField this "licenseType" (<- JR.call (<- JR.callStatic "LicenseTypeFactory" "getInstance_0" #[]) "getInstance_1" #[l_licenseTypeString])
    pure this

initialize JR.registerClass {
    name := "AbeClientLicense",
    javaName := "org.allbinary.logic.system.security.licensing.AbeClientLicense",
    super := "Object",
    interfaces := #["AbeLicenseInterface"],
    isInterface := false,
    fields := #[("hashtable", JV.null), ("id", JV.null), ("servers", JV.null), ("special", JV.null), ("licenseType", JV.null)],
    statics := #[],
    methods := #[
        ("hasRequiredKeys_1", #["ABHashtable"], true, m_hasRequiredKeys_1), 
        ("hasKey_0", #[], false, m_hasKey_0), 
        ("getKey_1", #["String"], false, m_getKey_1), 
        ("getLicenseId_0", #[], false, m_getLicenseId_0), 
        ("getServers_0", #[], false, m_getServers_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("setSpecial_1", #["String"], false, m_setSpecial_1), 
        ("getSpecial_0", #[], false, m_getSpecial_0), 
        ("getLicenseType_0", #[], false, m_getLicenseType_0), 
        ("jinit_1", #["ABHashtable"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbeClientLicense


