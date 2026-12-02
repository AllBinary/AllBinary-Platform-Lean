-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TechRTSFormInput

def jfields (this : JV) : JM JV := do
    JR.setField this "EVENT" (<- JR.new "AllBinaryEventObject" #[this])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSFormInput" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    let mut l_geographicMapCompositeInterface : JV := l_allBinaryGameLayerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let _ := (<- JR.call (<- JR.getField this "noMoneyGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    pure JV.null


def m_processGameSpecific_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_item : JV := (JR.arg jargs 3)
    let mut l_itemIndex : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.callSuper "RTSFormInput" this "process_1" #[l_layerManager])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_stringMaker : JV := (<- JR.new "StringMaker" #[])
    let mut l_technologyRTSInterfaceImageItem : JV := l_item
    let mut l_rtsInterface : JV := (<- JR.call l_technologyRTSInterfaceImageItem "getRtsInterface_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "TechRTSFormInput" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(JV.str "isUpgradeable: ")]) "appendboolean_1" #[(<- JR.call l_rtsInterface "isUpgradeable_0" #[])]) "toString_0" #[]), this, (<- JR.getField l_commonStrings "PROCESS")])
    if JR.truth (<- JR.call l_rtsInterface "isUpgradeable_0" #[]) then
        let mut l_cost : JV := (JR.asI (<- JR.call l_rtsInterface "getUpgradeCost_0" #[]))
        let mut l_capital : JV := (<- JR.call l_rtsPlayerLayerInterface "getCapital_0" #[])
        let _ := (<- JR.call l_stringMaker "delete_2" #[(JV.int 0), (<- JR.call l_stringMaker "length_0" #[])])
        let _ := (<- JR.call (<- JR.getInherited this "TechRTSFormInput" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringMaker "appendint_1" #[l_cost]) "append_1" #[(JV.str "<=")]) "appendint_1" #[(<- JR.call l_capital "getTotalMoney_0" #[])]) "toString_0" #[]), this, (<- JR.getField l_commonStrings "PROCESS")])
        if JR.truth (<- JR.le l_cost (<- JR.call l_capital "getTotalMoney_0" #[])) then
            let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "BuildingSound" "getInstance_0" #[])])
            let _ := (<- JR.call l_capital "removeMoney_1" #[l_cost])
            let _ := (<- JR.call l_rtsInterface "upgrade_0" #[])
            let _ := (<- JR.call l_technologyRTSInterfaceImageItem "update_0" #[])
            let _ := (<- JR.call (<- JR.callStatic "TechEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "EVENT")])
            pure ()
        else
            let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
            if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "noMoneyGameNotificationEvent")])
                pure ()
            pure ()
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_groupInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "RTSFormInput" this #[l_groupInterface]
    let _ <- jfields this
    let mut l_basicColorFactory : JV := (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "noMoneyGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "NO_MONEY"), (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    pure this

initialize JR.registerClass {
    name := "TechRTSFormInput",
    javaName := "org.allbinary.game.input.form.TechRTSFormInput",
    super := "RTSFormInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("EVENT", JV.null), ("noMoneyGameNotificationEvent", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("processGameSpecific_5", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], false, m_processGameSpecific_5), 
        ("jinit_1", #["GroupArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TechRTSFormInput


