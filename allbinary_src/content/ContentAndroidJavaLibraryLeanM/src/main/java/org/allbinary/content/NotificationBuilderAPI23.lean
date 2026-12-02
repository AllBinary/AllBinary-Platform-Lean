-- Generated Code Do Not Modify
-- package org.allbinary.content
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NotificationBuilderAPI23

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_build_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let mut l_command : JV := (JR.arg jargs 1)
    let mut l_message : JV := (JR.arg jargs 2)
    let mut l_integer : JV := (JR.arg jargs 3)
    let mut l_pendingIntent : JV := (JR.arg jargs 4)
    let mut l_notification : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "Notification_Builder" #[l_context]) "setSmallIcon_1" #[(<- JR.call l_integer "intValue_0" #[])]) "setTicker_1" #[l_message]) "setWhen_1" #[(<- JR.callStatic "System" "currentTimeMillis_0" #[])]) "setContentTitle_1" #[(<- JR.call l_command "getLabel_0" #[])]) "setContentText_1" #[l_message]) "setContentIntent_1" #[l_pendingIntent]) "build_0" #[])
    return l_notification


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "NotificationBuilder" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NotificationBuilderAPI23",
    javaName := "org.allbinary.content.NotificationBuilderAPI23",
    super := "NotificationBuilder",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("build_5", #["Context", "Command", "String", "Integer", "PendingIntent"], false, m_build_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NotificationBuilderAPI23


