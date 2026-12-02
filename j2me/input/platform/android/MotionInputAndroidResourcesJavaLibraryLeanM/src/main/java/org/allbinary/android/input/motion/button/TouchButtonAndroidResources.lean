-- Generated Code Do Not Modify
-- package org.allbinary.android.input.motion.button
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TouchButtonAndroidResources

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resourceUtil : JV := (<- JR.callStatic "ResourceUtil" "getInstance_0" #[])
    let mut l_androidResources : JV := (<- JR.callStatic "AndroidResources" "getInstance_0" #[])
    let mut l_RESOURCE_STRING_ARRAY : JV := (<- JR.arrayOf "L" #[(<- JR.callStatic "TouchButtonBlankResource" "getInstance_0" #[]), (<- JR.callStatic "TouchButtonGenericActionResource" "getInstance_0" #[]), (<- JR.callStatic "TouchButtonStartResource" "getInstance_0" #[]), (<- JR.callStatic "TouchButtonUpResource" "getInstance_0" #[]), (<- JR.callStatic "TouchButtonDownResource" "getInstance_0" #[]), (<- JR.callStatic "TouchButtonTurnLeftResource" "getInstance_0" #[]), (<- JR.callStatic "TouchButtonTurnRightResource" "getInstance_0" #[]), (<- JR.callStatic "TouchButtonStrafeLeftResource" "getInstance_0" #[]), (<- JR.callStatic "TouchButtonStrafeRightResource" "getInstance_0" #[])])
    let mut l_RESOURCE_ARRAY : JV := (<- JR.newArray "I" 1 #[(<- JR.alen l_RESOURCE_STRING_ARRAY)])
    if JR.truth (<- JR.eq (<- JR.getField (<- JR.callStatic "CommonButtons" "getInstance_0" #[]) "STANDARD_BUTTON_SIZE") (JV.int 128)) then
        JR.aset l_RESOURCE_ARRAY (JV.int 0) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_128_by_128"))
        JR.aset l_RESOURCE_ARRAY (JV.int 1) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_generic_action_128_by_128"))
        JR.aset l_RESOURCE_ARRAY (JV.int 2) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_start_128_by_128"))
        JR.aset l_RESOURCE_ARRAY (JV.int 3) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_up_arrow_128_by_128"))
        JR.aset l_RESOURCE_ARRAY (JV.int 4) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_down_arrow_128_by_128"))
        JR.aset l_RESOURCE_ARRAY (JV.int 5) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_turn_left_arrow_128_by_128"))
        JR.aset l_RESOURCE_ARRAY (JV.int 6) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_turn_right_arrow_128_by_128"))
        JR.aset l_RESOURCE_ARRAY (JV.int 7) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_strafe_left_arrow_128_by_128"))
        JR.aset l_RESOURCE_ARRAY (JV.int 8) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_strafe_right_arrow_128_by_128"))
        if JR.truth (<- JR.call (<- JR.call (<- JR.callStatic "OperatingSystemFactory" "getInstance_0" #[]) "getOperatingSystemInstance_0" #[]) "isOverScan_0" #[]) then
            let _ := (<- JR.call l_resourceUtil "addResource_2" #[(<- JR.getField (<- JR.aget l_RESOURCE_STRING_ARRAY (JV.int 2)) "HINT"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.getField (<- JR.getField l_androidResources "raw") "ouya_o")])])
            pure ()
        pure ()
    else
        JR.aset l_RESOURCE_ARRAY (JV.int 0) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_64_by_64"))
        JR.aset l_RESOURCE_ARRAY (JV.int 1) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_generic_action_64_by_64"))
        JR.aset l_RESOURCE_ARRAY (JV.int 2) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_start_64_by_64"))
        JR.aset l_RESOURCE_ARRAY (JV.int 3) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_up_arrow_64_by_64"))
        JR.aset l_RESOURCE_ARRAY (JV.int 4) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_down_arrow_64_by_64"))
        JR.aset l_RESOURCE_ARRAY (JV.int 5) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_turn_left_arrow_64_by_64"))
        JR.aset l_RESOURCE_ARRAY (JV.int 6) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_turn_right_arrow_64_by_64"))
        JR.aset l_RESOURCE_ARRAY (JV.int 7) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_strafe_left_arrow_64_by_64"))
        JR.aset l_RESOURCE_ARRAY (JV.int 8) (JR.asI (<- JR.getField (<- JR.getField l_androidResources "raw") "touch_button_strafe_right_arrow_64_by_64"))
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_RESOURCE_ARRAY))) then break
            let _ := (<- JR.call l_resourceUtil "addResource_2" #[(<- JR.getField (<- JR.aget l_RESOURCE_STRING_ARRAY l_index) "RESOURCE"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.aget l_RESOURCE_ARRAY l_index)])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Init" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TouchButtonAndroidResources",
    javaName := "org.allbinary.android.input.motion.button.TouchButtonAndroidResources",
    super := "Init",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TouchButtonAndroidResources


