-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.table
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlTable

def jfields (this : JV) : JM JV := do
    JR.setField this "END" (JV.str ">")
    JR.setField this "START" (JV.str "<table ")
    JR.setField this "ENDTAG" (JV.str "</table>")
    JR.setField this "CLASS" (JV.str "class")
    JR.setField this "DIRECTION" (JV.str "dir")
    JR.setField this "ID" (JV.str "id")
    JR.setField this "LANG" (JV.str "lang")
    JR.setField this "UNITS" (JV.str "units")
    JR.setField this "BORDER" (JV.str "border")
    JR.setField this "CELLPADDING" (JV.str "cellpadding")
    JR.setField this "CELLSPACING" (JV.str "cellspacing")
    JR.setField this "COLS" (JV.str "cols")
    JR.setField this "FLOAT" (JV.str "float")
    JR.setField this "FRAME" (JV.str "frame")
    JR.setField this "RULES" (JV.str "rules")
    JR.setField this "STYLE" (JV.str "style")
    JR.setField this "BORDERCOLLAPSE" (JV.str "border-collapse: collapse")
    JR.setField this "numberOfColumns" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addRow_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_htmlRow : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.lt (<- JR.getField this "numberOfColumns") (<- JR.call l_htmlRow "getNumberOfColumns_0" #[])) then
        JR.setField this "numberOfColumns" (JR.asI (<- JR.call l_htmlRow "getNumberOfColumns_0" #[]))
        pure ()
    let _ := (<- JR.call (<- JR.getField this "htmlRowsVector") "add_1" #[l_htmlRow])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_result : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    let mut l_attributeKeys : JV := (<- JR.call (<- JR.call (<- JR.getInherited this "HtmlTable" "otherAttributes") "keySet_0" #[]) "toArray_0" #[])
    l_result := (<- JR.getField this "before")
    l_result := (<- JR.concat l_result (<- JR.getField this "START"))
    l_result := (<- JR.concat l_result (JV.str " "))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_attributeKeys))) then break
            let mut l_key : JV := (<- JR.aget l_attributeKeys l_i)
            let mut l_value : JV := (<- JR.call (<- JR.getInherited this "HtmlTable" "otherAttributes") "get_1" #[l_key])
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
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "htmlRowsVector") "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            l_result := (<- JR.concat l_result (<- JR.call (<- JR.call (<- JR.getField this "htmlRowsVector") "get_1" #[l_i]) "toString_0" #[]))
            l_result := (<- JR.concat l_result (JV.str " "))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    l_result := (<- JR.concat l_result (<- JR.getField this "ENDTAG"))
    l_result := (<- JR.concat l_result (<- JR.getField this "after"))
    return l_result


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_before : JV := (JR.arg jargs 0)
    let mut l_cellpadding : JV := (JR.arg jargs 1)
    let mut l_cellspacing : JV := (JR.arg jargs 2)
    let mut l_after : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "HtmlTag" this #[]
    let _ <- jfields this
    JR.setField this "before" l_before
    JR.setField this "cellpadding" l_cellpadding
    JR.setField this "cellspacing" l_cellspacing
    JR.setField this "after" l_after
    JR.setField this "htmlRowsVector" (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.callInherited this "HtmlTable" "addAttribute_2" #[(<- JR.getField this "BORDER"), (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.callInherited this "HtmlTable" "addAttribute_2" #[(<- JR.getField this "CELLPADDING"), (<- JR.getField this "cellpadding")])
    let _ := (<- JR.callInherited this "HtmlTable" "addAttribute_2" #[(<- JR.getField this "CELLSPACING"), (<- JR.getField this "cellspacing")])
    let _ := (<- JR.callInherited this "HtmlTable" "addAttribute_2" #[(<- JR.getField this "STYLE"), (<- JR.getField this "BORDERCOLLAPSE")])
    pure this

initialize JR.registerClass {
    name := "HtmlTable",
    javaName := "org.allbinary.logic.visual.dhtml.html.table.HtmlTable",
    super := "HtmlTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("END", JV.null), ("START", JV.null), ("ENDTAG", JV.null), ("CLASS", JV.null), ("DIRECTION", JV.null), ("ID", JV.null), ("LANG", JV.null), ("UNITS", JV.null), ("BORDER", JV.null), ("CELLPADDING", JV.null), ("CELLSPACING", JV.null), ("COLS", JV.null), ("FLOAT", JV.null), ("FRAME", JV.null), ("RULES", JV.null), ("STYLE", JV.null), ("BORDERCOLLAPSE", JV.null), ("numberOfColumns", (JV.int 0)), ("before", JV.null), ("border", JV.null), ("cellpadding", JV.null), ("cellspacing", JV.null), ("style", JV.null), ("name", JV.null), ("after", JV.null), ("htmlRowsVector", JV.null)],
    statics := #[],
    methods := #[
        ("addRow_1", #["HtmlRow"], false, m_addRow_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_4", #["String", "String", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlTable


