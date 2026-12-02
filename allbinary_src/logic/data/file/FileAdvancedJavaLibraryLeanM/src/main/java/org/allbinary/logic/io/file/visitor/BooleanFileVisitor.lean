-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.visitor
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BooleanFileVisitor

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_1_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    return (<- JR.call this "visit_1" #[l_anyType])


def m_visit_1_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_list : JV := (<- JR.call this "getFilterStringBasicArrayList_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
    let mut l_nextFileFilterString : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextFileFilterString := (<- JR.call l_list "get_1" #[l_index])
            if JR.truth (<- JR.call (<- JR.call this "visit_2" #[l_file, l_nextFileFilterString]) "booleanValue_0" #[]) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_getFilterStringBasicArrayList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "filterStringBasicArrayList")


def m_setFilterStringBasicArrayList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filterStringBasicArrayList : JV := (JR.arg jargs 0)
    JR.setField this "filterStringBasicArrayList" l_filterStringBasicArrayList
    pure JV.null


def m_visit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_fileNameString : JV := (JR.arg jargs 1)
    return (JV.bool false)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filterStringBasicArrayList : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setFilterStringBasicArrayList_1" #[l_filterStringBasicArrayList])
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Filter BasicArrayList: ") (<- JR.call (<- JR.call this "getFilterStringBasicArrayList_0" #[]) "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "BooleanFileVisitor",
    javaName := "org.allbinary.logic.io.file.visitor.BooleanFileVisitor",
    super := "Object",
    interfaces := #["VisitorInterface"],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("filterStringBasicArrayList", JV.null)],
    statics := #[],
    methods := #[
        ("visit_1", #["Any"], false, m_visit_1_Any), 
        ("visit_1", #["AbFile"], false, m_visit_1_AbFile), 
        ("getFilterStringBasicArrayList_0", #[], false, m_getFilterStringBasicArrayList_0), 
        ("setFilterStringBasicArrayList_1", #["BasicArrayList"], false, m_setFilterStringBasicArrayList_1), 
        ("visit_2", #["AbFile", "String"], false, m_visit_2), 
        ("jinit_1", #["BasicArrayList"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BooleanFileVisitor


