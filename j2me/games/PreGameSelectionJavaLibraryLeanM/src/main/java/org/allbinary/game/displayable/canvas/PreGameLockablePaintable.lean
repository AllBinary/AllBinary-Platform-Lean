-- Generated Code Do Not Modify
-- package org.allbinary.game.displayable.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PreGameLockablePaintable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_currentIndex : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (<- JR.cand (<- JR.call (<- JR.callStatic "LockedUtil" "getInstance_0" #[]) "isLocked_0" #[]) (do pure (<- JR.ge (<- JR.call (<- JR.call this "getPaintableForm_0" #[]) "getSelectedIndex_0" #[]) (<- JR.callInherited this "PreGameLockablePaintable" "getLockedIndex_0" #[])))) then
        let _ := (<- JR.call (<- JR.callInherited this "PreGameLockablePaintable" "getAnimation_0" #[]) "paintXY_3" #[l_graphics, (<- JR.sub (<- JR.call (<- JR.call this "getPaintableForm_0" #[]) "getDx_0" #[]) (<- JR.getField this "halfWidth")), (<- JR.add (<- JR.call (<- JR.call this "getPaintableForm_0" #[]) "getDy_0" #[]) (JV.int 34))])
        pure ()
    pure JV.null


def m_getPaintableForm_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "paintableForm")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paintableForm : JV := (JR.arg jargs 0)
    let mut l_lockedIndex : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "LockablePaintable" this #[l_lockedIndex]
    let _ <- jfields this
    JR.setField this "paintableForm" l_paintableForm
    JR.setField this "halfWidth" (JR.asI (<- JR.div (<- JR.call (<- JR.call (<- JR.callStatic "GameFeatureImageCacheFactory" "getInstance_0" #[]) "getWithKey_1" #[(<- JR.getField (<- JR.callStatic "LockedResources" "getInstance_0" #[]) "LOCKED_DEMO_GAME_FEATURE_RESOURCE")]) "getWidth_0" #[]) (JV.int 2)))
    pure this

initialize JR.registerClass {
    name := "PreGameLockablePaintable",
    javaName := "org.allbinary.game.displayable.canvas.PreGameLockablePaintable",
    super := "LockablePaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("halfWidth", (JV.int 0)), ("paintableForm", JV.null)],
    statics := #[],
    methods := #[
        ("paint_4", #["Graphics", "int", "int", "int"], false, m_paint_4), 
        ("getPaintableForm_0", #[], false, m_getPaintableForm_0), 
        ("jinit_2", #["ScrollCurrentSelectionForm", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PreGameLockablePaintable


