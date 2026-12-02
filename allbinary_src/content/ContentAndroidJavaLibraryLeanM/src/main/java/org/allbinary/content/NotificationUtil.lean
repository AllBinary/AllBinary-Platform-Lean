-- Generated Code Do Not Modify
-- package org.allbinary.content
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NotificationUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "notificationManager" (<- JR.call (<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getContext_0" #[]) "getSystemService_1" #[(<- JR.getStatic "Context" "NOTIFICATION_SERVICE")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NotificationUtil" "SINGLETON" (<- JR.new "NotificationUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "NotificationUtil" "SINGLETON")


def m_notify_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    let mut l_resource : JV := (JR.arg jargs 1)
    let mut l_message : JV := (JR.arg jargs 2)
    let mut l_context : JV := (<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getContext_0" #[])
    let mut l_intent : JV := (<- JR.call (<- JR.callStatic "CommandUriAction" "getInstance_0" #[]) "getIntent_1" #[l_command])
    let mut l_integer : JV := (<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getResourceId_1" #[l_resource])
    let mut l_FLAG_IMMUTABLE : JV := (JR.asI (<- JR.shl (JV.int 1) (JV.int 26)))
    let mut l_SDK_VERSION : JV := (JR.asI (<- JR.call (<- JR.callStatic "AndroidInfoFactory" "getInstance_0" #[]) "getVersion_0" #[]))
    let mut l_pendingIntent : JV := (<- JR.callStatic "PendingIntent" "getActivity_4" #[l_context, (JV.int 0), l_intent, (<- JR.cond (<- JR.gt l_SDK_VERSION (JV.int 22)) (do pure l_FLAG_IMMUTABLE) (do pure (JV.int 0)))])
    if JR.truth (<- JR.eq (<- JR.getField this "notificationBuilder") JV.null) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "NOT_IMPLEMENTED")])
        return JV.null
    let _ := (<- JR.call (<- JR.getField this "notificationBuilder") "build_5" #[l_context, l_command, l_message, l_integer, l_pendingIntent])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_SDK_VERSION : JV := (JR.asI (<- JR.call (<- JR.callStatic "AndroidInfoFactory" "getInstance_0" #[]) "getVersion_0" #[]))
    if JR.truth (<- JR.gt l_SDK_VERSION (JV.int 22)) then
        JR.setField this "notificationBuilder" (<- JR.new "NotificationBuilderAPI23" #[])
        pure ()
    else
        JR.setField this "notificationBuilder" (<- JR.getStatic "NotificationBuilder" "NULL_NOTIFICATION_BUILDER")
        pure ()
    pure this

initialize JR.registerClass {
    name := "NotificationUtil",
    javaName := "org.allbinary.content.NotificationUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("notificationManager", JV.null), ("notificationBuilder", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("notify_3", #["Command", "String", "String"], false, m_notify_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NotificationUtil


