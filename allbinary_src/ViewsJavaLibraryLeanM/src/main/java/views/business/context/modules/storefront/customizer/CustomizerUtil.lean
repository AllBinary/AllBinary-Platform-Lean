-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomizerUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CustomizerUtil" "instance" (<- JR.new "CustomizerUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "CustomizerUtil" "instance")


def m_getTransformInfoInterfaceToCustomize_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_customizerTransformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_customizerTransformInfoInterface "getName_0" #[])), this, (JV.str "getTransformInfoInterfaceToCustomize()")])
        pure ()
    let mut l_transformInfoEntityInterface : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
    let mut l_viewName : JV := (<- JR.call l_transformInfoInterface "getName_0" #[])
    let mut l_httpTransformInfoInterface : JV := l_customizerTransformInfoInterface
    let mut l_customizedTransformInfoInterface : JV := (<- JR.call l_transformInfoEntityInterface "get_3" #[l_viewName, (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[])])
    return l_customizedTransformInfoInterface


def m_getTransformInfoObjectConfigComponentNodesToCustomize_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_customizerTransformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_customizerTransformInfoInterface "getName_0" #[])), this, (JV.str "getTransformInfoObjectConfigComponentNodesToCustomize()")])
        pure ()
    let mut l_transformInfoEntityInterface : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
    let mut l_viewName : JV := (<- JR.call l_transformInfoInterface "getName_0" #[])
    let mut l_httpTransformInfoInterface : JV := l_customizerTransformInfoInterface
    let mut l_customizedTransformInfoInterface : JV := (<- JR.call l_transformInfoEntityInterface "get_3" #[l_viewName, (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[])])
    return (<- JR.call this "getTransformInfoObjectConfigComponentNodes_1" #[l_customizedTransformInfoInterface])


def m_getTransformInfoObjectConfigComponentNodes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "getTransformInfoObjectConfigComponentNodes()")])
        pure ()
    let mut l_transformInfoObjectConfigInterface : JV := (<- JR.call l_transformInfoInterface "getObjectConfigInterface_0" #[])
    return (<- JR.call l_transformInfoObjectConfigInterface "getTransforms_0" #[])


def m_getTransformInfoObjectConfigGroupComponentNodes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "getTransformInfoObjectConfigComponentNodes()")])
        pure ()
    let mut l_transformInfoObjectConfigInterface : JV := (<- JR.call l_transformInfoInterface "getObjectConfigInterface_0" #[])
    return (<- JR.call l_transformInfoObjectConfigInterface "getGroupTransforms_0" #[])


def m_insert_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_domNodeInterface : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "insert()")])
        pure ()
    let mut l_transformInfoEntityInterface : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
    let mut l_allViewsToBeModified : JV := (<- JR.call this "getTransformInfoObjectConfigGroupComponentNodes_1" #[l_transformInfoInterface])
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    let _ := (<- JR.call l_document "appendChild_1" #[(<- JR.call l_domNodeInterface "toXmlNode_1" #[l_document])])
    let mut l_documentString : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Total Views For Modification: ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_allViewsToBeModified "size_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " New Xml/Data: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_documentString])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "insert()")])
        pure ()
    let _ := (<- JR.call l_transformInfoInterface "setData_1" #[l_documentString])
    let mut l_size : JV := (JR.asI (<- JR.call l_allViewsToBeModified "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_transformInfo : JV := (<- JR.call l_allViewsToBeModified "get_1" #[l_index])
            let mut l_viewNameOfViewToBeModified : JV := (<- JR.call l_transformInfo "getName_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_transformInfoInterface "getName_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " is modifying view: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewNameOfViewToBeModified])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "insert()")])
                pure ()
            let mut l_httpTransformInfoInterface : JV := l_transformInfoInterface
            let mut l_specifiedTransformInfoInterface : JV := (<- JR.call l_transformInfoEntityInterface "get_3" #[l_viewNameOfViewToBeModified, (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[])])
            if JR.truth (<- JR.eq l_specifiedTransformInfoInterface JV.null) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_transformInfoInterface "getName_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " is unable to add data to view: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewNameOfViewToBeModified])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " since it does not exist")])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "insert()")])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.call l_transformInfoInterface "getName_0" #[]) (JV.str " is adding data to view: ")) l_viewNameOfViewToBeModified), this, (JV.str "insert()")])
                    pure ()
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewNameOfViewToBeModified])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " is changing data in ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_specifiedTransformInfoInterface "getDataFilePath_0" #[]) "toString_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to the following data:\n")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[l_documentString])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "insert()")])
                    pure ()
                let _ := (<- JR.call this "write_2" #[l_specifiedTransformInfoInterface, l_documentString])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_write_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specifiedTransformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_documentString : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_specifiedTransformInfoInterface "getName_0" #[])), this, (JV.str "write()")])
        pure ()
    let mut l_transformInfoEntityInterface : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
    let _ := (<- JR.call l_specifiedTransformInfoInterface "setData_1" #[l_documentString])
    let _ := (<- JR.call l_transformInfoEntityInterface "update_1" #[(<- JR.call l_specifiedTransformInfoInterface "toHashMap_0" #[])])
    pure JV.null


def m_getViewDataForComponentsInObjectConfig_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "getViewDataForComponentsInObjectConfig()")])
        pure ()
    let mut l_transformInfoObjectConfigInterface : JV := (<- JR.call l_transformInfoInterface "getObjectConfigInterface_0" #[])
    let mut l_allViewsToBeModified : JV := (<- JR.call l_transformInfoObjectConfigInterface "getGroupTransforms_0" #[])
    let mut l_transformInfoEntityInterface : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_allViewsToBeModified "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_nextTransformInfoInterface : JV := (<- JR.call l_allViewsToBeModified "get_1" #[l_index])
            let mut l_viewNameOfViewToBeModified : JV := (<- JR.call l_nextTransformInfoInterface "getName_0" #[])
            let mut l_httpTransformInfoInterface : JV := l_transformInfoInterface
            let mut l_specifiedTransformInfoInterface : JV := (<- JR.call l_transformInfoEntityInterface "get_3" #[l_viewNameOfViewToBeModified, (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[])])
            return (<- JR.call l_specifiedTransformInfoInterface "getDataDocument_0" #[])
            pure ()
        pure ()
    throw (<- JR.new "Exception" #[(JV.str "No Components Specified in ObjectConfig")])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CustomizerUtil",
    javaName := "views.business.context.modules.storefront.customizer.CustomizerUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getTransformInfoInterfaceToCustomize_2", #["TransformInfoInterface", "TransformInfoInterface"], false, m_getTransformInfoInterfaceToCustomize_2), 
        ("getTransformInfoObjectConfigComponentNodesToCustomize_2", #["TransformInfoInterface", "TransformInfoInterface"], false, m_getTransformInfoObjectConfigComponentNodesToCustomize_2), 
        ("getTransformInfoObjectConfigComponentNodes_1", #["TransformInfoInterface"], false, m_getTransformInfoObjectConfigComponentNodes_1), 
        ("getTransformInfoObjectConfigGroupComponentNodes_1", #["TransformInfoInterface"], false, m_getTransformInfoObjectConfigGroupComponentNodes_1), 
        ("insert_2", #["TransformInfoInterface", "DomNodeInterface"], false, m_insert_2), 
        ("write_2", #["TransformInfoInterface", "String"], false, m_write_2), 
        ("getViewDataForComponentsInObjectConfig_1", #["TransformInfoInterface"], false, m_getViewDataForComponentsInObjectConfig_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomizerUtil


