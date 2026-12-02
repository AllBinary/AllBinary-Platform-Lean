-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlInput

def jfields (this : JV) : JM JV := do
    JR.setField this "END" (JV.str ">")
    JR.setField this "STARTINPUT" (JV.str "<INPUT ")
    JR.setField this "ENDINPUT" (JV.str "</INPUT>")
    JR.setField this "TYPE" (JV.str "TYPE=\"")
    JR.setField this "NAME" (JV.str "NAME=\"")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_result : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    let mut l_attributeKeys : JV := (<- JR.call (<- JR.call (<- JR.getInherited this "HtmlInput" "otherAttributes") "keySet_0" #[]) "toArray_0" #[])
    let mut l_attributeSize : JV := (JR.asI (<- JR.alen l_attributeKeys))
    l_result := (<- JR.getField this "before")
    l_result := (<- JR.concat l_result (<- JR.getField this "STARTINPUT"))
    l_result := (<- JR.concat l_result (<- JR.getField this "TYPE"))
    l_result := (<- JR.concat l_result (<- JR.getField this "type"))
    l_result := (<- JR.concat l_result (JV.str "\" "))
    l_result := (<- JR.concat l_result (<- JR.getField this "NAME"))
    l_result := (<- JR.concat l_result (<- JR.getField this "name"))
    l_result := (<- JR.concat l_result (JV.str "\" "))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_attributeSize)) then break
            let mut l_key : JV := (<- JR.aget l_attributeKeys l_i)
            let mut l_value : JV := (<- JR.call (<- JR.getInherited this "HtmlInput" "otherAttributes") "get_1" #[l_key])
            if JR.truth (<- JR.cand (<- JR.ne l_value JV.null) (do pure (<- JR.ne (<- JR.call l_value "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) then
                l_result := (<- JR.concat l_result l_key)
                l_result := (<- JR.concat l_result (JV.str "=\""))
                l_result := (<- JR.concat l_result l_value)
                l_result := (<- JR.concat l_result (JV.str "\" "))
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    l_result := (<- JR.concat l_result (<- JR.getField this "END"))
    l_result := (<- JR.concat l_result (<- JR.getField this "ENDINPUT"))
    l_result := (<- JR.concat l_result (<- JR.getField this "after"))
    return l_result


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_before : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_after : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "HtmlTag" this #[]
    let _ <- jfields this
    JR.setField this "before" l_before
    JR.setField this "type" l_type
    JR.setField this "name" l_name
    JR.setField this "after" l_after
    pure this

initialize JR.registerClass {
    name := "HtmlInput",
    javaName := "org.allbinary.logic.visual.dhtml.html.input.HtmlInput",
    super := "HtmlTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("END", JV.null), ("STARTINPUT", JV.null), ("ENDINPUT", JV.null), ("TYPE", JV.null), ("NAME", JV.null), ("before", JV.null), ("type", JV.null), ("name", JV.null), ("after", JV.null)],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_4", #["String", "String", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlInput


