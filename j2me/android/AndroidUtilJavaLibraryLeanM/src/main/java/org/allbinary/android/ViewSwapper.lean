-- Generated Code Do Not Modify
-- package org.allbinary.android
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ViewSwapper

def jfields (this : JV) : JM JV := do
    JR.setField this "currentMainViewId" (JR.asI (JV.int (-1)))
    JR.setField this "mainViewArray" (<- JR.getStatic "ViewSwapper" "NULL_VIEW_ARRAY")
    JR.setField this "topViewArray" (<- JR.getStatic "ViewSwapper" "NULL_VIEW_ARRAY")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ViewSwapper" "NULL_VIEW_ARRAY" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null


def m_setMainViews_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_viewArray : JV := (JR.arg jargs 0)
    JR.setField this "mainViewArray" l_viewArray
    pure JV.null


def m_setTopViewArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_topViewArray : JV := (JR.arg jargs 0)
    JR.setField this "topViewArray" l_topViewArray
    pure JV.null


def m_setMainView_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_viewGroup : JV := (<- JR.call (<- JR.getField this "activity") "findViewById_1" #[(<- JR.getField this "rootViewId")])
    if JR.truth (<- JR.ne l_id (<- JR.getField this "currentMainViewId")) then
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.getField this "topViewArray")))) then break
                let _ := (<- JR.call l_viewGroup "removeView_1" #[(<- JR.aget (<- JR.getField this "topViewArray") l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.getField this "mainViewArray")))) then break
                if JR.truth (<- JR.ne l_id (<- JR.call (<- JR.aget (<- JR.getField this "mainViewArray") l_index) "getId_0" #[])) then
                    let _ := (<- JR.call l_viewGroup "removeView_1" #[(<- JR.aget (<- JR.getField this "mainViewArray") l_index)])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.getField this "mainViewArray")))) then break
                if JR.truth (<- JR.eq l_id (<- JR.call (<- JR.aget (<- JR.getField this "mainViewArray") l_index) "getId_0" #[])) then
                    let _ := (<- JR.call l_viewGroup "addView_1" #[(<- JR.aget (<- JR.getField this "mainViewArray") l_index)])
                    JR.setField this "currentMainViewId" (JR.asI l_id)
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.getField this "topViewArray")))) then break
                let _ := (<- JR.call l_viewGroup "addView_1" #[(<- JR.aget (<- JR.getField this "topViewArray") l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let mut l_rootViewId : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "activity" l_activity
    JR.setField this "rootViewId" (JR.asI l_rootViewId)
    pure this

initialize JR.registerClass {
    name := "ViewSwapper",
    javaName := "org.allbinary.android.ViewSwapper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("rootViewId", (JV.int 0)), ("activity", JV.null), ("currentMainViewId", (JV.int 0)), ("mainViewArray", JV.null), ("topViewArray", JV.null)],
    statics := #[("NULL_VIEW_ARRAY", JV.null)],
    methods := #[
        ("setMainViews_1", #["ViewArr"], false, m_setMainViews_1), 
        ("setTopViewArray_1", #["ViewArr"], false, m_setTopViewArray_1), 
        ("setMainView_1", #["int"], false, m_setMainView_1), 
        ("jinit_2", #["Activity", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ViewSwapper


