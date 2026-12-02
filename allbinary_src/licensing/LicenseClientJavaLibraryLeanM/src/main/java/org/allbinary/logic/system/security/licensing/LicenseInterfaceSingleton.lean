-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LicenseInterfaceSingleton

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LicenseInterfaceSingleton" "licenseInterface" (<- JR.callStatic "AbeNoLicense" "getInstance_0" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LicenseInterfaceSingleton" "licenseInterface")


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_licenseInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_licenseInterface JV.null) then
        JR.setStatic "LicenseInterfaceSingleton" "licenseInterface" l_licenseInterface
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LicenseInterfaceSingleton",
    javaName := "org.allbinary.logic.system.security.licensing.LicenseInterfaceSingleton",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("licenseInterface", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_1", #["AbeLicenseInterface"], true, m_init_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LicenseInterfaceSingleton


