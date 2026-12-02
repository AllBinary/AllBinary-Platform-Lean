-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageActionScriptOutput

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ImageActionScriptOutput" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "saved" (JV.bool false)
    JR.setField this "display" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getActionScriptOutputJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "actionScriptOutputJPanel")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ImageActionScriptOutputData" "DISPLAY"), (<- JR.callStatic "Boolean" "toString_1" #[(<- JR.call this "isDisplay_0" #[])])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ImageActionScriptOutputData" "SAVE"), (<- JR.callStatic "Boolean" "toString_1" #[(<- JR.call this "isSaved_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil_ImageActionScriptOutput") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toHashMap()")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callSuper "BasicProfileActionScriptOutput" this "toXmlNode_1" #[l_document])
    let mut l_newNode : JV := (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getStatic "ImageActionScriptOutputData" "NAME"), (<- JR.call this "toHashMap_0" #[])])
    let _ := (<- JR.call l_newNode "appendChild_1" #[(<- JR.call (<- JR.call this "getImageTypes_0" #[]) "toXmlNode_1" #[l_document])])
    let _ := (<- JR.call l_node "appendChild_1" #[l_newNode])
    return l_node


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ImageActionScriptOutputProcessor" "process_2" #[this, l_frame])
    pure JV.null


def m_showDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "actionScriptOutputJPanel") "getCapturedImageActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def m_isSaved_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "saved")


def m_setSaved_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_saved : JV := (JR.arg jargs 0)
    JR.setField this "saved" l_saved
    pure JV.null


def m_isDisplay_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "display")


def m_setDisplay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_display : JV := (JR.arg jargs 0)
    JR.setField this "display" l_display
    pure JV.null


def m_future_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Is Save: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isSaved_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Is Display: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isDisplay_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getImageTypes_0" #[]) "toString_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil_ImageActionScriptOutput") "putF_3" #[(<- JR.call this "future_toString_0" #[]), this, (JV.str "log")])
    pure JV.null


def m_getImageTypes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageTypes")


def m_setImageTypes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageTypes : JV := (JR.arg jargs 0)
    JR.setField this "imageTypes" l_imageTypes
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicProfileActionScriptOutput" this #[(<- JR.getStatic "ImageActionScriptOutput" "NAME"), l_node]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil_ImageActionScriptOutput") "putF_3" #[(<- JR.getField (<- JR.getInherited this "ImageActionScriptOutput" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "ImageActionScriptOutput" "commonStrings") "CONSTRUCTOR")])
    let mut l_actionNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "ImageActionScriptOutputData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_actionNode JV.null) then
        let mut l_nodeList : JV := (<- JR.call l_actionNode "getChildNodes_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
                let mut l_childNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ImageActionScriptOutputData" "SAVE")]) (JV.int 0)) then
                    let mut l_booleanString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                    let _ := (<- JR.call this "setSaved_1" #[(<- JR.call (<- JR.new "Boolean" #[l_booleanString]) "booleanValue_0" #[])])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ImageActionScriptOutputData" "DISPLAY")]) (JV.int 0)) then
                        let mut l_booleanString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                        let _ := (<- JR.call this "setSaved_1" #[(<- JR.call (<- JR.new "Boolean" #[l_booleanString]) "booleanValue_0" #[])])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ImageActionScriptOutputData" "TYPES")]) (JV.int 0)) then
                            let _ := (<- JR.call this "setImageTypes_1" #[(<- JR.new "ImageTypes" #[l_childNode])])
                            pure ()
                        else
                            throw (<- JR.new "Exception" #[(JV.str "Action Script Output Unknown Node")])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "Action Script Output Node Null")])
    let _ := (<- JR.callInherited this "ImageActionScriptOutput" "setAllowsChildren_1" #[(JV.bool false)])
    JR.setField this "actionScriptOutputJPanel" (<- JR.new "ImageActionScriptOutputJPanel" #[this])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicProfileActionScriptOutput" this #[(<- JR.getStatic "ImageActionScriptOutput" "NAME")]
    let _ <- jfields this
    let _ := (<- JR.call this "setImageTypes_1" #[(<- JR.new "ImageTypes" #[])])
    let _ := (<- JR.callInherited this "ImageActionScriptOutput" "setAllowsChildren_1" #[(JV.bool false)])
    JR.setField this "actionScriptOutputJPanel" (<- JR.new "ImageActionScriptOutputJPanel" #[this])
    pure this

initialize JR.registerClass {
    name := "ImageActionScriptOutput",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput",
    super := "BasicProfileActionScriptOutput",
    interfaces := #["ImageActionScriptOutputInterface"],
    isInterface := false,
    fields := #[("logUtil_ImageActionScriptOutput", JV.null), ("saved", (JV.bool false)), ("display", (JV.bool false)), ("imageTypes", JV.null), ("actionScriptOutputJPanel", JV.null)],
    statics := #[("NAME", (JV.str "Captures"))],
    methods := #[
        ("getActionScriptOutputJPanel_0", #[], false, m_getActionScriptOutputJPanel_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("process_1", #["Long"], false, m_process_1), 
        ("showDialog_0", #[], false, m_showDialog_0), 
        ("isSaved_0", #[], false, m_isSaved_0), 
        ("setSaved_1", #["boolean"], false, m_setSaved_1), 
        ("isDisplay_0", #[], false, m_isDisplay_0), 
        ("setDisplay_1", #["boolean"], false, m_setDisplay_1), 
        ("future_toString_0", #[], false, m_future_toString_0), 
        ("log_0", #[], false, m_log_0), 
        ("getImageTypes_0", #[], false, m_getImageTypes_0), 
        ("setImageTypes_1", #["ImageTypes"], false, m_setImageTypes_1), 
        ("jinit_1", #["Node"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageActionScriptOutput


