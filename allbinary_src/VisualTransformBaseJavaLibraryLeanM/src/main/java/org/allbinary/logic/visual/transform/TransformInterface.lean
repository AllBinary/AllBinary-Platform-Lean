-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "TransformInterface",
    javaName := "org.allbinary.logic.visual.transform.TransformInterface",
    super := "Object",
    interfaces := #["DomDocumentMappingInterface", "CompositeTransformInfoInterface"],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInterface


