-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicTopViewGeographicMapCellTypeFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getStartType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.getField this "maxTileId") (JV.int 1)))


def m_getEndType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.getField this "maxTileId") (JV.int 2)))


def m_getEmptyType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.aget (<- JR.call (<- JR.getField this "FLOOR_CELL_TYPE") "getTypes_0" #[]) (JV.int 0)))


def m_isPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellType : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "FLOOR_CELL_TYPE") "isType_1" #[l_cellType]) then
        return (JV.bool true)
    return (JV.bool false)


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "key: WALL/BLOCK_CELL_TYPE: ")]) "append_1" #[(<- JR.call (<- JR.getField this "BLOCK_CELL_TYPE") "toString_0" #[])]) "append_1" #[(JV.str "key: FLOOR_CELL_TYPE: ")]) "append_1" #[(<- JR.call (<- JR.getField this "FLOOR_CELL_TYPE") "toString_0" #[])]) "append_1" #[(JV.str "key: OTHER_CELL_TYPE: ")]) "append_1" #[(<- JR.call (<- JR.getField this "OTHER_CELL_TYPE") "toString_0" #[])]) "append_1" #[(JV.str "key: OFF_MAP_CELL_TYPE: ")]) "append_1" #[(<- JR.call (<- JR.getField this "OFF_MAP_CELL_TYPE") "toString_0" #[])]) "append_1" #[(JV.str "key: DOOR_CELL_TYPE: ")]) "append_1" #[(<- JR.call (<- JR.getField this "DOOR_CELL_TYPE") "toString_0" #[])]) "append_1" #[(JV.str "key: STAIRS_DOWN_CELL_TYPE: ")]) "append_1" #[(<- JR.call (<- JR.getField this "STAIRS_DOWN_CELL_TYPE") "toString_0" #[])]) "append_1" #[(JV.str "key: STAIRS_UP_CELL_TYPE: ")]) "append_1" #[(<- JR.call (<- JR.getField this "STAIRS_UP_CELL_TYPE") "toString_0" #[])]) "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tileTypeToTileIdsMap : JV := (JR.arg jargs 0)
    let mut l_maxTileId : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "GeographicMapCellTypeFactory" this #[]
    let _ <- jfields this
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "BasicTopViewGeographicMapCellTypeFactory" "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
    JR.setField this "maxTileId" (JR.asI l_maxTileId)
    let mut l_basicTopViewGeographicMapStrings : JV := (<- JR.callStatic "BasicTopViewGeographicMapStrings" "getInstance_0" #[])
    let mut l_geographicMapCellTypeFactory : JV := (<- JR.callStatic "GeographicMapCellTypeFactory" "getInstance_0" #[])
    let mut l_geographicMapCellTypeArray : JV := (<- JR.call l_geographicMapCellTypeFactory "getGeographicMapCellTypeArray_0" #[])
    let mut l_type : JV := (JR.asI (JV.int 0))
    if JR.truth (<- JR.eq (<- JR.aget l_geographicMapCellTypeArray l_type) JV.null) then
        let _ := (<- JR.new "RaceTrackGeographicMapCellType" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "UNKNOWN"), l_type, (JV.int 999), (JV.int 0)])
        pure ()
    else
        pure ()
    let mut l_BLOCK_CELL_TYPE : JV := (<- JR.callStatic "BasicTopViewGeographicMapCellType" "createType_3" #[(<- JR.getField l_basicTopViewGeographicMapStrings "DEFAULT"), (JV.int 1), (JV.int 1)])
    let mut l_OFF_MAP_CELL_TYPE : JV := l_BLOCK_CELL_TYPE
    let mut l_FLOOR_CELL_TYPE : JV := l_BLOCK_CELL_TYPE
    let mut l_DOOR_CELL_TYPE : JV := l_BLOCK_CELL_TYPE
    let mut l_STAIRS_UP_CELL_TYPE : JV := l_BLOCK_CELL_TYPE
    let mut l_STAIRS_DOWN_CELL_TYPE : JV := l_BLOCK_CELL_TYPE
    let mut l_OTHER_CELL_TYPE : JV := l_BLOCK_CELL_TYPE
    let mut l_keyArray : JV := (<- JR.call (<- JR.callStatic "HashtableUtil" "getInstance_0" #[]) "getKeysAsArray_1" #[l_tileTypeToTileIdsMap])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    let mut l_idsWithTypeList : JV := JV.null
    let mut l_key : JV := JV.null
    let mut l_basicPlatormGeographicMapCellType : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_key := (<- JR.aget l_keyArray l_index)
            l_idsWithTypeList := (<- JR.call l_tileTypeToTileIdsMap "get_1" #[l_key])
            if JR.truth (<- JR.call l_key "equals_1" #[(<- JR.getField l_basicTopViewGeographicMapStrings "WALL")]) then
                l_basicPlatormGeographicMapCellType := (<- JR.new "BasicTopViewGeographicMapCellType" #[(<- JR.getField l_basicTopViewGeographicMapStrings "WALL"), l_idsWithTypeList, (JV.int 1000)])
                l_BLOCK_CELL_TYPE := l_basicPlatormGeographicMapCellType
                pure ()
            else
                if JR.truth (<- JR.call l_key "equals_1" #[(<- JR.getField l_basicTopViewGeographicMapStrings "OFF_MAP")]) then
                    l_basicPlatormGeographicMapCellType := (<- JR.new "BasicTopViewGeographicMapCellType" #[(<- JR.getField l_basicTopViewGeographicMapStrings "OFF_MAP"), l_idsWithTypeList, (JV.int 1001)])
                    l_OFF_MAP_CELL_TYPE := l_basicPlatormGeographicMapCellType
                    pure ()
                else
                    if JR.truth (<- JR.call l_key "equals_1" #[(<- JR.getField l_basicTopViewGeographicMapStrings "FLOOR")]) then
                        l_basicPlatormGeographicMapCellType := (<- JR.new "BasicTopViewGeographicMapCellType" #[(<- JR.getField l_basicTopViewGeographicMapStrings "FLOOR"), l_idsWithTypeList, (JV.int 1)])
                        l_FLOOR_CELL_TYPE := l_basicPlatormGeographicMapCellType
                        pure ()
                    else
                        if JR.truth (<- JR.call l_key "equals_1" #[(<- JR.getField l_basicTopViewGeographicMapStrings "DOOR")]) then
                            l_basicPlatormGeographicMapCellType := (<- JR.new "BasicTopViewGeographicMapCellType" #[(<- JR.getField l_basicTopViewGeographicMapStrings "DOOR"), l_idsWithTypeList, (JV.int 1)])
                            l_DOOR_CELL_TYPE := l_basicPlatormGeographicMapCellType
                            pure ()
                        else
                            if JR.truth (<- JR.call l_key "equals_1" #[(<- JR.getField l_basicTopViewGeographicMapStrings "STAIRS_UP")]) then
                                l_basicPlatormGeographicMapCellType := (<- JR.new "BasicTopViewGeographicMapCellType" #[(<- JR.getField l_basicTopViewGeographicMapStrings "STAIRS_UP"), l_idsWithTypeList, (JV.int 1)])
                                l_STAIRS_UP_CELL_TYPE := l_basicPlatormGeographicMapCellType
                                pure ()
                            else
                                if JR.truth (<- JR.call l_key "equals_1" #[(<- JR.getField l_basicTopViewGeographicMapStrings "STAIRS_DOWN")]) then
                                    l_basicPlatormGeographicMapCellType := (<- JR.new "BasicTopViewGeographicMapCellType" #[(<- JR.getField l_basicTopViewGeographicMapStrings "STAIRS_DOWN"), l_idsWithTypeList, (JV.int 1)])
                                    l_STAIRS_DOWN_CELL_TYPE := l_basicPlatormGeographicMapCellType
                                    pure ()
                                else
                                    if JR.truth (<- JR.call l_key "equals_1" #[(<- JR.getField l_basicTopViewGeographicMapStrings "OTHER")]) then
                                        l_basicPlatormGeographicMapCellType := (<- JR.new "BasicTopViewGeographicMapCellType" #[(<- JR.getField l_basicTopViewGeographicMapStrings "OTHER"), l_idsWithTypeList, (JV.int 1)])
                                        l_OTHER_CELL_TYPE := l_basicPlatormGeographicMapCellType
                                        pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField this "BLOCK_CELL_TYPE" l_BLOCK_CELL_TYPE
    JR.setField this "OFF_MAP_CELL_TYPE" l_OFF_MAP_CELL_TYPE
    JR.setField this "FLOOR_CELL_TYPE" l_FLOOR_CELL_TYPE
    JR.setField this "DOOR_CELL_TYPE" l_DOOR_CELL_TYPE
    JR.setField this "STAIRS_UP_CELL_TYPE" l_STAIRS_UP_CELL_TYPE
    JR.setField this "STAIRS_DOWN_CELL_TYPE" l_STAIRS_DOWN_CELL_TYPE
    JR.setField this "OTHER_CELL_TYPE" l_OTHER_CELL_TYPE
    l_type := (JR.asI (<- JR.sub (<- JR.getField this "maxTileId") (JV.int 1)))
    if JR.truth (<- JR.eq (<- JR.aget l_geographicMapCellTypeArray l_type) JV.null) then
        let _ := (<- JR.new "RaceTrackGeographicMapCellType" #[(<- JR.getField l_commonStrings "START"), l_type, (JV.int 1), (JV.int 0)])
        pure ()
    else
        pure ()
    l_type := (JR.asI (<- JR.sub (<- JR.getField this "maxTileId") (JV.int 2)))
    if JR.truth (<- JR.eq (<- JR.aget l_geographicMapCellTypeArray l_type) JV.null) then
        let _ := (<- JR.new "RaceTrackGeographicMapCellType" #[(<- JR.getField l_commonStrings "START"), l_type, (JV.int 1), (JV.int 0)])
        pure ()
    else
        pure ()
    pure this

initialize JR.registerClass {
    name := "BasicTopViewGeographicMapCellTypeFactory",
    javaName := "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory",
    super := "GeographicMapCellTypeFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("BLOCK_CELL_TYPE", JV.null), ("OFF_MAP_CELL_TYPE", JV.null), ("FLOOR_CELL_TYPE", JV.null), ("DOOR_CELL_TYPE", JV.null), ("STAIRS_UP_CELL_TYPE", JV.null), ("STAIRS_DOWN_CELL_TYPE", JV.null), ("OTHER_CELL_TYPE", JV.null), ("maxTileId", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getStartType_0", #[], false, m_getStartType_0), 
        ("getEndType_0", #[], false, m_getEndType_0), 
        ("getEmptyType_0", #[], false, m_getEmptyType_0), 
        ("isPath_1", #["GeographicMapCellType"], false, m_isPath_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["ABHashtable", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicTopViewGeographicMapCellTypeFactory


