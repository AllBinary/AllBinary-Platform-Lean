-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileCaptureWorkerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfile : JV := (JR.arg jargs 0)
    let mut l_vector : JV := (<- JR.call l_genericProfile "getGenericProfileDataWorkerTypeVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_genericProfileDataWorkerType : JV := (<- JR.call l_vector "get_1" #[l_index])
            if JR.truth (<- JR.eq l_genericProfileDataWorkerType (<- JR.getStatic "GenericProfileDataWorkerType" "SCREEN_CAPTURE")) then
                return (<- JR.new "ScreenCaptureImagesWorker" #[])
            else
                if JR.truth (<- JR.eq l_genericProfileDataWorkerType (<- JR.getStatic "GenericProfileDataWorkerType" "SAVED_CAPTURE")) then
                    return (<- JR.new "SavedCaptureImagesWorker" #[l_genericProfileDataWorkerType])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (<- JR.new "Exception" #[(JV.str "No CaptureWorkerInterface specified in GenericProfile")])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileCaptureWorkerFactory",
    javaName := "org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["GenericProfile"], true, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileCaptureWorkerFactory


