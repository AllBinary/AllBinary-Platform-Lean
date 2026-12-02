-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayerUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "groupCommonFactory" (<- JR.callStatic "GroupCommonFactory" "getInstance_0" #[])
    JR.setField this "MAX_RELOAD_TIME" (JR.asJ (<- JR.div (JR.toJ (<- JR.getStatic "Integer" "MAX_VALUE")) (JV.long 100000)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RTSLayerUtil" "instance" (<- JR.new "RTSLayerUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RTSLayerUtil" "instance")


def m_createWeaponProperties_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_weaponProperties : JV := (JR.arg jargs 0)
    let mut l_currentLevel : JV := (JR.asI (JR.arg jargs 1))
    let mut l_lastLevel : JV := (JR.asI (JR.arg jargs 2))
    let mut l_reloadTime : JV := (JR.asJ (<- JR.call l_weaponProperties "getReloadTime_0" #[]))
    if JR.truth (<- JR.gt l_lastLevel l_currentLevel) then
        l_reloadTime := (JR.asJ (<- JR.add l_reloadTime (JV.long 50)))
        pure ()
    else
        if JR.truth (<- JR.lt l_lastLevel l_currentLevel) then
            l_reloadTime := (JR.asJ (<- JR.sub l_reloadTime (JV.long 50)))
            pure ()
    let mut l_newWeaponProperties : JV := (<- JR.new "WeaponProperties" #[l_reloadTime, (<- JR.call l_weaponProperties "getTargetingTime_0" #[]), (<- JR.call (<- JR.call l_weaponProperties "getSpeed_0" #[]) "getUnscaled_0" #[]), (<- JR.mul (<- JR.div (<- JR.call l_weaponProperties "getDamage_0" #[]) l_lastLevel) l_currentLevel), (<- JR.call l_weaponProperties "getDissipation_0" #[])])
    return l_newWeaponProperties


def m_downgrade_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_rtsLayer "setLevel_1" #[(<- JR.sub (<- JR.call l_rtsLayer "getLevel_0" #[]) (JV.int 1))])
    let mut l_partInterfaceArray : JV := (<- JR.call l_rtsLayer "getPartInterfaceArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_partInterfaceArray))
    let mut l_partInterface : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI l_size)
        repeat
            let jtemp2 : JV := (JR.dec l_index)
            l_index := jtemp2
            
            if !(JR.truth (<- JR.ge jtemp2 (JV.int 0))) then break
            l_partInterface := (<- JR.aget l_partInterfaceArray l_index)
            let _ := (<- JR.call l_partInterface "setWeaponProperties_1" #[(<- JR.call this "createWeaponProperties_3" #[(<- JR.call l_partInterface "getWeaponProperties_0" #[]), (<- JR.call l_rtsLayer "getLevel_0" #[]), (<- JR.add (<- JR.call l_rtsLayer "getLevel_0" #[]) (JV.int 1))])])
            pure ()
        pure ()
    let _ := (<- JR.call l_rtsLayer "select_0" #[])
    pure JV.null


def m_upgrade_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_rtsLayer "setLevel_1" #[(<- JR.add (<- JR.call l_rtsLayer "getLevel_0" #[]) (JV.int 1))])
    let mut l_partInterfaceArray : JV := (<- JR.call l_rtsLayer "getPartInterfaceArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_partInterfaceArray))
    let mut l_partInterface : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI l_size)
        repeat
            let jtemp3 : JV := (JR.dec l_index)
            l_index := jtemp3
            
            if !(JR.truth (<- JR.ge jtemp3 (JV.int 0))) then break
            l_partInterface := (<- JR.aget l_partInterfaceArray l_index)
            let _ := (<- JR.call l_partInterface "setWeaponProperties_1" #[(<- JR.call this "createWeaponProperties_3" #[(<- JR.call l_partInterface "getWeaponProperties_0" #[]), (<- JR.call l_rtsLayer "getLevel_0" #[]), (<- JR.sub (<- JR.call l_rtsLayer "getLevel_0" #[]) (JV.int 1))])])
            pure ()
        pure ()
    let _ := (<- JR.call l_rtsLayer "select_0" #[])
    pure JV.null


def m_getCostExponential_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cost : JV := (JR.asJ (JR.arg jargs 0))
    return (JR.asJ ((<- JR.div ((<- JR.mul (<- JR.mul l_cost l_cost) l_cost)) ((<- JR.mul l_cost (JV.long 1000))))))


def m_getWeaponPropertiesCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_weaponProperties : JV := (JR.arg jargs 0)
    let mut l_cost : JV := (JR.asJ ((<- JR.add (JR.toJ (<- JR.add (<- JR.call l_weaponProperties "getDamage_0" #[]) (<- JR.call l_weaponProperties "getRange_0" #[]))) ((<- JR.shr ((<- JR.div (<- JR.getField this "MAX_RELOAD_TIME") (<- JR.call l_weaponProperties "getReloadTime_0" #[]))) (JV.int 1))))))
    l_cost := (JR.asJ (<- JR.call this "getCostExponential_1" #[l_cost]))
    return (JR.asI (JR.toI l_cost))


def m_getCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let mut l_total : JV := (JR.asI (JV.int 0))
    let mut l_partInterfaceArray : JV := (<- JR.call l_rtsLayer "getPartInterfaceArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_partInterfaceArray))
    let mut l_partInterface : JV := JV.null
    let mut l_weaponProperties : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub l_size (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            l_partInterface := (<- JR.aget l_partInterfaceArray l_index)
            l_weaponProperties := (<- JR.call l_partInterface "getWeaponProperties_0" #[])
            l_total := (JR.castLike l_total (<- JR.add l_total (<- JR.call this "getWeaponPropertiesCost_1" #[l_weaponProperties])))
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    return (JR.asI l_total)


def m_getDowngradeCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let mut l_partInterfaceArray : JV := (<- JR.call l_rtsLayer "getPartInterfaceArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_partInterfaceArray))
    let mut l_downgradeCost : JV := (JR.asI (JV.int 0))
    let mut l_partInterface : JV := JV.null
    let mut l_weaponProperties : JV := JV.null
    let mut l_downgradeWeaponCost : JV := (JR.asI (JV.int 0))
    let mut l_currentWeaponCost : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub l_size (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            l_partInterface := (<- JR.aget l_partInterfaceArray l_index)
            l_weaponProperties := (<- JR.call l_partInterface "getWeaponProperties_0" #[])
            l_downgradeWeaponCost := (JR.asI (<- JR.call this "getWeaponPropertiesCost_1" #[(<- JR.call this "createWeaponProperties_3" #[l_weaponProperties, (<- JR.sub (<- JR.call l_rtsLayer "getLevel_0" #[]) (JV.int 1)), (<- JR.call l_rtsLayer "getLevel_0" #[])])]))
            l_currentWeaponCost := (JR.asI (<- JR.call this "getWeaponPropertiesCost_1" #[l_weaponProperties]))
            l_downgradeCost := (JR.castLike l_downgradeCost (<- JR.add l_downgradeCost ((<- JR.sub l_currentWeaponCost l_downgradeWeaponCost))))
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    l_downgradeCost := (JR.asI (<- JR.div (<- JR.mul l_downgradeCost (JV.int 9)) (JV.int 10)))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Total Cost: ")]) "appendint_1" #[l_downgradeCost]) "toString_0" #[]), this, (JV.str "getDowngradeCost")])
    return (JR.asI l_downgradeCost)


def m_getUpgradeCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let mut l_upgradeCost : JV := (JR.asI (JV.int 0))
    let mut l_partInterfaceArray : JV := (<- JR.call l_rtsLayer "getPartInterfaceArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_partInterfaceArray))
    let mut l_partInterface : JV := JV.null
    let mut l_weaponProperties : JV := JV.null
    let mut l_upgradedWeaponCost : JV := (JR.asI (JV.int 0))
    let mut l_currentWeaponCost : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub l_size (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            l_partInterface := (<- JR.aget l_partInterfaceArray l_index)
            l_weaponProperties := (<- JR.call l_partInterface "getWeaponProperties_0" #[])
            l_upgradedWeaponCost := (JR.asI (<- JR.call this "getWeaponPropertiesCost_1" #[(<- JR.call this "createWeaponProperties_3" #[l_weaponProperties, (<- JR.add (<- JR.call l_rtsLayer "getLevel_0" #[]) (JV.int 1)), (<- JR.call l_rtsLayer "getLevel_0" #[])])]))
            l_currentWeaponCost := (JR.asI (<- JR.call this "getWeaponPropertiesCost_1" #[l_weaponProperties]))
            l_upgradeCost := (JR.castLike l_upgradeCost (<- JR.add l_upgradeCost ((<- JR.sub l_upgradedWeaponCost l_currentWeaponCost))))
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Total Cost: ")]) "appendint_1" #[l_upgradeCost]) "toString_0" #[]), this, (JV.str "getUpgradeCost")])
    return (JR.asI l_upgradeCost)


def m_destroyAndClear_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let mut l_rtsLayer : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            l_rtsLayer := (<- JR.call l_list "get_1" #[l_index])
            let _ := (<- JR.call l_rtsLayer "setDestroyed_1" #[(JV.bool true)])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_list "clear_0" #[])
    pure JV.null


def m_createFakeRTSLayerHashtable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_baseRaceTrackGeographicMap : JV := (JR.arg jargs 0)
    let mut l_hashtable : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    let mut l_layerManager : JV := (<- JR.new "FakeLayerManager" #[(<- JR.getStatic "GameInfo" "NONE")])
    let _ := (<- JR.call l_layerManager "setGeographicMapInterface_1" #[(<- JR.arrayOf "L" #[l_baseRaceTrackGeographicMap])])
    let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getStatic "AllBinaryGameLayerManager" "ID"), l_layerManager])
    let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "NAME"), (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "LEFT")])
    let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField (<- JR.getField this "groupCommonFactory") "ID"), (<- JR.getField (<- JR.callStatic "BasicGroupFactory" "getInstance_0" #[]) "NONE_ARRAY")])
    return l_hashtable


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSLayerUtil",
    javaName := "org.allbinary.game.layer.RTSLayerUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("groupCommonFactory", JV.null), ("MAX_RELOAD_TIME", (JV.long 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createWeaponProperties_3", #["WeaponProperties", "int", "int"], false, m_createWeaponProperties_3), 
        ("downgrade_1", #["RTSLayer"], false, m_downgrade_1), 
        ("upgrade_1", #["RTSLayer"], false, m_upgrade_1), 
        ("getCostExponential_1", #["long"], false, m_getCostExponential_1), 
        ("getWeaponPropertiesCost_1", #["WeaponProperties"], false, m_getWeaponPropertiesCost_1), 
        ("getCost_1", #["RTSLayer"], false, m_getCost_1), 
        ("getDowngradeCost_1", #["RTSLayer"], false, m_getDowngradeCost_1), 
        ("getUpgradeCost_1", #["RTSLayer"], false, m_getUpgradeCost_1), 
        ("destroyAndClear_1", #["BasicArrayList"], false, m_destroyAndClear_1), 
        ("createFakeRTSLayerHashtable_1", #["BaseRaceTrackGeographicMap"], false, m_createFakeRTSLayerHashtable_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayerUtil


