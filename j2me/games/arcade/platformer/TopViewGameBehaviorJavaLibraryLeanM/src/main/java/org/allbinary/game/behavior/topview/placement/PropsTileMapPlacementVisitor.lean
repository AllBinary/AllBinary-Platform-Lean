-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview.placement
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PropsTileMapPlacementVisitor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "randomFactory" (<- JR.callStatic "MyRandomFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lastMap : JV := (JR.arg jargs 0)
    let mut l_mapData : JV := (JR.arg jargs 1)
    let mut l_layerIndex : JV := (JR.asI (JV.int 0))
    let mut l_tileLayer : JV := ((<- JR.call l_lastMap "getLayer_1" #[l_layerIndex]))
    let mut l_mapArray : JV := (<- JR.call l_tileLayer "getMapArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_mapData))
    let mut l_size2 : JV := (JR.asI (<- JR.alen (<- JR.aget l_mapData (JV.int 0))))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 l_size2)) then break
                    if JR.truth (<- JR.eq (<- JR.aget (<- JR.aget l_mapArray l_index) l_index2) (JV.int 14)) then
                        pure ()
                    else
                        let _ := (<- JR.call this "visit2_4" #[l_mapArray, l_mapData, l_index, l_index2])
                        pure ()
                    if JR.truth (<- JR.eq (<- JR.rem l_index (JV.int 7)) (JV.int 0)) then
                        if JR.truth (<- JR.eq (<- JR.aget (<- JR.aget l_mapArray l_index) l_index2) (JV.int 19)) then
                            let mut l_randomInt : JV := (JR.asI (<- JR.call (<- JR.getField this "randomFactory") "getAbsoluteNextIntAllowZero_1" #[(JV.int 3)]))
                            if JR.truth (<- JR.eq l_randomInt (JV.int 0)) then
                                JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 1)
                                pure ()
                            else
                                if JR.truth (<- JR.eq l_randomInt (JV.int 1)) then
                                    JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 81)
                                    pure ()
                                else
                                    if JR.truth (<- JR.eq l_randomInt (JV.int 2)) then
                                        JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 97)
                                        pure ()
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.aget (<- JR.aget l_mapArray l_index) l_index2) (JV.int 17)) then
                                let mut l_randomInt : JV := (JR.asI (<- JR.call (<- JR.getField this "randomFactory") "getAbsoluteNextIntAllowZero_1" #[(JV.int 3)]))
                                if JR.truth (<- JR.eq l_randomInt (JV.int 0)) then
                                    JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 17)
                                    pure ()
                                else
                                    if JR.truth (<- JR.eq l_randomInt (JV.int 1)) then
                                        JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 81)
                                        pure ()
                                    else
                                        if JR.truth (<- JR.eq l_randomInt (JV.int 2)) then
                                            JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 97)
                                            pure ()
                                pure ()
                        pure ()
                    if JR.truth (<- JR.eq (<- JR.rem l_index2 (JV.int 7)) (JV.int 0)) then
                        if JR.truth (<- JR.eq (<- JR.aget (<- JR.aget l_mapArray l_index) l_index2) (JV.int 34)) then
                            let mut l_randomInt : JV := (JR.asI (<- JR.call (<- JR.getField this "randomFactory") "getAbsoluteNextIntAllowZero_1" #[(JV.int 4)]))
                            if JR.truth (<- JR.eq l_randomInt (JV.int 0)) then
                                JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 33)
                                pure ()
                            else
                                if JR.truth (<- JR.eq l_randomInt (JV.int 1)) then
                                    JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 65)
                                    pure ()
                                else
                                    if JR.truth (<- JR.eq l_randomInt (JV.int 2)) then
                                        JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 81)
                                        pure ()
                                    else
                                        if JR.truth (<- JR.eq l_randomInt (JV.int 3)) then
                                            JR.aset (<- JR.aget l_mapData l_index) l_index2 (JV.int 97)
                                            pure ()
                            pure ()
                        pure ()
                    l_index2 := (JR.inc l_index2)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_visit2_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mapArray : JV := (JR.arg jargs 0)
    let mut l_mapData : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let mut l_index2 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_countX : JV := (JR.asI (JV.int 0))
    let mut l_countY : JV := (JR.asI (JV.int 0))
    let mut l_index3 : JV := (JR.asI (<- JR.sub l_index (JV.int 1)))
    if true then
        let mut l_index4 : JV := (JR.asI (<- JR.sub l_index2 (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.gt l_index4 (JV.int 0))) then break
            l_index3 := (JR.dec l_index3)
            if JR.truth (<- JR.cor (<- JR.lt l_index3 (JV.int 0)) (do pure (<- JR.lt l_index4 (JV.int 0)))) then
                return JV.null
            if JR.truth (<- JR.cor (<- JR.ne (<- JR.aget (<- JR.aget l_mapArray l_index3) l_index4) (JV.int 14)) (do pure (<- JR.ne (<- JR.aget (<- JR.aget l_mapData l_index3) l_index4) (JV.int 0)))) then
                if JR.truth (<- JR.cand (<- JR.gt l_countX (JV.int 10)) (do pure (<- JR.gt l_countY (JV.int 10)))) then
                    if true then
                        let mut l_index5 : JV := (JR.asI (<- JR.add l_index3 (JV.int 1)))
                        repeat
                            if !(JR.truth (<- JR.lt l_index5 (<- JR.sub l_index (JV.int 1)))) then break
                            if true then
                                let mut l_index6 : JV := (JR.asI (<- JR.add l_index4 (JV.int 1)))
                                repeat
                                    if !(JR.truth (<- JR.lt l_index6 (<- JR.sub l_index2 (JV.int 1)))) then break
                                    if JR.truth (<- JR.cor (<- JR.ne (<- JR.aget (<- JR.aget l_mapArray l_index5) l_index6) (JV.int 14)) (do pure (<- JR.ne (<- JR.aget (<- JR.aget l_mapData l_index5) l_index6) (JV.int 0)))) then
                                        return JV.null
                                    l_index6 := (JR.inc l_index6)
                                    pure ()
                                pure ()
                            l_index5 := (JR.inc l_index5)
                            pure ()
                        pure ()
                    let mut l_x : JV := (JR.asI (<- JR.sub l_index ((<- JR.div l_countX (JV.int 2)))))
                    let mut l_y : JV := (JR.asI (<- JR.sub l_index2 ((<- JR.div l_countY (JV.int 2)))))
                    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (JV.int 0)) (do pure (<- JR.ge l_y (JV.int 0)))) (do pure (<- JR.lt l_x (<- JR.alen l_mapData)))) (do pure (<- JR.lt l_y (<- JR.alen (<- JR.aget l_mapData (JV.int 0)))))) then
                        pure ()
                    pure ()
                return JV.null
            l_countY := (JR.inc l_countY)
            l_countX := (JR.inc l_countX)
            l_index4 := (JR.dec l_index4)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TileMapPlacementVisitor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PropsTileMapPlacementVisitor",
    javaName := "org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor",
    super := "TileMapPlacementVisitor",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("randomFactory", JV.null)],
    statics := #[],
    methods := #[
        ("visit_2", #["TiledMap", "intArrArr"], false, m_visit_2), 
        ("visit2_4", #["intArrArr", "intArrArr", "int", "int"], false, m_visit2_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PropsTileMapPlacementVisitor


