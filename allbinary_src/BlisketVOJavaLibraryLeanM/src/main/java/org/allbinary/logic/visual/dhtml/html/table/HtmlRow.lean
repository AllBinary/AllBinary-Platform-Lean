-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.table
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlRow

def jfields (this : JV) : JM JV := do
    JR.setField this "END" (JV.str ">")
    JR.setField this "START" (JV.str "<tr ")
    JR.setField this "ENDTAG" (JV.str "</tr>")
    JR.setField this "numberOfColumns" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addCell_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_htmlCell : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "htmlCellsVector") "add_1" #[l_htmlCell])
    JR.setField this "numberOfColumns" (JR.inc (<- JR.getField this "numberOfColumns"))
    pure JV.null


def m_getNumberOfColumns_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "numberOfColumns"))


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_result : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    let mut l_attributeKeys : JV := (<- JR.call (<- JR.call (<- JR.getInherited this "HtmlRow" "otherAttributes") "keySet_0" #[]) "toArray_0" #[])
    let mut l_attributeSize : JV := (JR.asI (<- JR.alen l_attributeKeys))
    let mut l_cellSize : JV := (JR.asI (<- JR.call (<- JR.getField this "htmlCellsVector") "size_0" #[]))
    l_result := (<- JR.getField this "before")
    l_result := (<- JR.concat l_result (<- JR.getField this "START"))
    l_result := (<- JR.concat l_result (JV.str " "))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_attributeSize)) then break
            let mut l_key : JV := (<- JR.aget l_attributeKeys l_i)
            let mut l_value : JV := (<- JR.call (<- JR.getInherited this "HtmlRow" "otherAttributes") "get_1" #[l_key])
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
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_cellSize)) then break
            l_result := (<- JR.concat l_result (<- JR.call (<- JR.call (<- JR.getField this "htmlCellsVector") "get_1" #[l_i]) "toString_0" #[]))
            l_result := (<- JR.concat l_result (JV.str " "))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    l_result := (<- JR.concat l_result (<- JR.getField this "ENDTAG"))
    l_result := (<- JR.concat l_result (<- JR.getField this "after"))
    return l_result


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_before : JV := (JR.arg jargs 0)
    let mut l_after : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "HtmlTag" this #[]
    let _ <- jfields this
    JR.setField this "before" (<- JR.new "String" #[l_before])
    JR.setField this "after" (<- JR.new "String" #[l_after])
    JR.setField this "htmlCellsVector" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "HtmlRow",
    javaName := "org.allbinary.logic.visual.dhtml.html.table.HtmlRow",
    super := "HtmlTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("END", JV.null), ("START", JV.null), ("ENDTAG", JV.null), ("numberOfColumns", (JV.int 0)), ("before", JV.null), ("after", JV.null), ("htmlCellsVector", JV.null)],
    statics := #[],
    methods := #[
        ("addCell_1", #["HtmlCell"], false, m_addCell_1), 
        ("getNumberOfColumns_0", #[], false, m_getNumberOfColumns_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlRow


