-- Generated Code Do Not Modify
-- package dynamic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NativeLibraryHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_load_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "System" "loadLibrary_1" #[(<- JR.getField this "library")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_library : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "library" l_library
    pure this

initialize JR.registerClass {
    name := "NativeLibraryHelper",
    javaName := "dynamic.NativeLibraryHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("library", JV.null)],
    statics := #[],
    methods := #[
        ("load_0", #[], false, m_load_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NativeLibraryHelper


