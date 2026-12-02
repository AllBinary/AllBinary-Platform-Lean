-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DownloadItemsTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.callInherited this "DownloadItemsTag" "isEnabled_0" #[]) then
            if JR.truth (<- JR.ne (<- JR.callInherited this "DownloadItemsTag" "getCommand_0" #[]) JV.null) then
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.call (<- JR.callInherited this "DownloadItemsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "BACKUP")]) (JV.int 0)) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "DownloadItemsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "RESTORE")]) (JV.int 0)))) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "DownloadItemsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsTag" "commonStrings") "CREATE")]) (JV.int 0)))) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "DownloadItemsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsTag" "commonStrings") "DROP")]) (JV.int 0)))) then
                    let mut l_parentTag : JV := (<- JR.callInherited this "DownloadItemsTag" "getParent_0" #[])
                    let _ := (<- JR.call (<- JR.callStatic "ParentInventoryTagHelper" "getInstance_0" #[]) "isValid_2" #[this, l_parentTag])
                    let _ := (<- JR.call (<- JR.callInherited this "DownloadItemsTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getStatic "AbTagData" "PARENT"), l_parentTag])
                    pure ()
                return (JR.asI (<- JR.callSuper "TableTag" this "doStartTag_0" #[]))
            pure ()
        return (JR.asI (<- JR.getInherited this "DownloadItemsTag" "SKIP_BODY"))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "DownloadItemsTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "DownloadItemsTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "DownloadItemsTag" "setTagHelperFactory_1" #[(<- JR.new "DownloadItemsHelperFactory" #[])])
    let _ := (<- JR.callInherited this "DownloadItemsTag" "setTagRequestHelperFactory_1" #[(<- JR.new "DownloadItemsRequestHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "DownloadItemsTag",
    javaName := "admin.tags.DownloadItemsTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DownloadItemsTag


