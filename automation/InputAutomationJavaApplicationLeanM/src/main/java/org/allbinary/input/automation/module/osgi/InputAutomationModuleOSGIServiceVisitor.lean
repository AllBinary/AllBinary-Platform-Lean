-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationModuleOSGIServiceVisitor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_1_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    return (<- JR.call this "visit_1" #[l_anyType])


def m_visit_1_OSGIServiceInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_osgiServiceInterface : JV := (JR.arg jargs 0)
    try
        let mut l_inputAutomationModuleService : JV := l_osgiServiceInterface
        let mut l_inputAutomationModuleInterfaceArray : JV := (<- JR.call l_inputAutomationModuleService "getInputAutomationModuleInterfaceArray_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_inputAutomationModuleInterfaceArray))) then break
                let _ := (<- JR.call (<- JR.callStatic "InputAutomationJFrame" "getInstance_0" #[]) "onAdd_1" #[(<- JR.callStatic "InputAutomationConfigurationUtil" "getChangeEvent_1" #[(<- JR.aget l_inputAutomationModuleInterfaceArray l_index)])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "visit"), l_e])
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationModuleOSGIServiceVisitor",
    javaName := "org.allbinary.input.automation.module.osgi.InputAutomationModuleOSGIServiceVisitor",
    super := "Object",
    interfaces := #["OSGIServiceVisitorInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[],
    methods := #[
        ("visit_1", #["Any"], false, m_visit_1_Any), 
        ("visit_1", #["OSGIServiceInterface"], false, m_visit_1_OSGIServiceInterface), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationModuleOSGIServiceVisitor


