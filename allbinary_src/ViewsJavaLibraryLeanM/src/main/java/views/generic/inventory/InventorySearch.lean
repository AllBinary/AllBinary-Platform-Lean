-- Generated Code Do Not Modify
-- package views.generic.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventorySearch

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_searchSingleStaticPage_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_storeFront : JV := (<- JR.call (<- JR.getField this "searchRequest") "getStoreFront_0" #[])
        let mut l_searchParams : JV := (<- JR.call (<- JR.getField this "searchRequest") "getParams_0" #[])
        let mut l_columnValueHashMap : JV := (<- JR.call l_searchParams "get_0" #[])
        let mut l_file : JV := (<- JR.call (<- JR.new "StaticPagesEntity" #[]) "getFile_2" #[(<- JR.call l_storeFront "getName_0" #[]), (<- JR.call (<- JR.new "Replace" #[(JV.str "-"), (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "all_1" #[(<- JR.call l_columnValueHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")])])])
        if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_file]) then
            return JV.null
        else
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFront "getCurrentHostName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFront "getCurrentHostNamePath_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFront "getStaticPath_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_file])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.getField this "searchRequest") "getParams_0" #[]) "getEndPage_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "DEFAULT")])
            let mut l_filePath : JV := (<- JR.call (<- JR.new "Replace" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE"), (JV.str "%20")]) "all_1" #[(<- JR.call l_stringBuffer "toString_0" #[])])
            return l_filePath
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "FAILURE"), this, (JV.str "searchSingleStaticPage"), l_e])
                pure ()
            throw (<- JR.new "Exception" #[(JV.str "Failed retrieve Single Product Page Static")])
        else
            throw jex0
    pure JV.null


def m_searchSingleDynamicPage_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_str : JV := (<- JR.call this "search_0" #[])
        return (<- JR.aget l_str (<- JR.call (<- JR.call (<- JR.call (<- JR.getField this "searchRequest") "getParams_0" #[]) "getStartPageInt_0" #[]) "intValue_0" #[]))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "FAILURE"), this, (JV.str "searchSingleDynamicPage"), l_e])
                pure ()
            throw (<- JR.new "Exception" #[(JV.str "Failed retrieve Single Product Page Dynamically")])
        else
            throw jex1
    pure JV.null


def m_search_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    let mut l_inventorySearchUtil : JV := (<- JR.callStatic "InventorySearchUtil" "getInstance_0" #[])
    let mut l_vector : JV := (<- JR.call l_inventorySearchUtil "getBasicItemIdColumn_1" #[(<- JR.getField this "searchRequest")])
    return (<- JR.call l_inventorySearchUtil "search_3" #[l_abeClientInformation, (<- JR.getField this "searchRequest"), l_vector])


def m_getProduct_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_product : JV := (JR.arg jargs 0)
    let mut l_abeClientInformation : JV := (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    return (<- JR.call (<- JR.callStatic "InventorySearchProductUtil" "getInstance_0" #[]) "getProduct_3" #[l_abeClientInformation, (<- JR.getField this "searchRequest"), l_product])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchRequest : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "searchRequest" l_searchRequest
    pure this

initialize JR.registerClass {
    name := "InventorySearch",
    javaName := "views.generic.inventory.InventorySearch",
    super := "Object",
    interfaces := #["InventoryViewSearchInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("basicItemData", JV.null), ("searchRequest", JV.null)],
    statics := #[],
    methods := #[
        ("searchSingleStaticPage_0", #[], false, m_searchSingleStaticPage_0), 
        ("searchSingleDynamicPage_0", #[], false, m_searchSingleDynamicPage_0), 
        ("search_0", #[], false, m_search_0), 
        ("getProduct_1", #["String"], false, m_getProduct_1), 
        ("jinit_1", #["SearchRequest"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventorySearch


