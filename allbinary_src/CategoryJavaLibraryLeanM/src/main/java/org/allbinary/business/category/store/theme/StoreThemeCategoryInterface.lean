-- Generated Code Do Not Modify
-- package org.allbinary.business.category.store.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreThemeCategoryInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "StoreThemeCategoryInterface",
    javaName := "org.allbinary.business.category.store.theme.StoreThemeCategoryInterface",
    super := "Object",
    interfaces := #["CategoryInterface", "TableMappingInterface", "ValidationInterface", "CompositeTransformInfoInterface"],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreThemeCategoryInterface


