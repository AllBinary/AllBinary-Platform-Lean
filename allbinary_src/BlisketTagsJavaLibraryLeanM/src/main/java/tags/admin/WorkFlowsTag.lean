-- Generated Code Do Not Modify
-- package tags.admin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkFlowsTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "NEW")]) (JV.int 0)) then
                let _ := (<- JR.callInherited this "WorkFlowsTag" "setName_1" #[(JV.str "New WorkFlow View")])
                let _ := (<- JR.callInherited this "WorkFlowsTag" "setObjectFile_1" #[(JV.str "views.admin.workflow.NewView")])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowsTag" "commonStrings") "INSERT")]) (JV.int 0)) then
                    let _ := (<- JR.callInherited this "WorkFlowsTag" "setName_1" #[(JV.str "Add Validation WorkFlow View")])
                    let _ := (<- JR.callInherited this "WorkFlowsTag" "setObjectFile_1" #[(JV.str "views.admin.workflow.AddValidationView")])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEW")]) (JV.int 0)) then
                        let _ := (<- JR.callInherited this "WorkFlowsTag" "setName_1" #[(JV.str "Validation WorkFlow View")])
                        let _ := (<- JR.callInherited this "WorkFlowsTag" "setObjectFile_1" #[(JV.str "views.admin.workflow.WorkflowsValidationView")])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "EDIT")]) (JV.int 0)) then
                            let _ := (<- JR.callInherited this "WorkFlowsTag" "setName_1" #[(JV.str "Validation WorkFlow View")])
                            let _ := (<- JR.callInherited this "WorkFlowsTag" "setObjectFile_1" #[(JV.str "views.admin.workflow.EditValidationView")])
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowsTag" "commonStrings") "UPDATE")]) (JV.int 0)) then
                                let _ := (<- JR.callInherited this "WorkFlowsTag" "setName_1" #[(JV.str "Update Validation WorkFlow View")])
                                let _ := (<- JR.callInherited this "WorkFlowsTag" "setObjectFile_1" #[(JV.str "views.admin.workflow.UpdateValidationView")])
                                pure ()
                            else
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowsTag" "commonStrings") "DELETE")]) (JV.int 0)) then
                                    let _ := (<- JR.callInherited this "WorkFlowsTag" "setName_1" #[(JV.str "Delete Validation WorkFlow View")])
                                    let _ := (<- JR.callInherited this "WorkFlowsTag" "setObjectFile_1" #[(JV.str "views.admin.workflow.DeleteValidationView")])
                                    pure ()
                                else
                                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "BACKUP")]) (JV.int 0)) then
                                        throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                    else
                                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "RESTORE")]) (JV.int 0)) then
                                            throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                        else
                                            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowsTag" "commonStrings") "DROP")]) (JV.int 0)) then
                                                throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                            else
                                                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "WorkFlowsTag" "commonStrings") "CREATE")]) (JV.int 0)) then
                                                    throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                                else
                                                    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "WorkFlowsTag" "getCommand_0" #[]))])
            return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "WorkFlowsTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "WorkFlowsTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkFlowsTag",
    javaName := "tags.admin.WorkFlowsTag",
    super := "StoreValidationTransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkFlowsTag


