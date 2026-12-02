-- Generated Code Do Not Modify
-- package org.allbinary.business.installer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DynamicInitDb

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "InitDb" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "DynamicInitDb" "setHelper_1" #[(<- JR.callStatic "InitDbHelperFactory" "getInstance_1" #[l_abeClientInformation])])
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "InitDb" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "DynamicInitDb" "setHelper_1" #[(<- JR.callStatic "InitDbHelperFactory" "getInstance_2" #[l_abeClientInformation, l_databaseConnectionInfoInterface])])
    pure this

initialize JR.registerClass {
    name := "DynamicInitDb",
    javaName := "org.allbinary.business.installer.DynamicInitDb",
    super := "InitDb",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_1", #["AbeClientInformationInterface"], false, jinit_1), 
        ("jinit_2", #["AbeClientInformationInterface", "DatabaseConnectionInfoInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DynamicInitDb


