-- Generated Code Do Not Modify
-- package org.allbinary.bundle.logic.system.loader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CryptServiceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "cryptService" (<- JR.new "CryptService" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getService_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundle : JV := (JR.arg jargs 0)
    let mut l_registration : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getService")])
    return (<- JR.getField this "cryptService")


def m_ungetService_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundle : JV := (JR.arg jargs 0)
    let mut l_registration : JV := (JR.arg jargs 1)
    let mut l_service : JV := (JR.arg jargs 2)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CryptServiceFactory",
    javaName := "org.allbinary.bundle.logic.system.loader.CryptServiceFactory",
    super := "Object",
    interfaces := #["ServiceFactory"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("cryptService", JV.null)],
    statics := #[],
    methods := #[
        ("getService_2", #["Bundle", "ServiceRegistration"], false, m_getService_2), 
        ("ungetService_3", #["Bundle", "ServiceRegistration", "Any"], false, m_ungetService_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CryptServiceFactory


