-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationModuleConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    if JR.truth (<- JR.ne l_nodeList JV.null) then
        let mut l_classNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DynamicObjectData" "NAME"), l_nodeList])
        if JR.truth (<- JR.ne l_classNameNode JV.null) then
            let _ := (<- JR.call this "setClassName_1" #[(<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_classNameNode])])
            let _ := (<- JR.call this "init_1" #[l_abeClientInformation])
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Class Node Null"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
            pure ()
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getStatic "InputAutomationData" "NAME") (JV.str " Node Has No Children")), this, (JV.str "Contructor")])
        pure ()
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Name: ") (<- JR.call this "getName_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "ClassName: ") (<- JR.getField this "className")), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
        let _ := (<- JR.call this "setInputAutomationModuleInterface_1" #[(<- JR.call (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, (<- JR.call this "getClassName_0" #[])])])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT"), l_e])
            throw (<- JR.new "RuntimeException" #[])
        else
            throw jex0
    pure JV.null


def m_toDomNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "InputAutomationModuleData" "NAME")])
    let mut l_classNameNode : JV := (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getStatic "DynamicObjectData" "NAME"), (<- JR.call this "getClassName_0" #[])])
    let _ := (<- JR.call l_node "appendChild_1" #[l_classNameNode])
    return l_node


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Name: ") l_name), this, (JV.str "setName")])
    JR.setField this "name" l_name
    pure JV.null


def m_getClassName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "className")


def m_setClassName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_className : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "ClassName : ") l_className), this, (JV.str "setClassName")])
    JR.setField this "className" l_className
    pure JV.null


def m_getInputAutomationModuleInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputAutomationModuleInterface")


def m_setInputAutomationModuleInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "InputAutomationModuleFactoryInterface : ") l_inputAutomationModuleInterface), this, (JV.str "setInputAutomationModuleInterface")])
    JR.setField this "inputAutomationModuleInterface" l_inputAutomationModuleInterface
    let _ := (<- JR.call this "setName_1" #[(<- JR.call (<- JR.getField this "inputAutomationModuleInterface") "getName_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_2" #[l_abeClientInformation, l_node])
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_className : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[l_name])
    let _ := (<- JR.call this "setClassName_1" #[l_className])
    let _ := (<- JR.call this "init_1" #[l_abeClientInformation])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setInputAutomationModuleInterface_1" #[l_inputAutomationModuleInterface])
    let _ := (<- JR.call this "setClassName_1" #[(<- JR.call (<- JR.call (<- JR.getField this "inputAutomationModuleInterface") "getClass_0" #[]) "getName_0" #[])])
    pure this

initialize JR.registerClass {
    name := "InputAutomationModuleConfiguration",
    javaName := "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("className", JV.null), ("name", JV.null), ("inputAutomationModuleInterface", JV.null)],
    statics := #[],
    methods := #[
        ("init_2", #["AbeClientInformationInterface", "Node"], false, m_init_2), 
        ("init_1", #["AbeClientInformationInterface"], false, m_init_1), 
        ("toDomNode_1", #["Document"], false, m_toDomNode_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("getClassName_0", #[], false, m_getClassName_0), 
        ("setClassName_1", #["String"], false, m_setClassName_1), 
        ("getInputAutomationModuleInterface_0", #[], false, m_getInputAutomationModuleInterface_0), 
        ("setInputAutomationModuleInterface_1", #["InputAutomationModuleFactoryInterface"], false, m_setInputAutomationModuleInterface_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_2", #["AbeClientInformationInterface", "Node"], false, jinit_2), 
        ("jinit_3", #["AbeClientInformationInterface", "String", "String"], false, jinit_3), 
        ("jinit_1", #["InputAutomationModuleFactoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationModuleConfiguration


