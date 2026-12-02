-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicTopViewGeographicMapCellType

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createType_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.asI (JR.arg jargs 1))
    let mut l_cost : JV := (JR.asI (JR.arg jargs 2))
    let mut l_types : JV := (<- JR.new "BasicArrayListS" #[(JV.int 1)])
    let _ := (<- JR.call l_types "add_1" #[l_type])
    return (<- JR.new "BasicTopViewGeographicMapCellType" #[l_name, l_types, l_cost])


def m_isType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    return (<- JR.call this "hasType_1" #[(<- JR.call l_type "getType_0" #[])])


def m_hasType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.asI (JR.arg jargs 0))
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "types")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (<- JR.eq (<- JR.aget (<- JR.getField this "types") l_index) l_type) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_getTypes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "types")


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringMaker : JV := (<- JR.new "StringMaker" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "types")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.call l_stringMaker "appendint_1" #[(<- JR.aget (<- JR.getField this "types") l_index)]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringMaker "toString_0" #[])


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_types : JV := (JR.arg jargs 1)
    let mut l_cost : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_size : JV := (JR.asI (<- JR.call l_types "size_0" #[]))
    let mut l_typeArray : JV := (<- JR.newArray "I" 1 #[l_size])
    let mut l_typeAsInteger : JV := JV.null
    let mut l_type : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_typeAsInteger := ((<- JR.call l_types "get_1" #[l_index]))
            l_type := (JR.asI (<- JR.call l_typeAsInteger "intValue_0" #[]))
            if JR.truth (<- JR.eq (<- JR.aget (<- JR.call (<- JR.callStatic "GeographicMapCellTypeFactory" "getInstance_0" #[]) "getGeographicMapCellTypeArray_0" #[]) l_type) JV.null) then
                let _ := (<- JR.new "RaceTrackGeographicMapCellType" #[l_name, l_type, l_cost, (JV.int 0)])
                pure ()
            else
                pure ()
            JR.aset l_typeArray l_index (JR.asI l_type)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField this "name" l_name
    JR.setField this "cost" (JR.asI l_cost)
    JR.setField this "types" l_typeArray
    pure this

initialize JR.registerClass {
    name := "BasicTopViewGeographicMapCellType",
    javaName := "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("name", JV.null), ("cost", (JV.int 0)), ("types", JV.null)],
    statics := #[],
    methods := #[
        ("createType_3", #["String", "int", "int"], true, m_createType_3), 
        ("isType_1", #["GeographicMapCellType"], false, m_isType_1), 
        ("hasType_1", #["int"], false, m_hasType_1), 
        ("getTypes_0", #[], false, m_getTypes_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_3", #["String", "BasicArrayList", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicTopViewGeographicMapCellType


