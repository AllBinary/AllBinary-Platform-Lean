-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.email
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NewPasswordEmail

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "notifyStoreAdmin_0" #[])
    let _ := (<- JR.call this "notifyUser_0" #[])
    pure JV.null


def m_notifyStoreAdmin_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "notifyStoreAdmin"), this, (JV.str "notifyStoreAdmin")])
            pure ()
        let mut l_emailSubject : JV := (<- JR.concat (JV.str "New Password For User: ") (<- JR.call (<- JR.getField this "userInterface") "getUserName_0" #[]))
        let mut l_emailBody : JV := (<- JR.concat (JV.str "New Password: ") (<- JR.getField this "newPassword"))
        let mut l_basicEmailInfo : JV := (<- JR.new "AdminEmailInfo" #[l_emailSubject, l_emailBody])
        let mut l_emailInfo : JV := (<- JR.new "EmailInfo" #[l_basicEmailInfo])
        let mut l_adminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "AdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField this "abeClientInformation"), (<- JR.getStatic "UserEmailEventNameData" "NEWPASSWORD")])
        let _ := (<- JR.call l_adminUserEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "NEWPASSWORD"), l_emailInfo])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "emailAdmin"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_notifyUser_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Email User"), this, (JV.str "notifyUser()")])
            pure ()
        let mut l_subject : JV := (JV.str "New Password")
        let mut l_body : JV := (<- JR.concat (JV.str "New Password: ") (<- JR.getField this "newPassword"))
        let mut l_basicEmailInfo : JV := (<- JR.new "AdminEmailInfo" #[l_subject, l_body])
        let mut l_emailInfo : JV := (<- JR.new "EmailInfo" #[l_basicEmailInfo])
        let mut l_userEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "UserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getField this "abeClientInformation"), (<- JR.getStatic "UserEmailEventNameData" "NEWPASSWORD"), (<- JR.getField this "userInterface")])
        let _ := (<- JR.call l_userEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "NEWPASSWORD"), l_emailInfo])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "notifyUser"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_userInterface : JV := (JR.arg jargs 1)
    let mut l_newPassword : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "abeClientInformation" l_abeClientInformation
    JR.setField this "userInterface" l_userInterface
    JR.setField this "newPassword" l_newPassword
    pure this

initialize JR.registerClass {
    name := "NewPasswordEmail",
    javaName := "org.allbinary.logic.communication.smtp.email.NewPasswordEmail",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("abeClientInformation", JV.null), ("userInterface", JV.null), ("newPassword", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("notifyStoreAdmin_0", #[], false, m_notifyStoreAdmin_0), 
        ("notifyUser_0", #[], false, m_notifyUser_0), 
        ("jinit_3", #["AbeClientInformationInterface", "UserInterface", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NewPasswordEmail


