-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SavedCaptureGenericProfileDataWorkerType

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SavedCaptureGenericProfileDataWorkerType" "SAVED_CAPTURE" (<- JR.new "SavedCaptureGenericProfileDataWorkerType" #[(<- JR.concat (JV.str "Saved ") (<- JR.call (<- JR.getStatic "InputImageType" "CAPTURE") "getName_0" #[])), (JV.str "c:\\share\\captures\\2\\"), (JV.int 100)])
    pure JV.null


def m_getPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "path")


def m_setPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    JR.setField this "path" l_path
    pure JV.null


def m_getLastFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "lastFrame"))


def m_setLastFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lastFrame : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "lastFrame" (JR.asI l_lastFrame)
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_lastFrame : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "GenericProfileDataWorkerType" this #[l_name]
    let _ <- jfields this
    let _ := (<- JR.call this "setPath_1" #[l_path])
    let _ := (<- JR.call this "setLastFrame_1" #[l_lastFrame])
    pure this

initialize JR.registerClass {
    name := "SavedCaptureGenericProfileDataWorkerType",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType",
    super := "GenericProfileDataWorkerType",
    interfaces := #[],
    isInterface := false,
    fields := #[("path", JV.null), ("lastFrame", (JV.int 0))],
    statics := #[("SAVED_CAPTURE", JV.null)],
    methods := #[
        ("getPath_0", #[], false, m_getPath_0), 
        ("setPath_1", #["String"], false, m_setPath_1), 
        ("getLastFrame_0", #[], false, m_getLastFrame_0), 
        ("setLastFrame_1", #["int"], false, m_setLastFrame_1), 
        ("jinit_3", #["String", "String", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SavedCaptureGenericProfileDataWorkerType


