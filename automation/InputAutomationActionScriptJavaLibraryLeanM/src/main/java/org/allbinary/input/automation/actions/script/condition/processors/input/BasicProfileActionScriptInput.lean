-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicProfileActionScriptInput

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_BasicProfileActionScriptInput" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "time"))


def m_setTime_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_time : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "time" (JR.asI l_time)
    pure JV.null


def m_BasicProfileActionScriptInput_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "GenericProfileActionScriptInputData" "TYPE"), (<- JR.call (<- JR.call this "getInputRobotInterface_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "GenericProfileActionScriptInputData" "DELAY"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call this "getTime_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicProfileActionScriptInput") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toHashMap()")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getStatic "GenericProfileActionScriptInputData" "NAME"), (<- JR.call this "BasicProfileActionScriptInput_toHashMap_0" #[])])
    return l_node


def m_setInputRobotInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputRobotInterface : JV := (JR.arg jargs 0)
    JR.setField this "inputRobotInterface" l_inputRobotInterface
    pure JV.null


def m_getInputRobotInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputRobotInterface")


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callSuper "BasicProfileActionScriptProcessor" this "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Input Type: ")])
    if JR.truth (<- JR.ne (<- JR.call this "getInputRobotInterface_0" #[]) JV.null) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getInputRobotInterface_0" #[]) "getName_0" #[])])
        pure ()
    else
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")])
        pure ()
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Time: ")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(JR.toJ (<- JR.call this "getTime_0" #[]))])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BasicProfileActionScriptProcessor" this #[l_label, l_node]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicProfileActionScriptInput") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "BasicProfileActionScriptInput" "commonStrings") "START") l_label), this, (<- JR.getField (<- JR.getInherited this "BasicProfileActionScriptInput" "commonStrings") "CONSTRUCTOR")])
    let mut l_actionNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "GenericProfileActionScriptInputData" "TYPE"), (<- JR.call l_node "getChildNodes_0" #[])])
    let mut l_inputTypeString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_actionNode])
    let mut l_timeNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getStatic "GenericProfileActionScriptInputData" "DELAY"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_timeNode JV.null) then
        let mut l_delayString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_timeNode])
        let _ := (<- JR.call this "setTime_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[l_delayString]) "intValue_0" #[])])
        pure ()
    else
        let _ := (<- JR.call this "setTime_1" #[(JV.int 0)])
        pure ()
    let _ := (<- JR.call this "setInputRobotInterface_1" #[(<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "get_1" #[l_inputTypeString])])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicProfileActionScriptProcessor" this #[l_label]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicProfileActionScriptInput") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "BasicProfileActionScriptInput" "commonStrings") "START") l_label), this, (<- JR.getField (<- JR.getInherited this "BasicProfileActionScriptInput" "commonStrings") "CONSTRUCTOR")])
    let mut l_inputRobotFactory : JV := (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[])
    let mut l_hashtable : JV := (<- JR.call l_inputRobotFactory "get_0" #[])
    let mut l_set : JV := (<- JR.call l_hashtable "keySet_0" #[])
    let mut l_iterator : JV := (<- JR.call l_set "iterator_0" #[])
    let _ := (<- JR.call this "setInputRobotInterface_1" #[(<- JR.call l_inputRobotFactory "get_1" #[(<- JR.call l_iterator "next_0" #[])])])
    let _ := (<- JR.call this "setTime_1" #[(JV.int 0)])
    pure this

initialize JR.registerClass {
    name := "BasicProfileActionScriptInput",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput",
    super := "BasicProfileActionScriptProcessor",
    interfaces := #["ProfileActionScriptInputInterface"],
    isInterface := false,
    fields := #[("logUtil_BasicProfileActionScriptInput", JV.null), ("inputRobotInterface", JV.null), ("time", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getTime_0", #[], false, m_getTime_0), 
        ("setTime_1", #["int"], false, m_setTime_1), 
        ("BasicProfileActionScriptInput_toHashMap_0", #[], false, m_BasicProfileActionScriptInput_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("setInputRobotInterface_1", #["InputRobotInterface"], false, m_setInputRobotInterface_1), 
        ("getInputRobotInterface_0", #[], false, m_getInputRobotInterface_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["String", "Node"], false, jinit_2), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicProfileActionScriptInput


