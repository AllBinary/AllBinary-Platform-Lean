-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TableTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TableTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setIsSelected_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_enabled : JV := (JR.arg jargs 0)
    JR.setField this "enabled" l_enabled
    pure JV.null


def m_isEnabled_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "enabled")])) then
        if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "BooleanUtil" "getInstance_0" #[]) "getFromString_1" #[(<- JR.getField this "enabled")]) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "enabled") "compareTo_1" #[(JV.str "on")]) (JV.int 0)))) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_setTagHelperFactory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tagHelperFactoryInterface : JV := (JR.arg jargs 0)
    JR.setField this "tagHelperFactoryInterface" l_tagHelperFactoryInterface
    pure JV.null


def m_getTagHelperFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "tagHelperFactoryInterface")


def m_setTagRequestHelperFactory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tagHelperFactoryInterface : JV := (JR.arg jargs 0)
    JR.setField this "tagRequestHelperFactoryInterface" l_tagHelperFactoryInterface
    pure JV.null


def m_getTagRequestHelperFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "tagRequestHelperFactoryInterface")


def m_setCurrent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_current : JV := (JR.arg jargs 0)
    JR.setField this "current" l_current
    pure JV.null


def m_getCurrent_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "current")


def m_setTotal_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_total : JV := (JR.arg jargs 0)
    JR.setField this "total" l_total
    pure JV.null


def m_getTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "total")


def m_drop_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.call this "getTagHelperFactoryInterface_0" #[]) "getInstance_2" #[(<- JR.callInherited this "TableTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "TableTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "drop"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to drop table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "DROP"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.call this "getTagHelperFactoryInterface_0" #[]) "getInstance_2" #[(<- JR.callInherited this "TableTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "TableTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "create"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to create table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "EXCEPTION"), this, (JV.str "create()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_restore_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.call this "getTagHelperFactoryInterface_0" #[]) "getInstance_2" #[(<- JR.callInherited this "TableTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "TableTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "restore"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to restore backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "EXCEPTION"), this, (JV.str "restore()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_backup_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.call this "getTagHelperFactoryInterface_0" #[]) "getInstance_2" #[(<- JR.callInherited this "TableTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "TableTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "backup"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to make backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "EXCEPTION"), this, (JV.str "backup()"), l_e])
                pure ()
            return l_error
        else
            throw jex3
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.getField this "requestObject") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "insert"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "requestObject"), JV.null])
        return l_result
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let mut l_error : JV := (JV.str "Failed to insert")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "EXCEPTION"), this, (JV.str "insert()"), l_e])
                pure ()
            return l_error
        else
            throw jex4
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.getField this "requestObject") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "delete"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "requestObject"), JV.null])
        return l_result
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_error : JV := (JV.str "Failed to delete")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e])
                pure ()
            return l_error
        else
            throw jex5
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.getField this "requestObject") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "update"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "requestObject"), JV.null])
        return l_result
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let mut l_error : JV := (JV.str "Failed to update")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex6
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let mut l_request : JV := (<- JR.call (<- JR.getInherited this "TableTag" "pageContext") "getRequest_0" #[])
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "TableTag Helper: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.call this "getTagHelperFactoryInterface_0" #[]) "getClass_0" #[]) "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Request URI: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_request "getRequestURI_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "TableTag" "tagStrings") "DO_START_TAG")])
            pure ()
        if JR.truth (<- JR.ne (<- JR.call this "getTagRequestHelperFactoryInterface_0" #[]) JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "putF_3" #[(<- JR.concat (JV.str "TableTag RequestHelper: ") (<- JR.call (<- JR.call (<- JR.call this "getTagRequestHelperFactoryInterface_0" #[]) "getClass_0" #[]) "getName_0" #[])), this, (<- JR.getField (<- JR.getInherited this "TableTag" "tagStrings") "DO_START_TAG")])
                pure ()
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "putF_3" #[(JV.str "TableTag RequestHelper: null"), this, (<- JR.getField (<- JR.getInherited this "TableTag" "tagStrings") "DO_START_TAG")])
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "putF_3" #[(<- JR.concat (JV.str "TableTag this.getCommand(): ") (<- JR.callInherited this "TableTag" "getCommand_0" #[])), this, (<- JR.getField (<- JR.getInherited this "TableTag" "tagStrings") "DO_START_TAG")])
            pure ()
        if JR.truth (<- JR.call this "isEnabled_0" #[]) then
            if JR.truth (<- JR.ne (<- JR.callInherited this "TableTag" "getCommand_0" #[]) JV.null) then
                if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "INSERT")]) (JV.int 0)) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "SqlStrings" "getInstance_0" #[]) "INSERT_INTO")]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "DELETE")]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "UPDATE")]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "SqlStrings" "getInstance_0" #[]) "UPDATE")]) (JV.int 0)))) then
                    JR.setField this "requestObject" (<- JR.call (<- JR.call this "getTagRequestHelperFactoryInterface_0" #[]) "getInstance_2" #[(<- JR.callInherited this "TableTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "TableTag" "pageContext")])
                    pure ()
                if JR.truth (<- JR.cor (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "INSERT")]) (JV.int 0)) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "SqlStrings" "getInstance_0" #[]) "INSERT_INTO")]) (JV.int 0)))) then
                    let _ := (<- JR.call this "insert_0" #[])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "DELETE")]) (JV.int 0)) then
                        let _ := (<- JR.call this "delete_0" #[])
                        pure ()
                    else
                        if JR.truth (<- JR.cor (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "UPDATE")]) (JV.int 0)) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "SqlStrings" "getInstance_0" #[]) "UPDATE")]) (JV.int 0)))) then
                            let _ := (<- JR.call this "update_0" #[])
                            pure ()
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "BACKUP")]) (JV.int 0)) then
                    let mut l_output : JV := (<- JR.call this "backup_0" #[])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "TableTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                        pure ()
                    return (JR.asI (<- JR.getInherited this "TableTag" "SKIP_BODY"))
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "RESTORE")]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.callInherited this "TableTag" "getPropertiesHashMap_0" #[]) "put_2" #[(JV.str "current"), (<- JR.call this "getCurrent_0" #[])])
                        let _ := (<- JR.call (<- JR.callInherited this "TableTag" "getPropertiesHashMap_0" #[]) "put_2" #[(JV.str "total"), (<- JR.call this "getTotal_0" #[])])
                        let mut l_output : JV := (<- JR.call this "restore_0" #[])
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "TableTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                            pure ()
                        return (JR.asI (<- JR.getInherited this "TableTag" "SKIP_BODY"))
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "DROP")]) (JV.int 0)) then
                            let mut l_output : JV := (<- JR.call this "drop_0" #[])
                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "TableTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                                pure ()
                            return (JR.asI (<- JR.getInherited this "TableTag" "SKIP_BODY"))
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "CREATE")]) (JV.int 0)) then
                                let mut l_output : JV := (<- JR.call this "create_0" #[])
                                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "TableTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                                    pure ()
                                return (JR.asI (<- JR.getInherited this "TableTag" "SKIP_BODY"))
                            else
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "INSERT")]) (JV.int 0)) then
                                    let mut l_output : JV := (<- JR.call this "insert_0" #[])
                                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "TableTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                                        pure ()
                                    pure ()
                                else
                                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "DELETE")]) (JV.int 0)) then
                                        let mut l_output : JV := (<- JR.call this "delete_0" #[])
                                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                                            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "TableTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                                            pure ()
                                        pure ()
                                    else
                                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TableTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "UPDATE")]) (JV.int 0)) then
                                            let mut l_output : JV := (<- JR.call this "update_0" #[])
                                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                                                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "TableTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                                                pure ()
                                            pure ()
                pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "TableTag" "EVAL_BODY_INCLUDE"))
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["LicensingException"]) then
            let mut l_e : JV := jex7
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "TableTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "TableTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "TableTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "TableTag" "SKIP_BODY"))
        else
            throw jex7
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "PropertiesTag" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TableTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "TableTag" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "TableTag",
    javaName := "admin.tags.TableTag",
    super := "PropertiesTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_TableTag", JV.null), ("enabled", JV.null), ("tagHelperFactoryInterface", JV.null), ("tagRequestHelperFactoryInterface", JV.null), ("requestObject", JV.null), ("current", JV.null), ("total", JV.null)],
    statics := #[],
    methods := #[
        ("setIsSelected_1", #["String"], false, m_setIsSelected_1), 
        ("isEnabled_0", #[], false, m_isEnabled_0), 
        ("setTagHelperFactory_1", #["TagHelperFactoryInterface"], false, m_setTagHelperFactory_1), 
        ("getTagHelperFactoryInterface_0", #[], false, m_getTagHelperFactoryInterface_0), 
        ("setTagRequestHelperFactory_1", #["TagHelperFactoryInterface"], false, m_setTagRequestHelperFactory_1), 
        ("getTagRequestHelperFactoryInterface_0", #[], false, m_getTagRequestHelperFactoryInterface_0), 
        ("setCurrent_1", #["Integer"], false, m_setCurrent_1), 
        ("getCurrent_0", #[], false, m_getCurrent_0), 
        ("setTotal_1", #["Integer"], false, m_setTotal_1), 
        ("getTotal_0", #[], false, m_getTotal_0), 
        ("drop_0", #[], false, m_drop_0), 
        ("create_0", #[], false, m_create_0), 
        ("restore_0", #[], false, m_restore_0), 
        ("backup_0", #[], false, m_backup_0), 
        ("insert_0", #[], false, m_insert_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("update_0", #[], false, m_update_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TableTag


