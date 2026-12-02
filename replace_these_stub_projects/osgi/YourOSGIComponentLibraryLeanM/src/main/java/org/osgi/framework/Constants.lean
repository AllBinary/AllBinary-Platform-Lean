-- Generated Code Do Not Modify
-- package org.osgi.framework
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Constants

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "Constants" "BUNDLE_SYMBOLICNAME" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null

initialize JR.registerClass {
    name := "Constants",
    javaName := "org.osgi.framework.Constants",
    super := "Object",
    interfaces := #[],
    isInterface := true,
    fields := #[],
    statics := #[("BUNDLE_SYMBOLICNAME", JV.null)],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Constants


