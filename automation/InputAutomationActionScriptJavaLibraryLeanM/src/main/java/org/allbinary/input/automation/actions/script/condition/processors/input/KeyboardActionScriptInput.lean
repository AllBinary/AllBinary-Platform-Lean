-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_KeyboardActionScriptInput

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_KeyboardActionScriptInput" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "keyArray" (<- JR.arrayOf "L" #[(<- JR.callStatic "KeySingletonFactory" "getInstance_1" #[(<- JR.getStatic "KeyEvent" "VK_0")])])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getDelayBetweenKeys_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "delayBetweenKeys"))


def m_setDelayBetweenKeys_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_delayBetweenKeys : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "delayBetweenKeys" (JR.asI l_delayBetweenKeys)
    pure JV.null


def m_isPress_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "press")


def m_setPress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_press : JV := (JR.arg jargs 0)
    JR.setField this "press" l_press
    pure JV.null


def m_isRelease_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "release")


def m_setRelease_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_release : JV := (JR.arg jargs 0)
    JR.setField this "release" l_release
    pure JV.null


def m_isNormal_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cand (<- JR.call this "isRelease_0" #[]) (do pure (<- JR.call this "isPress_0" #[])))


def m_setNormal_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setPress_1" #[(JV.bool true)])
    let _ := (<- JR.call this "setRelease_1" #[(JV.bool true)])
    pure JV.null


def m_getKeyArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "keyArray")


def m_setKeyArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyArray : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_keyArray JV.null) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_KeyboardActionScriptInput") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START") (<- JR.alen l_keyArray)), this, (JV.str "setKeyArray")])
        pure ()
    JR.setField this "keyArray" l_keyArray
    pure JV.null


def m_showDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "keyboardActionScriptInputJPanel") "getKeyActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def m_getText_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "KeyboardActionScriptInput" "getText_1" #[(<- JR.call this "getKeyArray_0" #[])])


def m_setText_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_KeyboardActionScriptInput") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START") l_text), this, (JV.str "setText")])
    let mut l_integerArray : JV := (<- JR.call this "integerArrayValue_1" #[l_text])
    let _ := (<- JR.call this "setKeyArray_1" #[l_integerArray])
    pure JV.null


def m_getText_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_integerArray : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JV.int 0))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    repeat
        if !(JR.truth (<- JR.lt l_index (<- JR.alen l_integerArray))) then break
        let mut l_nextInteger : JV := (<- JR.aget l_integerArray l_index)
        if JR.truth (<- JR.callStatic "KeyUtil" "isNormallyDisplayed_1" #[l_nextInteger]) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "KeyEvent" "getKeyText_1" #[l_nextInteger])])
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "&#") l_nextInteger) (JV.str ";"))])
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_integerArrayValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_KeyboardActionScriptInput") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START") l_text), this, (JV.str "integerArrayValue")])
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.lt l_index (<- JR.call l_text "length_0" #[]))) then break
        let mut l_aChar : JV := (JR.asC (<- JR.call l_text "charAt_1" #[l_index]))
        if JR.truth (<- JR.eq l_aChar (JV.char 38)) then
            if JR.truth (<- JR.eq (<- JR.call l_text "charAt_1" #[(<- JR.add l_index (JV.int 1))]) (JV.char 35)) then
                let mut l_endIndex : JV := (JR.asI (<- JR.call l_text "indexOf_2" #[(JV.char 59), (<- JR.add l_index (JV.int 1))]))
                if JR.truth (<- JR.ne l_endIndex (JV.int (-1))) then
                    let mut l_nextCharString : JV := (<- JR.call l_text "substring_2" #[(<- JR.add l_index (JV.int 2)), l_endIndex])
                    let _ := (<- JR.call (<- JR.getField this "logUtil_KeyboardActionScriptInput") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "NEXT") (JV.str " Char String: ")) l_nextCharString), this, (JV.str "integerArrayValue")])
                    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call l_nextCharString "substring_2" #[l_index, (<- JR.call l_nextCharString "length_0" #[])])])])
                    l_index := (JR.asI (<- JR.add (<- JR.add l_index (<- JR.call l_nextCharString "length_0" #[])) (JV.int 3)))
                    continue
                pure ()
            pure ()
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.callStatic "KeySingletonFactory" "getHashtable_0" #[]) "get_1" #[(<- JR.callStatic "String" "valueOf_1" #[l_aChar])])])
        l_index := (JR.inc l_index)
        pure ()
    let mut l_integerArray : JV := (<- JR.call l_vector "toArrayType_1" #[(<- JR.newArray "L" 1 #[(<- JR.call l_vector "size_0" #[])])])
    return l_integerArray


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.call this "getKeyArray_0" #[])))) then break
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.concat (<- JR.getStatic "KeyboardActionScriptInputData" "KEY") l_index), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.aget (<- JR.call this "getKeyArray_0" #[]) l_index)])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "KeyboardActionScriptInputData" "DELAY_BETWEEN_KEYS"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call this "getDelayBetweenKeys_0" #[])])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "KeyboardActionScriptInputData" "PRESS"), (<- JR.callStatic "Boolean" "toString_1" #[(<- JR.call this "isPress_0" #[])])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "KeyboardActionScriptInputData" "RELEASE"), (<- JR.callStatic "Boolean" "toString_1" #[(<- JR.call this "isRelease_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil_KeyboardActionScriptInput") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toHashMap()")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callSuper "BasicProfileActionScriptInput" this "toXmlNode_1" #[l_document])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getStatic "KeyboardActionScriptInputData" "NAME"), (<- JR.call this "toHashMap_0" #[])])])
    return l_node


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "KeyboardInputAutomationProcessor" "process_1" #[this])
    pure JV.null


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil_KeyboardActionScriptInput") "putF_3" #[(<- JR.call this "toString_0" #[]), this, (JV.str "log")])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callSuper "BasicProfileActionScriptInput" this "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Text: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getText_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " isPress: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isPress_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " isRelease: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isRelease_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Between Key Delay: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getDelayBetweenKeys_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicProfileActionScriptInput" this #[(<- JR.getStatic "KeyboardActionScriptInput" "NAME"), l_node]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil_KeyboardActionScriptInput") "putF_3" #[(<- JR.getField (<- JR.getInherited this "KeyboardActionScriptInput" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "KeyboardActionScriptInput" "commonStrings") "CONSTRUCTOR")])
    let mut l_actionNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "KeyboardActionScriptInputData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_actionNode JV.null) then
        let mut l_nodeList : JV := (<- JR.call l_actionNode "getChildNodes_0" #[])
        let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
                let mut l_childNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
                if JR.truth (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "startsWith_1" #[(<- JR.getStatic "KeyboardActionScriptInputData" "KEY")]) then
                    let mut l_keyString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[l_keyString])])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "KeyboardActionScriptInputData" "DELAY_BETWEEN_KEYS")]) (JV.int 0)) then
                        let mut l_time : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                        let _ := (<- JR.call this "setDelayBetweenKeys_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[l_time]) "intValue_0" #[])])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "KeyboardActionScriptInputData" "PRESS")]) (JV.int 0)) then
                            let mut l_value : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                            let _ := (<- JR.call this "setPress_1" #[(<- JR.callStatic "Boolean" "valueOf_1" #[l_value])])
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "KeyboardActionScriptInputData" "RELEASE")]) (JV.int 0)) then
                                let mut l_value : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                                let _ := (<- JR.call this "setRelease_1" #[(<- JR.callStatic "Boolean" "valueOf_1" #[l_value])])
                                pure ()
                            else
                                throw (<- JR.new "Exception" #[(JV.str "Action Script Input Unknown Node")])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "setKeyArray_1" #[(<- JR.call l_vector "toArrayType_1" #[(<- JR.newArray "L" 1 #[(<- JR.call l_vector "size_0" #[])])])])
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "Action Script Input Node Null")])
    let _ := (<- JR.callInherited this "KeyboardActionScriptInput" "setAllowsChildren_1" #[(JV.bool false)])
    if JR.truth (<- JR.cand (JR.not (<- JR.call this "isPress_0" #[])) (do pure (JR.not (<- JR.call this "isRelease_0" #[])))) then
        let _ := (<- JR.call this "setNormal_0" #[])
        pure ()
    JR.setField this "keyboardActionScriptInputJPanel" (<- JR.new "KeyboardActionScriptInputJPanel" #[this])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicProfileActionScriptInput" this #[(<- JR.getStatic "KeyboardActionScriptInput" "NAME")]
    let _ <- jfields this
    if JR.truth (<- JR.cand (JR.not (<- JR.call this "isPress_0" #[])) (do pure (JR.not (<- JR.call this "isRelease_0" #[])))) then
        let _ := (<- JR.call this "setNormal_0" #[])
        pure ()
    let _ := (<- JR.callInherited this "KeyboardActionScriptInput" "setAllowsChildren_1" #[(JV.bool false)])
    let _ := (<- JR.callInherited this "KeyboardActionScriptInput" "setTime_1" #[(JV.int 120)])
    JR.setField this "keyboardActionScriptInputJPanel" (<- JR.new "KeyboardActionScriptInputJPanel" #[this])
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInput",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput",
    super := "BasicProfileActionScriptInput",
    interfaces := #["KeyboardActionScriptInputInterface"],
    isInterface := false,
    fields := #[("logUtil_KeyboardActionScriptInput", JV.null), ("keyArray", JV.null), ("keyboardActionScriptInputJPanel", JV.null), ("press", (JV.bool false)), ("release", (JV.bool false)), ("delayBetweenKeys", (JV.int 0))],
    statics := #[("NAME", (JV.str "Keyboard"))],
    methods := #[
        ("getDelayBetweenKeys_0", #[], false, m_getDelayBetweenKeys_0), 
        ("setDelayBetweenKeys_1", #["int"], false, m_setDelayBetweenKeys_1), 
        ("isPress_0", #[], false, m_isPress_0), 
        ("setPress_1", #["boolean"], false, m_setPress_1), 
        ("isRelease_0", #[], false, m_isRelease_0), 
        ("setRelease_1", #["boolean"], false, m_setRelease_1), 
        ("isNormal_0", #[], false, m_isNormal_0), 
        ("setNormal_0", #[], false, m_setNormal_0), 
        ("getKeyArray_0", #[], false, m_getKeyArray_0), 
        ("setKeyArray_1", #["IntegerArr"], false, m_setKeyArray_1), 
        ("showDialog_0", #[], false, m_showDialog_0), 
        ("getText_0", #[], false, m_getText_0), 
        ("setText_1", #["String"], false, m_setText_1), 
        ("getText_1", #["IntegerArr"], true, m_getText_1), 
        ("integerArrayValue_1", #["String"], false, m_integerArrayValue_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("process_1", #["Long"], false, m_process_1), 
        ("log_0", #[], false, m_log_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["Node"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_KeyboardActionScriptInput


