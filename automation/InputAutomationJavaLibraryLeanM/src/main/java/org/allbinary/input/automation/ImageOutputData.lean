-- Generated Code Do Not Modify
-- package org.allbinary.input.automation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageOutputData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageOutputData" "SAVE_PATH" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.callStatic "System" "getProperty_1" #[(JV.str "user.dir")])]) "appendchar_1" #[(<- JR.getField (<- JR.callStatic "FilePathData" "getInstance_0" #[]) "SEPARATORCHAR")]) "append_1" #[(JV.str "saves")]) "appendchar_1" #[(<- JR.getField (<- JR.callStatic "FilePathData" "getInstance_0" #[]) "SEPARATORCHAR")]) "toString_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageOutputData",
    javaName := "org.allbinary.input.automation.ImageOutputData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("SAVE_PATH", JV.null)],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageOutputData


