-- Generated Code Do Not Modify
-- package org.allbinary
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryAndroidGameInitializationUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resourceUtil : JV := (<- JR.callStatic "ResourceUtil" "getInstance_0" #[])
    let mut l_androidResources : JV := (<- JR.callStatic "AndroidResources" "getInstance_0" #[])
    let mut l_licenseInitInfoUtil : JV := (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[])
    let _ := (<- JR.call l_resourceUtil "addResource_2" #[(<- JR.getField l_licenseInitInfoUtil "INITFILENAME"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.getField (<- JR.getField l_androidResources "raw") "licenseinitdata")])])
    let _ := (<- JR.call l_resourceUtil "addResource_2" #[(<- JR.getField (<- JR.callStatic "PartnerIdentifierFileUtil" "getInstance_0" #[]) "FILE_NAME"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.getField (<- JR.getField l_androidResources "raw") "partner")])])
    let _ := (<- JR.call l_resourceUtil "addResource_2" #[(<- JR.getField l_licenseInitInfoUtil "ABOUT"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.getField (<- JR.getField l_androidResources "raw") "about")])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AllBinaryAndroidGameInitializationUtil",
    javaName := "org.allbinary.AllBinaryAndroidGameInitializationUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_0", #[], true, m_init_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryAndroidGameInitializationUtil


