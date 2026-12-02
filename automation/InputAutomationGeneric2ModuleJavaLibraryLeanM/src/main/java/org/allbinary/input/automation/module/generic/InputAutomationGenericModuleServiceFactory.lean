-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationGenericModuleServiceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InputAutomationGenericModuleServiceFactory" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InputAutomationGenericModuleServiceFactory" "inputAutomationGenericModuleServiceFactory" (<- JR.new "InputAutomationGenericModuleServiceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InputAutomationGenericModuleServiceFactory" "inputAutomationGenericModuleServiceFactory")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "InputAutomationModuleServiceFactory" this #[]
    let _ <- jfields this
    try
        let mut l_inputAutomationModuleInterfaceArray : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
        JR.aset l_inputAutomationModuleInterfaceArray (JV.int 0) (<- JR.new "GenericModuleFactory" #[])
        let _ := (<- JR.callInherited this "InputAutomationGenericModuleServiceFactory" "setInputAutomationModuleInterfaceArray_1" #[l_inputAutomationModuleInterfaceArray])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_InputAutomationGenericModuleServiceFactory") "put_4" #[(<- JR.getField (<- JR.getInherited this "InputAutomationGenericModuleServiceFactory" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "InputAutomationGenericModuleServiceFactory" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "InputAutomationGenericModuleServiceFactory",
    javaName := "org.allbinary.input.automation.module.generic.InputAutomationGenericModuleServiceFactory",
    super := "InputAutomationModuleServiceFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_InputAutomationGenericModuleServiceFactory", JV.null)],
    statics := #[("inputAutomationGenericModuleServiceFactory", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationGenericModuleServiceFactory


