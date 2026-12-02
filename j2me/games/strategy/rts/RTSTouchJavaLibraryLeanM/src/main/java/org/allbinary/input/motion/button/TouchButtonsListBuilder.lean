-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.button
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TouchButtonsListBuilder

def jfields (this : JV) : JM JV := do
    JR.setField this "baseTouchInputList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "baseTouchInputList") "size_0" #[]))
    let mut l_baseTouchInput : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_baseTouchInput := (<- JR.call (<- JR.getField this "baseTouchInputList") "get_1" #[l_index])
            let _ := (<- JR.call l_list "addAllList_1" #[(<- JR.call l_baseTouchInput "getList_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_baseTouchInput : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "baseTouchInputList") "add_1" #[l_baseTouchInput])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseTouchInput" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TouchButtonsListBuilder",
    javaName := "org.allbinary.input.motion.button.TouchButtonsListBuilder",
    super := "BaseTouchInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("baseTouchInputList", JV.null)],
    statics := #[],
    methods := #[
        ("addList_1", #["BasicArrayList"], false, m_addList_1), 
        ("add_1", #["BaseTouchInput"], false, m_add_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TouchButtonsListBuilder


