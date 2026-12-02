-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.platform
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicPlatormGeographicMapCellTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "enumerationUtil" (<- JR.callStatic "EnumerationUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getStartType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.getField this "maxTileId") (JV.int 1)))


def m_getEndType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.getField this "maxTileId") (JV.int 2)))


def m_getEmptyType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_isPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellType : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call l_cellType "getType_0" #[]) (JV.int 0)) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tileTypeToTileIdsMap : JV := (JR.arg jargs 0)
    let mut l_maxTileId : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "GeographicMapCellTypeFactory" this #[]
    let _ <- jfields this
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "BasicPlatormGeographicMapCellTypeFactory" "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField l_commonStrings "INIT")])
    JR.setField this "maxTileId" (JR.asI l_maxTileId)
    let _ := (<- JR.new "GeographicMapCellType" #[(JV.int 0), (JV.int 0)])
    let mut l_BLOCK_CELL_TYPE : JV := (<- JR.callStatic "BasicPlatormGeographicMapCellType" "createType_1" #[(JV.int 1)])
    let mut l_JUMP_THRU_CELL_TYPE : JV := l_BLOCK_CELL_TYPE
    let mut l_LADDER_CELL_TYPE : JV := l_BLOCK_CELL_TYPE
    let mut l_PLATFORM : JV := (JV.str "Platform")
    let mut l_JUMP_TRHU : JV := (JV.str "JumpThru")
    let mut l_LADDER : JV := (JV.str "Ladder")
    let mut l_enumeration : JV := (<- JR.call l_tileTypeToTileIdsMap "keys_0" #[])
    let mut l_idsWithTypeList : JV := JV.null
    let mut l_key : JV := JV.null
    let mut l_basicPlatormGeographicMapCellType : JV := JV.null
    repeat
        if !(JR.truth (<- JR.call (<- JR.getField this "enumerationUtil") "hasMoreElements_1" #[l_enumeration])) then break
        l_key := (<- JR.call (<- JR.getField this "enumerationUtil") "nextElement_1" #[l_enumeration])
        let _ := (<- JR.call (<- JR.getInherited this "BasicPlatormGeographicMapCellTypeFactory" "logUtil") "putF_3" #[l_key, this, (<- JR.getField l_commonStrings "INIT")])
        l_idsWithTypeList := (<- JR.call l_tileTypeToTileIdsMap "get_1" #[l_key])
        l_basicPlatormGeographicMapCellType := (<- JR.new "BasicPlatormGeographicMapCellType" #[l_idsWithTypeList])
        if JR.truth (<- JR.call l_key "equals_1" #[l_PLATFORM]) then
            l_BLOCK_CELL_TYPE := l_basicPlatormGeographicMapCellType
            pure ()
        if JR.truth (<- JR.call l_key "equals_1" #[l_JUMP_TRHU]) then
            l_JUMP_THRU_CELL_TYPE := l_basicPlatormGeographicMapCellType
            pure ()
        if JR.truth (<- JR.call l_key "equals_1" #[l_LADDER]) then
            l_LADDER_CELL_TYPE := l_basicPlatormGeographicMapCellType
            pure ()
        pure ()
    JR.setField this "BLOCK_CELL_TYPE" l_BLOCK_CELL_TYPE
    JR.setField this "JUMP_THRU_CELL_TYPE" l_JUMP_THRU_CELL_TYPE
    JR.setField this "LADDER_CELL_TYPE" l_LADDER_CELL_TYPE
    let _ := (<- JR.new "GeographicMapCellType" #[(<- JR.sub (<- JR.getField this "maxTileId") (JV.int 1)), (JV.int 0)])
    let _ := (<- JR.new "GeographicMapCellType" #[(<- JR.sub (<- JR.getField this "maxTileId") (JV.int 2)), (JV.int 0)])
    pure this

initialize JR.registerClass {
    name := "BasicPlatormGeographicMapCellTypeFactory",
    javaName := "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellTypeFactory",
    super := "GeographicMapCellTypeFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("enumerationUtil", JV.null), ("BLOCK_CELL_TYPE", JV.null), ("JUMP_THRU_CELL_TYPE", JV.null), ("LADDER_CELL_TYPE", JV.null), ("maxTileId", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getStartType_0", #[], false, m_getStartType_0), 
        ("getEndType_0", #[], false, m_getEndType_0), 
        ("getEmptyType_0", #[], false, m_getEmptyType_0), 
        ("isPath_1", #["GeographicMapCellType"], false, m_isPath_1), 
        ("jinit_2", #["ABHashtable", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicPlatormGeographicMapCellTypeFactory


