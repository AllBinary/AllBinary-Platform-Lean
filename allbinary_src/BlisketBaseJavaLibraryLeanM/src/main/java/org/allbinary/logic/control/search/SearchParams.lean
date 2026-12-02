-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.search
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SearchParams

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_column : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "columnsAndSearchValues") "put_2" #[l_column, l_value])
    pure JV.null


def m_setOrder_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "order" l_value
    pure JV.null


def m_setSortBy_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "sortBy" l_value
    pure JV.null


def m_setLength_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "listLength" l_value
    pure JV.null


def m_setStartPage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "startPage" l_value
    pure JV.null


def m_setEndPage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "endPage" l_value
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "columnsAndSearchValues")


def m_getOrder_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "order")


def m_getSortBy_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "sortBy")


def m_getLength_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "listLength")


def m_getLengthInt_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "listLength") JV.null) then
        return (<- JR.new "Integer" #[(<- JR.getField this "listLength")])
    else
        return (<- JR.new "Integer" #[(JV.int 0)])
    pure JV.null


def m_getStartPage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "startPage")


def m_getEndPage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "endPage")


def m_getStartPageInt_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "startPage") JV.null) then
        return (<- JR.new "Integer" #[(<- JR.getField this "startPage")])
    else
        return (<- JR.new "Integer" #[(JV.int 0)])
    pure JV.null


def m_getEndPageInt_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "endPage") JV.null) then
        return (<- JR.new "Integer" #[(<- JR.getField this "endPage")])
    else
        return (<- JR.new "Integer" #[(JV.int 0)])
    pure JV.null


def m_getParamsNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_paramsNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "SearchData" "PARAMS"), (<- JR.getStatic "SearchData" "PARAMS")])
    let _ := (<- JR.call l_paramsNode "appendChild_1" #[(<- JR.call this "getFieldsNode_1" #[l_document])])
    let _ := (<- JR.call l_paramsNode "appendChild_1" #[(<- JR.call this "getOrderNode_1" #[l_document])])
    let _ := (<- JR.call l_paramsNode "appendChild_1" #[(<- JR.call this "getSortByNode_1" #[l_document])])
    let _ := (<- JR.call l_paramsNode "appendChild_1" #[(<- JR.call this "getLengthNode_1" #[l_document])])
    return l_paramsNode


def m_getFieldsNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_fieldsNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "SearchData" "FIELDS"), (<- JR.call (<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "columnsAndSearchValues") "size_0" #[])]) "toString_0" #[])])
    let mut l_set : JV := (<- JR.call (<- JR.getField this "columnsAndSearchValues") "keySet_0" #[])
    let mut l_searchValueArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_searchValueArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_key : JV := (<- JR.aget l_searchValueArray l_index)
            let mut l_searchValue : JV := (<- JR.call (<- JR.getField this "columnsAndSearchValues") "get_1" #[l_key])
            let _ := (<- JR.call l_fieldsNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_4" #[l_document, (<- JR.getStatic "SearchData" "FIELD"), l_key, (<- JR.callStatic "ToDomHelper" "convertNull_1" #[l_searchValue])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_fieldsNode


def m_getOrderNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "SearchData" "ORDER"), (<- JR.callStatic "ToDomHelper" "convertNull_1" #[(<- JR.call this "getOrder_0" #[])])])


def m_getSortByNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "SearchData" "SORTBY"), (<- JR.callStatic "ToDomHelper" "convertNull_1" #[(<- JR.call this "getSortBy_0" #[])])])


def m_getLengthNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "SearchData" "LENGTH"), (<- JR.callStatic "ToDomHelper" "convertNull_1" #[(<- JR.call this "getLength_0" #[])])])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "columnsAndSearchValues" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call this "setLength_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "SearchData" "LENGTH")])])
    let _ := (<- JR.call this "setOrder_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "SearchData" "ORDER")])])
    let mut l_page : JV := (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "SearchData" "PAGE")])
    let _ := (<- JR.call this "setStartPage_1" #[l_page])
    let _ := (<- JR.call this "setEndPage_1" #[l_page])
    let _ := (<- JR.call this "setSortBy_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "SearchData" "SORTBY")])])
    let mut l_index : JV := (JR.asI (JV.int 0))
    let mut l_columnName : JV := (<- JR.call l_request "getParameter_1" #[(<- JR.concat (<- JR.getStatic "SearchData" "COLUMNNAME") (JV.str "[0]"))])
    let mut l_columnValue : JV := (<- JR.call l_request "getParameter_1" #[(<- JR.concat (<- JR.getStatic "SearchData" "COLUMNVALUE") (JV.str "[0]"))])
    repeat
        if !(JR.truth (<- JR.ne l_columnName JV.null)) then break
        let _ := (<- JR.call this "add_2" #[l_columnName, l_columnValue])
        l_index := (JR.inc l_index)
        l_columnName := (<- JR.call l_request "getParameter_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getStatic "SearchData" "COLUMNNAME") (JV.str "[")) l_index) (JV.str "]"))])
        l_columnValue := (<- JR.call l_request "getParameter_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getStatic "SearchData" "COLUMNVALUE") (JV.str "[")) l_index) (JV.str "]"))])
        pure ()
    pure this

initialize JR.registerClass {
    name := "SearchParams",
    javaName := "org.allbinary.logic.control.search.SearchParams",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("columnsAndSearchValues", JV.null), ("order", JV.null), ("sortBy", JV.null), ("listLength", JV.null), ("startPage", JV.null), ("endPage", JV.null)],
    statics := #[],
    methods := #[
        ("add_2", #["String", "String"], false, m_add_2), 
        ("setOrder_1", #["String"], false, m_setOrder_1), 
        ("setSortBy_1", #["String"], false, m_setSortBy_1), 
        ("setLength_1", #["String"], false, m_setLength_1), 
        ("setStartPage_1", #["String"], false, m_setStartPage_1), 
        ("setEndPage_1", #["String"], false, m_setEndPage_1), 
        ("get_0", #[], false, m_get_0), 
        ("getOrder_0", #[], false, m_getOrder_0), 
        ("getSortBy_0", #[], false, m_getSortBy_0), 
        ("getLength_0", #[], false, m_getLength_0), 
        ("getLengthInt_0", #[], false, m_getLengthInt_0), 
        ("getStartPage_0", #[], false, m_getStartPage_0), 
        ("getEndPage_0", #[], false, m_getEndPage_0), 
        ("getStartPageInt_0", #[], false, m_getStartPageInt_0), 
        ("getEndPageInt_0", #[], false, m_getEndPageInt_0), 
        ("getParamsNode_1", #["Document"], false, m_getParamsNode_1), 
        ("getFieldsNode_1", #["Document"], false, m_getFieldsNode_1), 
        ("getOrderNode_1", #["Document"], false, m_getOrderNode_1), 
        ("getSortByNode_1", #["Document"], false, m_getSortByNode_1), 
        ("getLengthNode_1", #["Document"], false, m_getLengthNode_1), 
        ("jinit_1", #["HttpServletRequest"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SearchParams


