-- Generated Code Do Not Modify
-- package views.admin.customizers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomizersView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_CustomizersView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_CustomizersView" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "TransformTemplateCustomizersData" "NAME")])
        let mut l_unsortedCustomizerViewVector : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "customizersVector") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_viewName : JV := (<- JR.call (<- JR.getField this "customizersVector") "get_1" #[l_index])
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call l_viewName "indexOf_1" #[(<- JR.getStatic "CustomizerTransformInfoData" "NAME")]) (JV.int 0)) (do pure (<- JR.gt (<- JR.call l_viewName "indexOf_1" #[(<- JR.getStatic "GLOBALS2" "EDIT")]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call l_viewName "indexOf_1" #[(<- JR.getField (<- JR.callStatic "BodyData" "getInstance_0" #[]) "VIEWNAMEKEY")]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call l_viewName "indexOf_1" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "VIEWNAMEKEY")]) (JV.int 0)))) then
                    let _ := (<- JR.call l_unsortedCustomizerViewVector "add_1" #[l_viewName])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_objectArray : JV := (<- JR.call l_unsortedCustomizerViewVector "toArray_0" #[])
        let _ := (<- JR.callStatic "Arrays" "sort_2" #[l_objectArray, (<- JR.new "StringComparator" #[])])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_objectArray))) then break
                let mut l_viewName : JV := (<- JR.aget l_objectArray l_index)
                let mut l_viewNameNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_4" #[l_document, (<- JR.getStatic "TransformTemplateCustomizerData" "NAME"), l_viewName, (<- JR.call (<- JR.callStatic "TransformTemplateCustomizerUtil" "getInstance_0" #[]) "getPageNameHack_2" #[l_viewName, (<- JR.call (<- JR.callInherited this "CustomizersView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])])
                let _ := (<- JR.call l_node "appendChild_1" #[l_viewNameNode])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_node
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CustomizersView") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_CustomizersView") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "CustomizersView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CustomizersView") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_CustomizersView") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "customizersVector" (<- JR.call (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[]) "getNames_1" #[(<- JR.call (<- JR.callInherited this "CustomizersView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
    pure this

initialize JR.registerClass {
    name := "CustomizersView",
    javaName := "views.admin.customizers.CustomizersView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_CustomizersView", JV.null), ("commonStrings_CustomizersView", JV.null), ("customizersVector", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomizersView


