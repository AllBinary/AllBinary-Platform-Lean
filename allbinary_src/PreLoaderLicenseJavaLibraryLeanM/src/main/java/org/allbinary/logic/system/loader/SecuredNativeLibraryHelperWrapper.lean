-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.loader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SecuredNativeLibraryHelperWrapper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_unlock_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "securedNativeLibraryInterface") "unlock_1" #[(<- JR.call (<- JR.callStatic "AbKeys" "getInstance_0" #[]) "getKey_2" #[l_abeClientInformation, (<- JR.call (<- JR.getField this "securedNativeLibraryInterface") "getName_0" #[])])])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_securedNativeLibraryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "NativeLibraryHelperWrapper" this #[(<- JR.call l_securedNativeLibraryInterface "getLibraryName_0" #[])]
    let _ <- jfields this
    JR.setField this "securedNativeLibraryInterface" l_securedNativeLibraryInterface
    pure this

initialize JR.registerClass {
    name := "SecuredNativeLibraryHelperWrapper",
    javaName := "org.allbinary.logic.system.loader.SecuredNativeLibraryHelperWrapper",
    super := "NativeLibraryHelperWrapper",
    interfaces := #[],
    isInterface := false,
    fields := #[("securedNativeLibraryInterface", JV.null)],
    statics := #[],
    methods := #[
        ("unlock_1", #["AbeClientInformationInterface"], false, m_unlock_1), 
        ("jinit_1", #["SecuredNativeLibraryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SecuredNativeLibraryHelperWrapper


