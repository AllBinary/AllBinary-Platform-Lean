-- Generated Code Do Not Modify
-- package org.allbinary.input.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputImageIOInterfaceFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageType : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_imageType (<- JR.getStatic "InputImageType" "CAPTURE")) then
        return (<- JR.new "CapturedImageInputOutput" #[])
    else
        if JR.truth (<- JR.eq l_imageType (<- JR.getStatic "InputImageType" "COMPARISON")) then
            return (<- JR.new "ComparisonImageInputOutput" #[])
        else
            if JR.truth (<- JR.eq l_imageType (<- JR.getStatic "InputImageType" "MOTION")) then
                return (<- JR.new "MotionRectanglesImageInputOutput" #[])
            else
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No ImageIOInterface for: ") (<- JR.call l_imageType "toString_0" #[]))])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputImageIOInterfaceFactory",
    javaName := "org.allbinary.input.media.image.InputImageIOInterfaceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["InputImageType"], true, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputImageIOInterfaceFactory


