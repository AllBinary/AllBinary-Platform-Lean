-- Generated Code Do Not Modify
-- package views.generic.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UsersView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_UsersView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_usersNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "UsersData" "NAME")])
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "userVector") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_userInterface : JV := (<- JR.call (<- JR.getField this "userVector") "get_1" #[l_index])
                if JR.truth (<- JR.ne l_userInterface JV.null) then
                    let mut l_node : JV := (<- JR.call (<- JR.new "UserDomNode" #[l_userInterface]) "toXmlNode_1" #[l_document])
                    let _ := (<- JR.call l_usersNode "appendChild_1" #[l_node])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField this "logUtil_UsersView") "putF_3" #[(JV.str "UserHelper"), this, (JV.str "toXmlNode")])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_usersNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_UsersView") "put_4" #[(<- JR.getField (<- JR.getInherited this "UsersView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "UsersView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_UsersView") "put_4" #[(<- JR.getField (<- JR.getInherited this "UsersView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UsersView",
    javaName := "views.generic.user.UsersView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_UsersView", JV.null), ("userVector", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UsersView


