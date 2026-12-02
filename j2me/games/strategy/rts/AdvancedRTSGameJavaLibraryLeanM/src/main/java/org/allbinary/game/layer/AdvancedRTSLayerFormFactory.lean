-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvancedRTSLayerFormFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    return (<- JR.getField this "scrollSelectionForm")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_itemArrayFactoryInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "RTSLayerFormFactory" this #[]
    let _ <- jfields this
    let mut l_scrollSelectionForm : JV := (<- JR.callStatic "ScrollSelectionForm" "getNullScrollSelectionForm_0" #[])
    try
        let mut l_items : JV := (<- JR.call l_itemArrayFactoryInterface "getItems_0" #[])
        l_scrollSelectionForm := (<- JR.callStatic "RTSScrollSelectionFormFactory" "getInstance_2" #[l_label, l_items])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    JR.setField this "scrollSelectionForm" l_scrollSelectionForm
    pure this

initialize JR.registerClass {
    name := "AdvancedRTSLayerFormFactory",
    javaName := "org.allbinary.game.layer.AdvancedRTSLayerFormFactory",
    super := "RTSLayerFormFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("scrollSelectionForm", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_1", #["RTSLayer"], false, m_getInstance_1), 
        ("jinit_2", #["String", "ItemArraySingletonFactoryInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvancedRTSLayerFormFactory


