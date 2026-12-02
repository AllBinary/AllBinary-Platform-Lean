-- Generated Code Do Not Modify
-- package org.allbinary.content
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NotificationBuilder

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NotificationBuilder" "NULL_NOTIFICATION_BUILDER" (<- JR.new "NotificationBuilder" #[])
    pure JV.null


def m_build_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let mut l_command : JV := (JR.arg jargs 1)
    let mut l_message : JV := (JR.arg jargs 2)
    let mut l_integer : JV := (JR.arg jargs 3)
    let mut l_pendingIntent : JV := (JR.arg jargs 4)
    return (<- JR.getStatic "NullParcelable" "NULL_PARCELABLE")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NotificationBuilder",
    javaName := "org.allbinary.content.NotificationBuilder",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_NOTIFICATION_BUILDER", JV.null)],
    methods := #[
        ("build_5", #["Context", "Command", "String", "Integer", "PendingIntent"], false, m_build_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NotificationBuilder


