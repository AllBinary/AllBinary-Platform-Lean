-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.loader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NativeLibraryClassLoader

def jfields (this : JV) : JM JV := do
    JR.setField this "message" (JV.str "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parent : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ClassLoader" this #[l_parent]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NativeLibraryClassLoader",
    javaName := "org.allbinary.logic.system.loader.NativeLibraryClassLoader",
    super := "ClassLoader",
    interfaces := #[],
    isInterface := false,
    fields := #[("message", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["ClassLoader"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NativeLibraryClassLoader


