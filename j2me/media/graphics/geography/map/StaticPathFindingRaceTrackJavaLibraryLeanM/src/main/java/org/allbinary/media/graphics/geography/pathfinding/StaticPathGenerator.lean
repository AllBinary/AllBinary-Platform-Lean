-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StaticPathGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicArrayListUtil" (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPositionFactory : JV := (JR.arg jargs 0)
    let mut l_pathList : JV := (JR.arg jargs 1)
    let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_pathList "size_0" #[]))
    let mut l_basicGeographicMapCellPosition : JV := JV.null
    let mut l_geographicMapCellPosition : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_basicGeographicMapCellPosition := (<- JR.call l_pathList "get_1" #[l_index])
            l_geographicMapCellPosition := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.call l_basicGeographicMapCellPosition "getColumn_0" #[]), (<- JR.call l_basicGeographicMapCellPosition "getRow_0" #[])])
            let _ := (<- JR.call l_list "add_1" #[l_geographicMapCellPosition])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_list


def m_createList_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 1)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 2)
    let mut l_totalPaths : JV := (JR.asI (JR.arg jargs 3))
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_pathCacheFactory : JV := (<- JR.callStatic "PathCacheFactory" "getInstance_0" #[])
        let mut l_mapIdInteger : JV := (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "getDataId_0" #[])
        let mut l_list : JV := (<- JR.call l_pathCacheFactory "getOrCreate_1" #[l_mapIdInteger])
        if JR.truth (<- JR.eq l_list (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])) then
            l_list := (<- JR.new "BasicArrayListD" #[])
            let mut l_smallIntegerSingletonFactory : JV := (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
            let mut l_geographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
            let mut l_id : JV := (JR.asI (<- JR.add (<- JR.getField (<- JR.callStatic "J_org_allbinary_media_graphics_geography_map_PathData" "getInstance_0" #[]) "OFFSET") (<- JR.call l_mapIdInteger "intValue_0" #[])))
            let mut l_basicList : JV := (<- JR.call l_pathCacheFactory "getOrCreate_1" #[(<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[l_id])])
            let mut l_size : JV := (JR.asI (<- JR.call l_basicList "size_0" #[]))
            let mut l_pathList : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    l_pathList := (<- JR.call this "getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2" #[l_geographicMapCellPositionFactory, (<- JR.call l_basicList "get_1" #[l_index])])
                    let _ := (<- JR.call l_list "add_1" #[l_pathList])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            let _ := (<- JR.call l_pathCacheFactory "add_2" #[l_mapIdInteger, l_list])
            let _ := (<- JR.call l_pathCacheFactory "remove_1" #[(<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[l_id])])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Using Cached Path(s): ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_list])]) "toString_0" #[]), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
        return l_list
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
            return (<- JR.new "BasicArrayListD" #[])
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "Using Static Path Finding"), this, (<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "StaticPathGenerator",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator",
    super := "Object",
    interfaces := #["PathGeneratorInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicArrayListUtil", JV.null)],
    statics := #[],
    methods := #[
        ("init_2", #["Any", "int"], false, m_init_2), 
        ("getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2", #["BasicGeographicMapCellPositionFactory", "BasicArrayList"], false, m_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2), 
        ("createList_4", #["BasicGeographicMap", "GeographicMapCellHistory", "PathFindingInfo", "int"], false, m_createList_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StaticPathGenerator


