-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.platform
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicPlatormGeographicMapCellType

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.asI (JR.arg jargs 0))
    let mut l_types : JV := (<- JR.new "BasicArrayListS" #[(JV.int 1)])
    let _ := (<- JR.call l_types "add_1" #[(<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[l_type])])
    let mut l_basicPlatormGeographicMapCellType : JV := (<- JR.new "BasicPlatormGeographicMapCellType" #[l_types])
    return l_basicPlatormGeographicMapCellType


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


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_types : JV := (JR.arg jargs 0)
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
            let _ := (<- JR.new "GeographicMapCellType" #[l_type, (JV.int 0)])
            JR.aset l_typeArray l_index (JR.asI l_type)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField this "types" l_typeArray
    pure this

initialize JR.registerClass {
    name := "BasicPlatormGeographicMapCellType",
    javaName := "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("types", JV.null)],
    statics := #[],
    methods := #[
        ("createType_1", #["int"], true, m_createType_1), 
        ("isType_1", #["GeographicMapCellType"], false, m_isType_1), 
        ("hasType_1", #["int"], false, m_hasType_1), 
        ("jinit_1", #["BasicArrayList"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicPlatormGeographicMapCellType


