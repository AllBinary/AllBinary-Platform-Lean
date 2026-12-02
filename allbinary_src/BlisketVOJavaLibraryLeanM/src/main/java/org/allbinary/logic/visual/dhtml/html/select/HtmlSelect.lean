-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.select
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlSelect

def jfields (this : JV) : JM JV := do
    JR.setField this "END" (JV.str ">")
    JR.setField this "STARTSELECT" (JV.str "<SELECT ")
    JR.setField this "ENDSELECT" (JV.str "</SELECT>")
    JR.setField this "SIZE" (JV.str "SIZE=\"")
    JR.setField this "NAME" (JV.str "NAME=\"")
    JR.setField this "STARTOPTION" (JV.str "<OPTION")
    JR.setField this "SELETED" (JV.str "SELECTED")
    JR.setField this "ENDOPTION" (JV.str "</OPTION>")
    JR.setField this "multiple" (JV.str "multiple")
    JR.setField this "isMultipleSelect" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addOption_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "options") "add_1" #[l_key])
    pure JV.null


def m_addOptions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileName : JV := (JR.arg jargs 0)
    try
        let mut l_lineReader : JV := (<- JR.new "LineReader" #[l_fileName])
        repeat
            if !(JR.truth (<- JR.call l_lineReader "hasNext_0" #[])) then break
            let mut l_option : JV := (<- JR.call l_lineReader "next_0" #[])
            let _ := (<- JR.call this "addOption_1" #[l_option])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call this "addOption_1" #[(JV.str "Error")])
            pure ()
        else
            throw jex0
    pure JV.null


def m_setSelected_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selected : JV := (JR.arg jargs 0)
    JR.setField this "selected" l_selected
    pure JV.null


def m_isMultiple_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isMultipleSelect")


def m_setMultiple_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "isMultipleSelect" l_value
    pure JV.null


def m_getOptions_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_result : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    let mut l_optionsArray : JV := (<- JR.call (<- JR.getField this "options") "toArray_0" #[])
    let mut l_optionsSize : JV := (JR.asI (<- JR.alen l_optionsArray))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_optionsSize)) then break
            let mut l_value : JV := (<- JR.aget l_optionsArray l_i)
            if JR.truth (<- JR.cand (<- JR.ne l_value JV.null) (do pure (<- JR.ne (<- JR.call l_value "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) then
                l_result := (<- JR.concat l_result (<- JR.getField this "STARTOPTION"))
                l_result := (<- JR.concat l_result (<- JR.getField this "END"))
                l_result := (<- JR.concat l_result l_value)
                l_result := (<- JR.concat l_result (<- JR.getField this "ENDOPTION"))
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_result


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_result : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    let mut l_attributeKeys : JV := (<- JR.call (<- JR.call (<- JR.getInherited this "HtmlSelect" "otherAttributes") "keySet_0" #[]) "toArray_0" #[])
    let mut l_attributeSize : JV := (JR.asI (<- JR.alen l_attributeKeys))
    l_result := (<- JR.getField this "before")
    l_result := (<- JR.concat l_result (<- JR.getField this "STARTSELECT"))
    l_result := (<- JR.concat l_result (<- JR.getField this "NAME"))
    l_result := (<- JR.concat l_result (<- JR.getField this "name"))
    l_result := (<- JR.concat l_result (JV.str "\" "))
    l_result := (<- JR.concat l_result (<- JR.getField this "SIZE"))
    l_result := (<- JR.concat l_result (<- JR.getField this "size"))
    l_result := (<- JR.concat l_result (JV.str "\" "))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_attributeSize)) then break
            let mut l_key : JV := (<- JR.aget l_attributeKeys l_i)
            let mut l_value : JV := (<- JR.call (<- JR.getInherited this "HtmlSelect" "otherAttributes") "get_1" #[l_key])
            if JR.truth (<- JR.cand (<- JR.ne l_value JV.null) (do pure (<- JR.ne (<- JR.call l_value "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) then
                l_result := (<- JR.concat l_result l_key)
                l_result := (<- JR.concat l_result (JV.str "=\""))
                l_result := (<- JR.concat l_result l_value)
                l_result := (<- JR.concat l_result (JV.str "\" "))
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.call this "isMultiple_0" #[]) then
        l_result := (<- JR.concat l_result (<- JR.concat (<- JR.concat (JV.str " ") (<- JR.getField this "multiple")) (JV.str " ")))
        pure ()
    l_result := (<- JR.concat l_result (<- JR.getField this "END"))
    l_result := (<- JR.concat l_result (<- JR.call this "getOptions_0" #[]))
    l_result := (<- JR.concat l_result (<- JR.getField this "ENDSELECT"))
    l_result := (<- JR.concat l_result (<- JR.getField this "after"))
    return l_result


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_before : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_after : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "HtmlTag" this #[]
    let _ <- jfields this
    JR.setField this "before" l_before
    JR.setField this "size" l_size
    JR.setField this "name" l_name
    JR.setField this "after" l_after
    JR.setField this "options" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "HtmlSelect",
    javaName := "org.allbinary.logic.visual.dhtml.html.select.HtmlSelect",
    super := "HtmlTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("END", JV.null), ("STARTSELECT", JV.null), ("ENDSELECT", JV.null), ("SIZE", JV.null), ("NAME", JV.null), ("STARTOPTION", JV.null), ("SELETED", JV.null), ("ENDOPTION", JV.null), ("before", JV.null), ("name", JV.null), ("after", JV.null), ("size", JV.null), ("selected", JV.null), ("options", JV.null), ("multiple", JV.null), ("isMultipleSelect", (JV.bool false))],
    statics := #[],
    methods := #[
        ("addOption_1", #["String"], false, m_addOption_1), 
        ("addOptions_1", #["String"], false, m_addOptions_1), 
        ("setSelected_1", #["String"], false, m_setSelected_1), 
        ("isMultiple_0", #[], false, m_isMultiple_0), 
        ("setMultiple_1", #["boolean"], false, m_setMultiple_1), 
        ("getOptions_0", #[], false, m_getOptions_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_4", #["String", "String", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlSelect


