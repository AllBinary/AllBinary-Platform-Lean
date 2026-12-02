-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.button
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UpgradeDowngradeTouchButtonsBuilder

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getList_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "UpgradeDowngradeTouchButtonsBuilder" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "UpgradeDowngradeTouchButtonsBuilder" "commonStrings") "CONSTRUCTOR")])
        let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_touchButtonLocationHelper : JV := (<- JR.new "TouchButtonLocationHelper" #[])
        let mut l_cellPositionFactory : JV := (<- JR.callStatic "CellPositionFactory" "getInstance_0" #[])
        let mut l_basicTouchButtonCellPositionFactory : JV := (<- JR.new "BasicTouchButtonCellPositionFactory" #[])
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_TOP_LEFT") (<- JR.getField l_cellPositionFactory "NONE")) (do pure (<- JR.ne (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_TOP_RIGHT") (<- JR.getField l_cellPositionFactory "NONE")))) then
            let mut l_commonButtons : JV := (<- JR.callStatic "CommonButtons" "getInstance_0" #[])
            let mut l_UP : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField (<- JR.callStatic "BasicTouchInputFactory" "getInstance_0" #[]) "SPECIAL_BUTTON_TWO"), (<- JR.callStatic "TouchButtonUpgradeResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_TOP_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
            let mut l_DOWN : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField (<- JR.callStatic "BasicTouchInputFactory" "getInstance_0" #[]) "SPECIAL_BUTTON_ONE"), (<- JR.callStatic "TouchButtonDowngradeResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_TOP_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
            let _ := (<- JR.call l_list "add_1" #[l_UP])
            let _ := (<- JR.call l_list "add_1" #[l_DOWN])
            pure ()
        return l_list
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "UpgradeDowngradeTouchButtonsBuilder" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "UpgradeDowngradeTouchButtonsBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            return (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseTouchInput" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UpgradeDowngradeTouchButtonsBuilder",
    javaName := "org.allbinary.input.motion.button.UpgradeDowngradeTouchButtonsBuilder",
    super := "BaseTouchInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("getList_0", #[], false, m_getList_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UpgradeDowngradeTouchButtonsBuilder


