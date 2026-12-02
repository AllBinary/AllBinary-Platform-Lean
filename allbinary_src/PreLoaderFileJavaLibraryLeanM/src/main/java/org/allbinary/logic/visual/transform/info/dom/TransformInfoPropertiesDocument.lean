-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoPropertiesDocument

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toTransformInfoPropertiesHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_transformInfoPropertiesHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_transformInfosNode : JV := (<- JR.call (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "NAME")]) "item_1" #[(JV.int 0)])
        let mut l_transformInfosChildNodeList : JV := (<- JR.call l_transformInfosNode "getChildNodes_0" #[])
        let mut l_transformInfoNodeVector : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodes_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME"), l_transformInfosChildNodeList])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Size: ") (<- JR.call l_transformInfoNodeVector "size_0" #[])), this, (JV.str "toTransformInfoPropertiesHashMap()")])
            pure ()
        let mut l_size : JV := (JR.asI (<- JR.call l_transformInfoNodeVector "size_0" #[]))
        let mut l_node : JV := JV.null
        let mut l_transformInfoProperties : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_node := (<- JR.call l_transformInfoNodeVector "get_1" #[l_index])
                l_transformInfoProperties := (<- JR.call (<- JR.callStatic "TransformInfoPropertiesFactory" "getInstance_0" #[]) "getInstance_1" #[l_node])
                let _ := (<- JR.call l_transformInfoPropertiesHashMap "put_2" #[(<- JR.call l_transformInfoProperties "getName_0" #[]), l_transformInfoProperties])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_transformInfoPropertiesHashMap
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "toTransformInfoPropertiesHashMap()"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_xmlFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[l_filePath])
    JR.setField this "document" (<- JR.callStatic "DomDocumentFileHelper" "createDocument_1" #[l_xmlFile])
    pure this

initialize JR.registerClass {
    name := "TransformInfoPropertiesDocument",
    javaName := "org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("document", JV.null)],
    statics := #[],
    methods := #[
        ("toTransformInfoPropertiesHashMap_0", #[], false, m_toTransformInfoPropertiesHashMap_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoPropertiesDocument


