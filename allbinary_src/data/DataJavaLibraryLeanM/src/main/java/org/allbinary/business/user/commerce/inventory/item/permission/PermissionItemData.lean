-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item.permission
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PermissionItemData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PermissionItemData",
    javaName := "org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("WHO", (JV.str "PERMISSIONSITEM_WHO")), ("WHAT", (JV.str "PERMISSIONSITEM_WHAT")), ("TYPE", (JV.str "PERMISSIONSITEM_TYPE")), ("START_TIME", (JV.str "PERMISSIONSITEM_START_TIME")), ("END_TIME", (JV.str "PERMISSIONSITEM_END_TIME")), ("REMOTE_ADDR", (JV.str "PERMISSIONSITEM_REMOTE_ADDR"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PermissionItemData


