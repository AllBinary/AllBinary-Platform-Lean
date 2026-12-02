-- Generated Code Do Not Modify
-- package org.allbinary.business.init.db
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitDbHelperFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 1)
    let mut l_params : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
    let mut l_classes : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
    JR.aset l_classes (JV.int 0) (<- JR.classOf "DatabaseConnectionInfoInterface")
    JR.aset l_params (JV.int 0) l_databaseConnectionInfoInterface
    let mut l_anyType : JV := (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_4" #[l_abeClientInformation, (<- JR.getStatic "InitDbHelperFactory" "CLASSNAME"), l_classes, l_params])
    return l_anyType


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_4" #[l_abeClientInformation, (<- JR.getStatic "InitDbHelperFactory" "CLASSNAME"), JV.null, JV.null])
    return l_anyType


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InitDbHelperFactory",
    javaName := "org.allbinary.business.init.db.InitDbHelperFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("CLASSNAME", (JV.str "org.allbinary.business.installer.InitDbCrypted"))],
    methods := #[
        ("getInstance_2", #["AbeClientInformationInterface", "DatabaseConnectionInfoInterface"], true, m_getInstance_2), 
        ("getInstance_1", #["AbeClientInformationInterface"], true, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitDbHelperFactory


