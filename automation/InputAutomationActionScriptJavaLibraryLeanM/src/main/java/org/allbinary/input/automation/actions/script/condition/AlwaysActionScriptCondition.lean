-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AlwaysActionScriptCondition

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AlwaysActionScriptCondition" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "alwaysActionScriptConditionJPanel" (<- JR.new "AlwaysActionScriptConditionJPanel" #[this])
    pure JV.null


def m_isIsOn_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isOn")


def m_setIsOn_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isOn : JV := (JR.arg jargs 0)
    JR.setField this "isOn" l_isOn
    pure JV.null


def m_showDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "alwaysActionScriptConditionJPanel") "getAlwaysActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "AlwaysActionScriptConditionData" "IS_ON"), (<- JR.callStatic "Boolean" "toString_1" #[(<- JR.call this "isIsOn_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil_AlwaysActionScriptCondition") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toHashMap()")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callSuper "BasicProfileActionScriptCondition" this "toXmlNode_1" #[l_document])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getStatic "AlwaysActionScriptConditionData" "NAME"), (<- JR.call this "toHashMap_0" #[])])])
    return l_node


def m_shouldProcess_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call this "isIsOn_0" #[]) then
        return (<- JR.callSuper "BasicProfileActionScriptCondition" this "shouldProcess_1" #[l_frame])
    return (JV.bool false)


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil_AlwaysActionScriptCondition") "putF_3" #[(<- JR.concat (JV.str "Is On: ") (<- JR.call this "isIsOn_0" #[])), this, (JV.str "log")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicProfileActionScriptCondition" this #[(<- JR.getStatic "AlwaysActionScriptCondition" "NAME"), l_node]
    let _ <- jfields this
    let mut l_actionNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "AlwaysActionScriptConditionData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_actionNode JV.null) then
        let mut l_nodeList : JV := (<- JR.call l_actionNode "getChildNodes_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
                let mut l_childNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "AlwaysActionScriptConditionData" "IS_ON")]) (JV.int 0)) then
                    let mut l_booleanString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                    let _ := (<- JR.call this "setIsOn_1" #[(<- JR.call (<- JR.new "Boolean" #[l_booleanString]) "booleanValue_0" #[])])
                    pure ()
                else
                    throw (<- JR.new "Exception" #[(JV.str "Action Script Condition Unknown Node")])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "Action Script Condition Node Null")])
    let _ := (<- JR.call this "init_0" #[])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicProfileActionScriptCondition" this #[(<- JR.getStatic "AlwaysActionScriptCondition" "NAME")]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "AlwaysActionScriptCondition",
    javaName := "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition",
    super := "BasicProfileActionScriptCondition",
    interfaces := #["AlwaysActionScriptConditionInterface"],
    isInterface := false,
    fields := #[("logUtil_AlwaysActionScriptCondition", JV.null), ("alwaysActionScriptConditionJPanel", JV.null), ("isOn", (JV.bool false))],
    statics := #[("NAME", (JV.str "Always On/Off"))],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("isIsOn_0", #[], false, m_isIsOn_0), 
        ("setIsOn_1", #["boolean"], false, m_setIsOn_1), 
        ("showDialog_0", #[], false, m_showDialog_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("shouldProcess_1", #["Long"], false, m_shouldProcess_1), 
        ("log_0", #[], false, m_log_0), 
        ("jinit_1", #["Node"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AlwaysActionScriptCondition


