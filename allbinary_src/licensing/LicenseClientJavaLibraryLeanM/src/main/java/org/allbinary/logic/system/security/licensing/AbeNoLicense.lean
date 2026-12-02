-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbeNoLicense

def jfields (this : JV) : JM JV := do
    JR.setField this "serverVector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbeNoLicense" "abeNoLicense" (<- JR.new "AbeNoLicense" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbeNoLicense" "abeNoLicense")


def m_hasKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyName : JV := (JR.arg jargs 0)
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def m_getLicenseId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def m_getSpecial_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def m_getServers_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "serverVector")


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getLicenseType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "LicenseTypeFactory" "getInstance_0" #[]) "UNKNOWN")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbeNoLicense",
    javaName := "org.allbinary.logic.system.security.licensing.AbeNoLicense",
    super := "Object",
    interfaces := #["AbeLicenseInterface"],
    isInterface := false,
    fields := #[("serverVector", JV.null)],
    statics := #[("abeNoLicense", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("hasKey_0", #[], false, m_hasKey_0), 
        ("getKey_1", #["String"], false, m_getKey_1), 
        ("getLicenseId_0", #[], false, m_getLicenseId_0), 
        ("getSpecial_0", #[], false, m_getSpecial_0), 
        ("getServers_0", #[], false, m_getServers_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("getLicenseType_0", #[], false, m_getLicenseType_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbeNoLicense


