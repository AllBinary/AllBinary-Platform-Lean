-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MouseActionScriptInput

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_MouseActionScriptInput" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    JR.setField this "point" l_point
    pure JV.null


def m_getPoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "point")


def m_getButtonClicks_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "buttons"))


def m_setButtonClicks_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buttons : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "buttons" (JR.asI l_buttons)
    pure JV.null


def m_showDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "mouseActionScriptInputJPanel") "getMouseActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "MouseActionScriptInputData" "BUTTONS"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call this "getButtonClicks_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil_MouseActionScriptInput") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toHashMap()")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callSuper "BasicProfileActionScriptInput" this "toXmlNode_1" #[l_document])
    let mut l_mouseNode : JV := (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getStatic "MouseActionScriptInputData" "NAME"), (<- JR.call this "toHashMap_0" #[])])
    let _ := (<- JR.call l_node "appendChild_1" #[l_mouseNode])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "MouseActionScriptInputData" "MOVE_X"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField (<- JR.call this "getPoint_0" #[]) "x")])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "MouseActionScriptInputData" "MOVE_Y"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField (<- JR.call this "getPoint_0" #[]) "y")])])
    let _ := (<- JR.call l_mouseNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getStatic "MouseActionScriptInputData" "MOVE"), l_hashMap])])
    return l_node


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "MouseInputAutomationProcessor" "process_1" #[this])
    pure JV.null


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buttonStringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_buttonStringBuffer "append_1" #[(JV.str "1: ")])
    let mut l_booleanFactory : JV := (<- JR.callStatic "BooleanFactory" "getInstance_0" #[])
    if JR.truth (<- JR.ne ((<- JR.band (<- JR.call this "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON1_MASK"))) (JV.int 0)) then
        let _ := (<- JR.call l_buttonStringBuffer "append_1" #[(<- JR.getField l_booleanFactory "TRUE_STRING")])
        pure ()
    else
        let _ := (<- JR.call l_buttonStringBuffer "append_1" #[(<- JR.getField l_booleanFactory "FALSE_STRING")])
        pure ()
    let _ := (<- JR.call l_buttonStringBuffer "append_1" #[(JV.str " 2: ")])
    if JR.truth (<- JR.ne ((<- JR.band (<- JR.call this "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON2_MASK"))) (JV.int 0)) then
        let _ := (<- JR.call l_buttonStringBuffer "append_1" #[(<- JR.getField l_booleanFactory "TRUE_STRING")])
        pure ()
    else
        let _ := (<- JR.call l_buttonStringBuffer "append_1" #[(<- JR.getField l_booleanFactory "FALSE_STRING")])
        pure ()
    let _ := (<- JR.call l_buttonStringBuffer "append_1" #[(JV.str " 3: ")])
    if JR.truth (<- JR.ne ((<- JR.band (<- JR.call this "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON3_MASK"))) (JV.int 0)) then
        let _ := (<- JR.call l_buttonStringBuffer "append_1" #[(<- JR.getField l_booleanFactory "TRUE_STRING")])
        pure ()
    else
        let _ := (<- JR.call l_buttonStringBuffer "append_1" #[(<- JR.getField l_booleanFactory "FALSE_STRING")])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil_MouseActionScriptInput") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Input Type: ") (<- JR.call (<- JR.callInherited this "MouseActionScriptInput" "getInputRobotInterface_0" #[]) "getName_0" #[])) (JV.str " Point: ")) (<- JR.call this "getPoint_0" #[])) (JV.str " Buttons Clicked: ")) (<- JR.call l_buttonStringBuffer "toString_0" #[])), this, (JV.str "log")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicProfileActionScriptInput" this #[(<- JR.getStatic "MouseActionScriptInput" "NAME"), l_node]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil_MouseActionScriptInput") "putF_3" #[(<- JR.getField (<- JR.getInherited this "MouseActionScriptInput" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "MouseActionScriptInput" "commonStrings") "CONSTRUCTOR")])
    JR.setField this "point" (<- JR.new "Point" #[])
    let mut l_actionNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "MouseActionScriptInputData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_actionNode JV.null) then
        let mut l_nodeList : JV := (<- JR.call l_actionNode "getChildNodes_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
                let mut l_childNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "MouseActionScriptInputData" "BUTTONS")]) (JV.int 0)) then
                    let mut l_buttons : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                    let _ := (<- JR.call this "setButtonClicks_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[l_buttons]) "intValue_0" #[])])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "MouseActionScriptInputData" "MOVE")]) (JV.int 0)) then
                        let mut l_mouseXNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "MouseActionScriptInputData" "MOVE_X"), (<- JR.call l_childNode "getChildNodes_0" #[])])
                        let mut l_mouseXString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_mouseXNode])
                        let mut l_mouseXInteger : JV := (<- JR.callStatic "Integer" "valueOf_1" #[l_mouseXString])
                        let mut l_mouseYNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "MouseActionScriptInputData" "MOVE_Y"), (<- JR.call l_childNode "getChildNodes_0" #[])])
                        let mut l_mouseYString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_mouseYNode])
                        let mut l_mouseYInteger : JV := (<- JR.callStatic "Integer" "valueOf_1" #[l_mouseYString])
                        let mut l_newPoint : JV := (<- JR.new "Point" #[(<- JR.call l_mouseXInteger "intValue_0" #[]), (<- JR.call l_mouseYInteger "intValue_0" #[])])
                        let _ := (<- JR.call this "setPoint_1" #[l_newPoint])
                        pure ()
                    else
                        throw (<- JR.new "Exception" #[(JV.str "Action Script Input Unknown Node")])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "Action Script Input Node Null")])
    let _ := (<- JR.callInherited this "MouseActionScriptInput" "setAllowsChildren_1" #[(JV.bool false)])
    JR.setField this "mouseActionScriptInputJPanel" (<- JR.new "MouseActionScriptInputJPanel" #[this])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicProfileActionScriptInput" this #[(<- JR.getStatic "MouseActionScriptInput" "NAME")]
    let _ <- jfields this
    JR.setField this "point" (<- JR.new "Point" #[])
    let _ := (<- JR.callInherited this "MouseActionScriptInput" "setAllowsChildren_1" #[(JV.bool false)])
    JR.setField this "mouseActionScriptInputJPanel" (<- JR.new "MouseActionScriptInputJPanel" #[this])
    pure this

initialize JR.registerClass {
    name := "MouseActionScriptInput",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput",
    super := "BasicProfileActionScriptInput",
    interfaces := #["MouseActionScriptInputInterface"],
    isInterface := false,
    fields := #[("logUtil_MouseActionScriptInput", JV.null), ("point", JV.null), ("buttons", (JV.int 0)), ("mouseActionScriptInputJPanel", JV.null)],
    statics := #[("NAME", (JV.str "Mouse"))],
    methods := #[
        ("setPoint_1", #["Point"], false, m_setPoint_1), 
        ("getPoint_0", #[], false, m_getPoint_0), 
        ("getButtonClicks_0", #[], false, m_getButtonClicks_0), 
        ("setButtonClicks_1", #["int"], false, m_setButtonClicks_1), 
        ("showDialog_0", #[], false, m_showDialog_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("process_1", #["Long"], false, m_process_1), 
        ("log_0", #[], false, m_log_0), 
        ("jinit_1", #["Node"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MouseActionScriptInput


