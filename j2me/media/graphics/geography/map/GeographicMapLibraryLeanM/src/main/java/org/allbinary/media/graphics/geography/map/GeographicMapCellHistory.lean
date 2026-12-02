-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellHistory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "booleanFactory" (<- JR.callStatic "BooleanFactory" "getInstance_0" #[])
    JR.setField this "MISSED_INFO" (JV.str "Missed")
    JR.setField this "animation" (<- JR.new "TextAnimation" #[(<- JR.getField this "MISSED_INFO"), (<- JR.callStatic "AnimationBehavior" "getInstance_0" #[])])
    JR.setField this "myFontProcessor" (<- JR.new "UpdateMyFontProcessor" #[this])
    JR.setField this "halfWidth" (JR.asI (JV.int 0))
    JR.setField this "fontHeight" (JR.asI (JV.int 0))
    JR.setField this "RED" (JR.asI (<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED") "intValue_0" #[]))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GeographicMapCellHistory" "NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setField this "fontHeight" (JR.asI (<- JR.call l_font "getHeight_0" #[]))
    JR.setField this "myFontProcessor" (<- JR.callStatic "MyFontProcessor" "getInstance_0" #[])
    pure JV.null


def m_getTotalVisited_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "totalVisited"))


def m_getTotalNotVisited_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.call this "getSize_0" #[]) (<- JR.getField this "totalVisited")))


def m_getSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "list") "size_0" #[]))


def m_trackAll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
    let _ := (<- JR.call (<- JR.getField this "list") "ensureCapacity_1" #[l_size])
    let _ := (<- JR.call (<- JR.getField this "visitedList") "ensureCapacity_1" #[l_size])
    let mut l_geographicMapCellPosition : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_geographicMapCellPosition := (<- JR.call l_list "get_1" #[l_index])
            let _ := (<- JR.call this "track_1" #[l_geographicMapCellPosition])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_track_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "list") "contains_1" #[l_geographicMapCellPosition])) then
        let _ := (<- JR.call (<- JR.getField this "list") "add_1" #[l_geographicMapCellPosition])
        let _ := (<- JR.call (<- JR.getField this "visitedList") "add_1" #[(<- JR.getField (<- JR.getField this "booleanFactory") "FALSE")])
        pure ()
    pure JV.null


def m_getTracked_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "list")


def m_getVisited_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "visitedList")


def m_getAfterIfNotLast_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_localList : JV := (<- JR.getField this "list")
    let mut l_index : JV := (JR.asI (<- JR.call l_localList "indexOf_1" #[l_geographicMapCellPosition]))
    if JR.truth (<- JR.gt (<- JR.call l_localList "size_0" #[]) (<- JR.add l_index (JV.int 1))) then
        return (<- JR.call l_localList "get_1" #[(<- JR.add l_index (JV.int 1))])
    return l_geographicMapCellPosition


def m_getFirstUnvisited_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_localList : JV := (<- JR.getField this "list")
    let mut l_localVisitedList : JV := (<- JR.getField this "visitedList")
    let mut l_size : JV := (JR.asI (<- JR.call l_localVisitedList "size_0" #[]))
    let mut l_value : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_value := (<- JR.call (<- JR.getField this "visitedList") "get_1" #[l_index])
            if JR.truth (<- JR.eq l_value (<- JR.getField (<- JR.getField this "booleanFactory") "FALSE")) then
                return (<- JR.call l_localList "get_1" #[l_index])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_localList "get_1" #[(JV.int 0)])


def m_getFirstUnvisitedIndex_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_localVisitedList : JV := (<- JR.getField this "visitedList")
    let mut l_size : JV := (JR.asI (<- JR.call l_localVisitedList "size_0" #[]))
    let mut l_value : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_value := (<- JR.call (<- JR.getField this "visitedList") "get_1" #[l_index])
            if JR.truth (<- JR.eq l_value (<- JR.getField (<- JR.getField this "booleanFactory") "FALSE")) then
                return (JR.asI l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JR.asI (JV.int 0))


def m_getInPathButNotTracked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathList : JV := (JR.arg jargs 0)
    let mut l_inPathButNotTrackedList : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_localList : JV := (<- JR.getField this "list")
    let mut l_size : JV := (JR.asI (<- JR.call l_pathList "size_0" #[]))
    let mut l_geographicMapCellPosition : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_geographicMapCellPosition := (<- JR.call l_pathList "get_1" #[l_index])
            if JR.truth (JR.not (<- JR.call l_localList "contains_1" #[l_geographicMapCellPosition])) then
                let _ := (<- JR.call l_inPathButNotTrackedList "add_1" #[l_geographicMapCellPosition])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_inPathButNotTrackedList


def m_isVisited_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "list") "indexOf_1" #[l_geographicMapCellPosition]))
    if JR.truth (<- JR.ne l_index (JV.int (-1))) then
        let mut l_value : JV := (<- JR.call (<- JR.getField this "visitedList") "get_1" #[l_index])
        if JR.truth (<- JR.eq l_value (<- JR.getField (<- JR.getField this "booleanFactory") "TRUE")) then
            return (JV.bool true)
        pure ()
    else
        pure ()
    return (JV.bool false)


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "list") "indexOf_1" #[l_geographicMapCellPosition]))
    let mut l_value : JV := JV.null
    if JR.truth (<- JR.ne l_index (JV.int (-1))) then
        l_value := (<- JR.call (<- JR.getField this "visitedList") "get_1" #[l_index])
        let mut l_TRUE : JV := (<- JR.getField (<- JR.getField this "booleanFactory") "TRUE")
        if JR.truth (<- JR.ne l_value l_TRUE) then
            let _ := (<- JR.call (<- JR.getField this "visitedList") "set_2" #[l_index, l_TRUE])
            JR.setField this "totalVisited" (JR.inc (<- JR.getField this "totalVisited"))
            return (JV.bool true)
        pure ()
    else
        pure ()
    return (JV.bool false)


def m_isAllVisited_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "totalVisited") (<- JR.sub (<- JR.call this "getSize_0" #[]) (JV.int 1))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isAllVisited2_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "totalVisited") (<- JR.call this "getSize_0" #[])) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isPortionVisited_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicDecimal : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.call this "getSize_0" #[]))
    let mut l_numberRequired : JV := (JR.asI (<- JR.div ((<- JR.shl l_size (<- JR.call l_basicDecimal "getScaledFactor_0" #[]))) (JR.toI (<- JR.call l_basicDecimal "getUnscaled_0" #[]))))
    let mut l_numberNotVisited : JV := (JR.asI (<- JR.sub (<- JR.sub (<- JR.call this "getSize_0" #[]) (JV.int 1)) (<- JR.getField this "totalVisited")))
    if JR.truth (<- JR.gt (<- JR.sub l_size l_numberNotVisited) l_numberRequired) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_localVisitedList : JV := (<- JR.getField this "visitedList")
    let mut l_localFalseBoolean : JV := (<- JR.getField (<- JR.getField this "booleanFactory") "FALSE")
    let mut l_size : JV := (JR.asI (<- JR.call l_localVisitedList "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub l_size (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let _ := (<- JR.call l_localVisitedList "set_2" #[l_index, l_localFalseBoolean])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    JR.setField this "totalVisited" (JR.asI (JV.int 0))
    pure JV.null


def m_paintNotVisitedRelativeToPoint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_tiledLayer : JV := (JR.arg jargs 1)
    let mut l_point : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.call l_tiledLayer "getXP_0" #[])))
    let mut l_y : JV := (JR.asI (<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.call l_tiledLayer "getYP_0" #[])))
    if JR.truth (<- JR.eq (<- JR.getField this "halfWidth") (JV.int 0)) then
        JR.setField this "halfWidth" (JR.asI ((<- JR.shr (<- JR.call (<- JR.call l_graphics "getFont_0" #[]) "stringWidth_1" #[(<- JR.getField this "MISSED_INFO")]) (JV.int 1))))
        pure ()
    let mut l_height : JV := (JR.asI (<- JR.mul (JV.int 2) (<- JR.getField this "fontHeight")))
    let _ := (<- JR.call (<- JR.getField this "animation") "paintXY_3" #[l_graphics, (<- JR.add l_x (<- JR.getField this "halfWidth")), (<- JR.add l_y (l_height))])
    pure JV.null


def m_paintNotVisited_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterface : JV := (JR.arg jargs 1)
    try
        let _ := (<- JR.call (<- JR.getField this "myFontProcessor") "process_1" #[l_graphics])
        let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.getField this "RED")])
        let mut l_localVisitedList : JV := (<- JR.getField this "visitedList")
        let mut l_size : JV := (JR.asI (<- JR.call l_localVisitedList "size_0" #[]))
        let mut l_geographicMapCellPosition : JV := JV.null
        let mut l_isCellVisitedBoolean : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI l_size)
            repeat
                let jtemp3 : JV := (JR.dec l_index)
                l_index := jtemp3
                
                if !(JR.truth (<- JR.ge jtemp3 (JV.int 0))) then break
                l_geographicMapCellPosition := (<- JR.call (<- JR.getField this "list") "get_1" #[l_index])
                l_isCellVisitedBoolean := (<- JR.call l_localVisitedList "get_1" #[l_index])
                if JR.truth (JR.not (<- JR.call l_isCellVisitedBoolean "booleanValue_0" #[])) then
                    let _ := (<- JR.call this "paintNotVisitedRelativeToPoint_3" #[l_graphics, (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]), (<- JR.call l_geographicMapCellPosition "getPoint_0" #[])])
                    pure ()
                pure ()
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "paintNotVisited"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "list") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "visitedList") "clear_0" #[])
    JR.setField this "totalVisited" (JR.asI (JV.int 0))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "list" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "visitedList" (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellHistory",
    javaName := "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory",
    super := "Object",
    interfaces := #["UpdateMyFontInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("booleanFactory", JV.null), ("list", JV.null), ("visitedList", JV.null), ("MISSED_INFO", JV.null), ("animation", JV.null), ("myFontProcessor", JV.null), ("totalVisited", (JV.int 0)), ("halfWidth", (JV.int 0)), ("fontHeight", (JV.int 0)), ("RED", (JV.int 0))],
    statics := #[("NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY", JV.null)],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("getTotalVisited_0", #[], false, m_getTotalVisited_0), 
        ("getTotalNotVisited_0", #[], false, m_getTotalNotVisited_0), 
        ("getSize_0", #[], false, m_getSize_0), 
        ("trackAll_1", #["BasicArrayList"], false, m_trackAll_1), 
        ("track_1", #["GeographicMapCellPosition"], false, m_track_1), 
        ("getTracked_0", #[], false, m_getTracked_0), 
        ("getVisited_0", #[], false, m_getVisited_0), 
        ("getAfterIfNotLast_1", #["GeographicMapCellPosition"], false, m_getAfterIfNotLast_1), 
        ("getFirstUnvisited_0", #[], false, m_getFirstUnvisited_0), 
        ("getFirstUnvisitedIndex_0", #[], false, m_getFirstUnvisitedIndex_0), 
        ("getInPathButNotTracked_1", #["BasicArrayList"], false, m_getInPathButNotTracked_1), 
        ("isVisited_1", #["GeographicMapCellPosition"], false, m_isVisited_1), 
        ("visit_1", #["GeographicMapCellPosition"], false, m_visit_1), 
        ("isAllVisited_0", #[], false, m_isAllVisited_0), 
        ("isAllVisited2_0", #[], false, m_isAllVisited2_0), 
        ("isPortionVisited_1", #["BasicDecimal"], false, m_isPortionVisited_1), 
        ("reset_0", #[], false, m_reset_0), 
        ("paintNotVisitedRelativeToPoint_3", #["Graphics", "AllBinaryTiledLayer", "GPoint"], false, m_paintNotVisitedRelativeToPoint_3), 
        ("paintNotVisited_2", #["Graphics", "BasicGeographicMap"], false, m_paintNotVisited_2), 
        ("init_0", #[], false, m_init_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellHistory


