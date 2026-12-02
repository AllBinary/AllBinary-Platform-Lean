-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlForm

def jfields (this : JV) : JM JV := do
    JR.setField this "FORMBEGIN" (JV.str "<form ")
    JR.setField this "END" (JV.str ">")
    JR.setField this "FORMEND" (JV.str "</form>")
    JR.setField this "ACTION" (JV.str "ACTION=\"")
    JR.setField this "GET" (JV.str "GET\"")
    JR.setField this "POST" (JV.str "POST\"")
    JR.setField this "METHODS" (<- JR.arrayOf "L" #[(<- JR.getField this "GET"), (<- JR.getField this "POST")])
    JR.setField this "METHOD" (JV.str "METHOD=\"")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setPost_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "method" (<- JR.getField this "POST")
    pure JV.null


def m_setGet_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "method" (<- JR.getField this "GET")
    pure JV.null


def m_addInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_htmlInput : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "inputs") "add_1" #[l_htmlInput])
    pure JV.null


def m_addTable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_htmlTable : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "inputs") "add_1" #[l_htmlTable])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_result : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    let mut l_inputArray : JV := (<- JR.call (<- JR.getField this "inputs") "toArray_0" #[])
    let mut l_inputSize : JV := (JR.asI (<- JR.alen l_inputArray))
    l_result := (<- JR.getField this "FORMBEGIN")
    l_result := (<- JR.concat l_result (<- JR.getField this "METHOD"))
    l_result := (<- JR.concat l_result (<- JR.getField this "method"))
    l_result := (<- JR.concat l_result (JV.str "\" "))
    l_result := (<- JR.concat l_result (<- JR.getField this "ACTION"))
    l_result := (<- JR.concat l_result (<- JR.getField this "action"))
    l_result := (<- JR.concat l_result (JV.str "\" "))
    l_result := (<- JR.concat l_result (<- JR.getField this "END"))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_inputSize)) then break
            l_result := (<- JR.concat l_result (<- JR.call (<- JR.aget l_inputArray l_i) "toString_0" #[]))
            l_result := (<- JR.concat l_result (JV.str " "))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    l_result := (<- JR.concat l_result (<- JR.getField this "FORMEND"))
    return l_result


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_action : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "action" l_action
    JR.setField this "inputs" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "HtmlForm",
    javaName := "org.allbinary.logic.visual.dhtml.html.HtmlForm",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("FORMBEGIN", JV.null), ("END", JV.null), ("FORMEND", JV.null), ("ACTION", JV.null), ("GET", JV.null), ("POST", JV.null), ("METHODS", JV.null), ("METHOD", JV.null), ("method", JV.null), ("action", JV.null), ("inputs", JV.null)],
    statics := #[],
    methods := #[
        ("setPost_0", #[], false, m_setPost_0), 
        ("setGet_0", #[], false, m_setGet_0), 
        ("addInput_1", #["HtmlInput"], false, m_addInput_1), 
        ("addTable_1", #["HtmlTable"], false, m_addTable_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlForm


