-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEntityInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "UserEntityInterface",
    javaName := "org.allbinary.data.tables.user.UserEntityInterface",
    super := "Object",
    interfaces := #["BasicDataTableInterface"],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEntityInterface


