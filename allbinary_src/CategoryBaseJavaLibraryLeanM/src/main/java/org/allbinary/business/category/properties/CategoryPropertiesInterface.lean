-- Generated Code Do Not Modify
-- package org.allbinary.business.category.properties
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryPropertiesInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "CategoryPropertiesInterface",
    javaName := "org.allbinary.business.category.properties.CategoryPropertiesInterface",
    super := "Object",
    interfaces := #["TableMappingInterface", "ValidationInterface"],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryPropertiesInterface


