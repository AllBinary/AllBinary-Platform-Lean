-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmailInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "EmailInterface",
    javaName := "org.allbinary.logic.communication.smtp.EmailInterface",
    super := "Object",
    interfaces := #["DomNodeInterface", "DomDocumentMappingInterface"],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmailInterface


