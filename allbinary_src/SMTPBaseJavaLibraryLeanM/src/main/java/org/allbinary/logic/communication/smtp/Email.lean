-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Email

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_from : JV := (JR.arg jargs 0)
    let mut l_to : JV := (JR.arg jargs 1)
    let mut l_subject : JV := (JR.arg jargs 2)
    let mut l_server : JV := (JR.arg jargs 3)
    let mut l_textBody : JV := (JR.arg jargs 4)
    let mut l_htmlAttachment : JV := (JR.arg jargs 5)
    let mut l_contentBase : JV := (JR.arg jargs 6)
    try
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        let mut l_mimeBodyParts : JV := (<- JR.newArray "L" 1 #[(<- JR.cond (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_htmlAttachment])) (do pure (JV.int 2)) (do pure (JV.int 1)))])
        JR.aset l_mimeBodyParts (JV.int 0) (<- JR.new "MimeBodyPart" #[])
        let _ := (<- JR.call (<- JR.aget l_mimeBodyParts (JV.int 0)) "setText_1" #[l_textBody])
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_htmlAttachment])) then
            let mut l_internetHeaders : JV := (<- JR.new "InternetHeaders" #[])
            let _ := (<- JR.call l_internetHeaders "addHeader_2" #[(JV.str "Content-Type"), (JV.str "text/html")])
            if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_contentBase])) then
                let _ := (<- JR.call l_internetHeaders "addHeader_2" #[(JV.str "Content-Base"), l_contentBase])
                pure ()
            JR.aset l_mimeBodyParts (JV.int 1) (<- JR.new "MimeBodyPart" #[l_internetHeaders, (<- JR.call l_htmlAttachment "getBytes_0" #[])])
            pure ()
        let _ := (<- JR.call this "init_8" #[l_server, JV.null, (<- JR.arrayOf "L" #[(<- JR.new "InternetAddress" #[l_from])]), (<- JR.arrayOf "L" #[(<- JR.new "InternetAddress" #[l_to])]), JV.null, JV.null, l_subject, l_mimeBodyParts])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "emailConstructor"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_init_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_server : JV := (JR.arg jargs 0)
    let mut l_authenticator : JV := (JR.arg jargs 1)
    let mut l_addresses_from : JV := (JR.arg jargs 2)
    let mut l_addresses_to : JV := (JR.arg jargs 3)
    let mut l_addresses_cc : JV := (JR.arg jargs 4)
    let mut l_addresses_bcc : JV := (JR.arg jargs 5)
    let mut l_subject : JV := (JR.arg jargs 6)
    let mut l_mimeBodyParts : JV := (JR.arg jargs 7)
    JR.setField this "properties" (<- JR.new "Properties" #[])
    let _ := (<- JR.call (<- JR.getField this "properties") "put_2" #[(<- JR.getStatic "Email" "SMTP_HOST"), l_server])
    try
        let mut l_hostName : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_hostName]) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Unable to get HostName so using fake"), this, (JV.str "init()")])
                pure ()
            let _ := (<- JR.call (<- JR.getField this "properties") "put_2" #[(<- JR.getStatic "Email" "SMTP_LOCAL_HOST"), (JV.str "FakeHostName")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Continuing on Exception: Unable to get HostName"), this, (JV.str "init()"), l_e])
                pure ()
            let _ := (<- JR.call (<- JR.getField this "properties") "put_2" #[(<- JR.getStatic "Email" "SMTP_LOCAL_HOST"), (JV.str "FakeHostName")])
            pure ()
        else
            throw jex1
    if JR.truth (<- JR.getField this "isDebug") then
        let _ := (<- JR.call (<- JR.getField this "properties") "put_2" #[(<- JR.getStatic "Email" "DEBUG"), (JV.str "true")])
        pure ()
    let mut l_session : JV := (<- JR.callStatic "Session" "getInstance_2" #[(<- JR.getField this "properties"), l_authenticator])
    if JR.truth (<- JR.getField this "isDebug") then
        let _ := (<- JR.call l_session "setDebug_1" #[(JV.bool true)])
        JR.setField this "bs" (<- JR.new "ByteArrayOutputStream" #[])
        let mut l_printStream : JV := (<- JR.new "PrintStream" #[(<- JR.getField this "bs")])
        let _ := (<- JR.call l_session "setDebugOut_1" #[l_printStream])
        pure ()
    JR.setField this "msg" (<- JR.new "MimeMessage" #[l_session])
    let _ := (<- JR.call (<- JR.getField this "msg") "addFrom_1" #[l_addresses_from])
    let _ := (<- JR.call (<- JR.getField this "msg") "setRecipients_2" #[(<- JR.getField (<- JR.getStatic "Message" "RecipientType") "TO"), l_addresses_to])
    let _ := (<- JR.call (<- JR.getField this "msg") "setRecipients_2" #[(<- JR.getField (<- JR.getStatic "Message" "RecipientType") "CC"), l_addresses_cc])
    let _ := (<- JR.call (<- JR.getField this "msg") "setRecipients_2" #[(<- JR.getField (<- JR.getStatic "Message" "RecipientType") "BCC"), l_addresses_bcc])
    let _ := (<- JR.call (<- JR.getField this "msg") "setSubject_1" #[l_subject])
    let mut l_mimeMultipart : JV := (<- JR.new "MimeMultipart" #[])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_mimeBodyParts))) then break
            let _ := (<- JR.call l_mimeMultipart "addBodyPart_1" #[(<- JR.aget l_mimeBodyParts l_i)])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "msg") "setContent_1" #[l_mimeMultipart])
    pure JV.null


def m_getMimeMessage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "msg")


def m_getDebugInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "isDebug") then
        return (<- JR.concat (JV.str "More Logging Before This To Standard Out: ") (<- JR.new "String" #[(<- JR.call (<- JR.getField this "bs") "toString_0" #[])]))
    else
        return (JV.str "Debugging Is Off")
    pure JV.null


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (JV.str "\nHashMap: ") (<- JR.call (<- JR.call this "toHashMap_0" #[]) "toString_0" #[]))


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailData" "SERVER"), (<- JR.call (<- JR.getField this "properties") "get_1" #[(<- JR.getStatic "Email" "SMTP_HOST")])])
        let mut l_addresses : JV := (<- JR.call (<- JR.getField this "msg") "getFrom_0" #[])
        if JR.truth (<- JR.ne l_addresses JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.alen l_addresses))) then break
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailData" "FROM"), (<- JR.call (<- JR.aget l_addresses l_index) "toString_0" #[])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        l_addresses := (<- JR.call (<- JR.getField this "msg") "getRecipients_1" #[(<- JR.getField (<- JR.getStatic "Message" "RecipientType") "TO")])
        if JR.truth (<- JR.ne l_addresses JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.alen l_addresses))) then break
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailData" "TO"), (<- JR.call (<- JR.aget l_addresses l_index) "toString_0" #[])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        l_addresses := (<- JR.call (<- JR.getField this "msg") "getRecipients_1" #[(<- JR.getField (<- JR.getStatic "Message" "RecipientType") "CC")])
        if JR.truth (<- JR.ne l_addresses JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.alen l_addresses))) then break
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailData" "CC"), (<- JR.call (<- JR.aget l_addresses l_index) "toString_0" #[])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        l_addresses := (<- JR.call (<- JR.getField this "msg") "getRecipients_1" #[(<- JR.getField (<- JR.getStatic "Message" "RecipientType") "BCC")])
        if JR.truth (<- JR.ne l_addresses JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.alen l_addresses))) then break
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailData" "BCC"), (<- JR.call (<- JR.aget l_addresses l_index) "toString_0" #[])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailData" "SUBJECT"), (<- JR.call (<- JR.getField this "msg") "getSubject_0" #[])])
        let mut l_mimeMultipart : JV := (<- JR.call (<- JR.getField this "msg") "getContent_0" #[])
        if JR.truth (<- JR.ne l_mimeMultipart JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.call l_mimeMultipart "getCount_0" #[]))) then break
                    let mut l_content : JV := (<- JR.call (<- JR.call l_mimeMultipart "getBodyPart_1" #[l_index]) "getContent_0" #[])
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailData" "CONTENT"), l_content])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        return l_hashMap
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "toHashMap()"), l_e])
                pure ()
            throw l_e
        else
            throw jex2
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "EmailData" "NAME"), (<- JR.call this "toHashMap_0" #[])])
    return l_node


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "Exception" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "NOT_IMPLEMENTED")])


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_from : JV := (JR.arg jargs 0)
    let mut l_to : JV := (JR.arg jargs 1)
    let mut l_subject : JV := (JR.arg jargs 2)
    let mut l_server : JV := (JR.arg jargs 3)
    let mut l_textBody : JV := (JR.arg jargs 4)
    let mut l_htmlAttachment : JV := (JR.arg jargs 5)
    let mut l_contentBase : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "isDebug" (JV.bool false)
    let _ := (<- JR.call this "init_7" #[l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase])
    pure this


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_from : JV := (JR.arg jargs 0)
    let mut l_to : JV := (JR.arg jargs 1)
    let mut l_subject : JV := (JR.arg jargs 2)
    let mut l_server : JV := (JR.arg jargs 3)
    let mut l_textBody : JV := (JR.arg jargs 4)
    let mut l_htmlAttachment : JV := (JR.arg jargs 5)
    let mut l_contentBase : JV := (JR.arg jargs 6)
    let mut l_isDebug : JV := (JR.arg jargs 7)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "isDebug" l_isDebug
    let _ := (<- JR.call this "init_7" #[l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase])
    pure this

initialize JR.registerClass {
    name := "Email",
    javaName := "org.allbinary.logic.communication.smtp.Email",
    super := "Object",
    interfaces := #["EmailInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("msg", JV.null), ("properties", JV.null), ("bs", JV.null), ("isDebug", (JV.bool false))],
    statics := #[("DEBUG", (JV.str "mail.debug")), ("SMTP_HOST", (JV.str "mail.smtp.host")), ("SMTP_PORT", (JV.str "mail.smtp.port")), ("SMTP_USER", (JV.str "mail.smtp.user")), ("SMTP_RETURN_ADDRESS", (JV.str "mail.from")), ("SMTP_LOCAL_HOST", (JV.str "mail.smtp.localhost"))],
    methods := #[
        ("init_7", #["String", "String", "String", "String", "String", "String", "String"], false, m_init_7), 
        ("init_8", #["String", "Authenticator", "InternetAddressArr", "InternetAddressArr", "InternetAddressArr", "InternetAddressArr", "String", "MimeBodyPartArr"], false, m_init_8), 
        ("getMimeMessage_0", #[], false, m_getMimeMessage_0), 
        ("getDebugInfo_0", #[], false, m_getDebugInfo_0), 
        ("log_0", #[], false, m_log_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("jinit_7", #["String", "String", "String", "String", "String", "String", "String"], false, jinit_7), 
        ("jinit_8", #["String", "String", "String", "String", "String", "String", "String", "boolean"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Email


