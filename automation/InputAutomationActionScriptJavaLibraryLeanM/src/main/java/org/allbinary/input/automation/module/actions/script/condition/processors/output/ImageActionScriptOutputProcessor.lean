-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageActionScriptOutputProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageActionScriptOutputInterface : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.concat (JV.str "Start - Processing at: ") (<- JR.call l_imageActionScriptOutputInterface "toString_0" #[])), (JV.str "ImageActionScriptOutputProcessor"), (<- JR.getField l_commonStrings "PROCESS")])
    let mut l_imageTypes : JV := (<- JR.call l_imageActionScriptOutputInterface "getImageTypes_0" #[])
    let mut l_vector : JV := (<- JR.call l_imageTypes "getVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_imageType : JV := (<- JR.call l_vector "get_1" #[l_index])
            let mut l_imageIOInterface : JV := (<- JR.callStatic "InputImageIOInterfaceFactory" "getInstance_1" #[l_imageType])
            let _ := (<- JR.call l_imageIOInterface "save_1" #[l_frame])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageActionScriptOutputProcessor",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("process_2", #["ImageActionScriptOutputInterface", "Long"], true, m_process_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageActionScriptOutputProcessor


