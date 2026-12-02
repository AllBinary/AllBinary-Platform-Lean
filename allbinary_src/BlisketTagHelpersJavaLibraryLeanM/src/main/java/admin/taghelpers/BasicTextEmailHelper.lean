-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicTextEmailHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_send_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_adminEmailSubject : JV := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[(JV.str "Subject")])
    let mut l_adminEmailTextBody : JV := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[(JV.str "Body")])
    let mut l_adminBasicEmailInfo : JV := (<- JR.new "AdminEmailInfo" #[l_adminEmailSubject, l_adminEmailTextBody])
    let mut l_adminEmailInfo : JV := (<- JR.new "EmailInfo" #[l_adminBasicEmailInfo])
    let mut l_adminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "AdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField this "abeClientInformation"), (<- JR.getStatic "UserEmailEventNameData" "INSTALLER")])
    let _ := (<- JR.call l_adminUserEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "INSTALLER"), l_adminEmailInfo])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "pageContext" l_pageContext
    JR.setField this "hashMap" l_hashMap
    pure this

initialize JR.registerClass {
    name := "BasicTextEmailHelper",
    javaName := "admin.taghelpers.BasicTextEmailHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("abeClientInformation", JV.null), ("hashMap", JV.null), ("pageContext", JV.null)],
    statics := #[],
    methods := #[
        ("send_0", #[], false, m_send_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicTextEmailHelper


