-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.table
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlCell

def jfields (this : JV) : JM JV := do
    JR.setField this "END" (JV.str ">")
    JR.setField this "START" (JV.str "<td ")
    JR.setField this "ENDTAG" (JV.str "</td>")
    JR.setField this "HEIGHT" (JV.str "height")
    JR.setField this "WIDTH" (JV.str "width")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addText_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_body : JV := (JR.arg jargs 0)
    JR.setField this "body" l_body
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_result : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    let mut l_attributeKeys : JV := (<- JR.call (<- JR.call (<- JR.getInherited this "HtmlCell" "otherAttributes") "keySet_0" #[]) "toArray_0" #[])
    let mut l_attributeSize : JV := (JR.asI (<- JR.alen l_attributeKeys))
    l_result := (<- JR.getField this "before")
    l_result := (<- JR.concat l_result (<- JR.getField this "START"))
    l_result := (<- JR.concat l_result (JV.str " "))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_attributeSize)) then break
            let mut l_key : JV := (<- JR.aget l_attributeKeys l_i)
            let mut l_value : JV := (<- JR.call (<- JR.getInherited this "HtmlCell" "otherAttributes") "get_1" #[l_key])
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
    l_result := (<- JR.concat l_result (<- JR.getField this "body"))
    l_result := (<- JR.concat l_result (<- JR.getField this "ENDTAG"))
    l_result := (<- JR.concat l_result (<- JR.getField this "after"))
    return l_result


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_before : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.arg jargs 1)
    let mut l_height : JV := (JR.arg jargs 2)
    let mut l_after : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "HtmlTag" this #[]
    let _ <- jfields this
    JR.setField this "before" (<- JR.new "String" #[l_before])
    JR.setField this "after" (<- JR.new "String" #[l_after])
    JR.setField this "height" (<- JR.new "String" #[l_height])
    JR.setField this "width" (<- JR.new "String" #[l_width])
    let _ := (<- JR.callInherited this "HtmlCell" "addAttribute_2" #[(<- JR.getField this "HEIGHT"), (<- JR.getField this "height")])
    let _ := (<- JR.callInherited this "HtmlCell" "addAttribute_2" #[(<- JR.getField this "WIDTH"), (<- JR.getField this "width")])
    pure this

initialize JR.registerClass {
    name := "HtmlCell",
    javaName := "org.allbinary.logic.visual.dhtml.html.table.HtmlCell",
    super := "HtmlTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("END", JV.null), ("START", JV.null), ("ENDTAG", JV.null), ("HEIGHT", JV.null), ("WIDTH", JV.null), ("height", JV.null), ("width", JV.null), ("before", JV.null), ("body", JV.null), ("after", JV.null)],
    statics := #[],
    methods := #[
        ("addText_1", #["String"], false, m_addText_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_4", #["String", "String", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlCell


