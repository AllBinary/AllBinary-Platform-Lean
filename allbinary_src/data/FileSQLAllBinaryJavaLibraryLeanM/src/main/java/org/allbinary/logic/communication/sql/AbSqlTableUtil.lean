-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbSqlTableUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "EXTENSION" (JV.str ".adb")
    JR.setField this "END" (JV.str "')\n")
    JR.setField this "SAVING_BACKUP_PATH" (JV.str "Saving Backup: Path: ")
    JR.setField this "FILE_LABEL" (JV.str " File: ")
    JR.setField this "METHOD_RESTORE_TABLE" (JV.str "restoreTable()")
    JR.setField this "METHOD_BACKUP_TABLE" (JV.str "backupTable()")
    JR.setField this "METHOD_BACKUP_FILE" (JV.str "backupFile()")
    JR.setField this "METHOD_GET_OUTPUT_STREAM" (JV.str "getOutputStream()")
    JR.setField this "TABLE_CREATION_SUCCESS" (JV.str "Table Creation Successful: ")
    JR.setField this "DROPPED_SUCCESS" (JV.str " Dropped Successfully")
    JR.setField this "SAVING" (JV.str "Saving: ")
    JR.setField this "APPENDING" (JV.str "Appending: ")
    JR.setField this "TABLE_LABEL" (JV.str "Table: ")
    JR.setField this "BACKUP_SUCCESS" (JV.str " Backup Success")
    JR.setField this "ERROR_CREATING" (JV.str "Error Creating: ")
    JR.setField this "TOTAL_LABEL" (JV.str " Total: ")
    JR.setField this "SECTION_LABEL" (JV.str " Section: ")
    JR.setField this "DASH" (JV.str " - ")
    JR.setField this "PORTION_RESTORED" (JV.str " Portion Restored")
    JR.setField this "specialCharArray" (<- JR.arrayOf "C" #[(JV.char 10), (JV.char 12), (JV.char 13)])
    JR.setField this "NEW_LINE" (JV.str "\\n")
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "sqlStrings" (<- JR.callStatic "SqlStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbSqlTableUtil" "instance" (<- JR.new "AbSqlTableUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbSqlTableUtil" "instance")


def m_getOutputStream_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_backupPath : JV := (JR.arg jargs 0)
    let mut l_tableName : JV := (JR.arg jargs 1)
    try
        let mut l_fileName : JV := (<- JR.concat l_tableName (<- JR.getField this "EXTENSION"))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "SAVING") l_tableName), this, (<- JR.getField this "METHOD_GET_OUTPUT_STREAM")])
            pure ()
        let mut l_backupFilePath : JV := (<- JR.new "AbPath" #[l_backupPath, l_fileName])
        let mut l_backupFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[l_backupFilePath])
        if JR.truth (<- JR.call l_backupFile "exists_0" #[]) then
            let _ := (<- JR.call this "backupFile_3" #[l_backupFilePath, l_backupPath, l_tableName])
            let _ := (<- JR.call l_backupFile "delete_0" #[])
            pure ()
        let _ := (<- JR.call l_backupFile "createNewFile_0" #[])
        let mut l_outputStream : JV := (<- JR.new "AbFileOutputStream" #[l_backupFile])
        return l_outputStream
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Create File"), this, (<- JR.getField this "METHOD_GET_OUTPUT_STREAM"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_backupFile_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_backupPath : JV := (JR.arg jargs 1)
    let mut l_tableName : JV := (JR.arg jargs 2)
    try
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_timeLong : JV := (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])])
        let mut l_time : JV := (<- JR.call l_timeLong "toString_0" #[])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_fileName : JV := (<- JR.concat l_tableName (<- JR.getField this "EXTENSION"))
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_backupPath])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_time])
        let mut l_backupAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SAVING_BACKUP_PATH")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_backupAbPath "toFileSystemString_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "FILE_LABEL")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_BACKUP_FILE")])
            pure ()
        let _ := (<- JR.callStatic "Directory" "create_1" #[l_backupAbPath])
        let mut l_backupFileBak : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.call l_backupAbPath "toFileSystemString_0" #[])])
        let _ := (<- JR.call l_backupFileBak "createNewFile_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "FileUtil" "getInstance_0" #[]) "copy_2" #[l_path, l_backupAbPath])
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField this "METHOD_BACKUP_FILE"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_convertNewLines_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_index : JV := (JR.asI (JV.int 0))
    let mut l_lastIndex : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.lt l_index (<- JR.call l_value "length_0" #[]))) then break
        l_index := (JR.asI (<- JR.call l_value "indexOf_2" #[(<- JR.aget (<- JR.getField this "specialCharArray") (JV.int 0)), l_lastIndex]))
        if JR.truth (<- JR.ne l_index (JV.int (-1))) then
            let mut l_nextLine : JV := (<- JR.call l_value "substring_2" #[l_lastIndex, (<- JR.sub l_index (JV.int 1))])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_nextLine])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "NEW_LINE")])
            l_lastIndex := (JR.asI (<- JR.add l_index (JV.int 1)))
            pure ()
        else
            break
        pure ()
    if JR.truth (<- JR.lt l_lastIndex (<- JR.call l_value "length_0" #[])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_value "substring_2" #[l_lastIndex, (<- JR.call l_value "length_0" #[])])])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_backupTable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abSqlTable : JV := (JR.arg jargs 0)
    let mut l_tableName : JV := (<- JR.call l_abSqlTable "getTableName_0" #[])
    try
        let mut l_count : JV := (JR.asI (JV.int 0))
        let mut l_sqlStatement : JV := (<- JR.concat (<- JR.getField (<- JR.getField this "sqlStrings") "SELECT_ALL_FROM") l_tableName)
        let mut l_path : JV := (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "BACKUP_PATH"))
        if JR.truth (JR.not (<- JR.callStatic "Directory" "create_1" #[(<- JR.new "AbPath" #[l_path])])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "ERROR_CREATING") l_path), this, (<- JR.getField this "METHOD_BACKUP_TABLE")])
                pure ()
            pure ()
        let mut l_rset : JV := (<- JR.call l_abSqlTable "executeSQLStatement_1" #[l_sqlStatement])
        let mut l_rsmd : JV := (<- JR.call l_rset "getMetaData_0" #[])
        let mut l_colNum : JV := (JR.asI (<- JR.call l_rsmd "getColumnCount_0" #[]))
        let mut l_QUERY_START : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringBuilder" #[]) "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "INSERT_INTO")]) "append_1" #[l_tableName]) "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "VALUES")]) "toString_0" #[])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_outputStream : JV := (<- JR.call this "getOutputStream_2" #[l_path, l_tableName])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_QUERY_START])
            if true then
                let mut l_i : JV := (JR.asI (JV.int 1))
                repeat
                    if !(JR.truth (<- JR.lt l_i l_colNum)) then break
                    let mut l_value : JV := (<- JR.call l_rset "getString_1" #[l_i])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "convertNewLines_1" #[l_value])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "SINGLE_QUOTE_COMMA_SEP")])
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_rset "getString_1" #[l_colNum])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "END")])
            let mut l_sqlStatementLine : JV := (<- JR.call l_stringBuffer "toString_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "APPENDING") l_sqlStatementLine), this, (<- JR.getField this "METHOD_BACKUP_TABLE")])
                pure ()
            let _ := (<- JR.call l_outputStream "write_1" #[(<- JR.call l_sqlStatementLine "getBytes_0" #[])])
            pure ()
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_outputStream])
        return (<- JR.concat (<- JR.concat (<- JR.getField this "TABLE_LABEL") l_tableName) (<- JR.getField this "BACKUP_SUCCESS"))
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Backup Table Failed\nSQL Statement"), this, (<- JR.getField this "METHOD_BACKUP_TABLE"), l_e])
                pure ()
            return (<- JR.concat (<- JR.concat (<- JR.getField this "TABLE_LABEL") l_tableName) (JV.str " Backup Failed"))
        else
            throw jex2
    pure JV.null


def m_restoreTable_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abSqlTable : JV := (JR.arg jargs 0)
    let mut l_portion : JV := (JR.arg jargs 1)
    let mut l_tableName : JV := (<- JR.call l_abSqlTable "getTableName_0" #[])
    try
        let mut l_path : JV := (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "BACKUP_PATH"))
        let mut l_current : JV := (JR.asI (<- JR.call (<- JR.call l_portion "getCurrent_0" #[]) "intValue_0" #[]))
        if JR.truth (<- JR.eq l_current (JV.int 0)) then
            if JR.truth (<- JR.callStatic "Directory" "create_1" #[(<- JR.new "AbPath" #[l_path])]) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "ERROR_CREATING") l_path), this, (<- JR.getField this "METHOD_RESTORE_TABLE")])
                    pure ()
                pure ()
            pure ()
        let mut l_backupFile : JV := (<- JR.callStatic "AbFile" "createAbFile_2" #[l_path, (<- JR.concat l_tableName (<- JR.getField this "EXTENSION"))])
        let mut l_bufferedLineReader : JV := (<- JR.new "BufferedLineReader" #[l_backupFile])
        let mut l_size : JV := (JR.asJ (<- JR.call l_bufferedLineReader "getSize_0" #[]))
        let mut l_section : JV := (JR.asJ (<- JR.add (<- JR.div l_size (JR.toJ (<- JR.call (<- JR.call l_portion "getTotal_0" #[]) "intValue_0" #[]))) (JV.long 1)))
        let mut l_start : JV := (JR.asJ (<- JR.mul l_section (JR.toJ l_current)))
        let mut l_end : JV := (JR.asJ (<- JR.add l_start l_section))
        if JR.truth (<- JR.gt l_end l_size) then
            l_end := (JR.asJ l_size)
            pure ()
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "TOTAL_LABEL")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_size])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SECTION_LABEL")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_start])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "DASH")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_end])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_RESTORE_TABLE")])
            pure ()
        let _ := (<- JR.call l_bufferedLineReader "readUpToLines_1" #[l_start])
        let mut l_line : JV := (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
        repeat
            if !(JR.truth (<- JR.cand (<- JR.lt (JR.toJ (<- JR.call l_bufferedLineReader "getCurrent_0" #[])) l_end) (do pure (<- JR.call l_bufferedLineReader "ready_0" #[])))) then break
            l_line := (<- JR.call l_bufferedLineReader "readLine_0" #[])
            if JR.truth (<- JR.gt (<- JR.call l_line "length_0" #[]) (JV.int 1)) then
                let _ := (<- JR.call l_abSqlTable "executeSQLStatement_1" #[l_line])
                pure ()
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "TABLE_LABEL")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_tableName])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "PORTION_RESTORED")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Restore Table Failed\nSQL Statement"), this, (<- JR.getField this "METHOD_RESTORE_TABLE"), l_e])
                pure ()
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "TABLE_LABEL")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_tableName])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Restoration Failed")])
            return (<- JR.call l_stringBuffer "toString_0" #[])
        else
            throw jex3
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbSqlTableUtil",
    javaName := "org.allbinary.logic.communication.sql.AbSqlTableUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("EXTENSION", JV.null), ("END", JV.null), ("SAVING_BACKUP_PATH", JV.null), ("FILE_LABEL", JV.null), ("METHOD_RESTORE_TABLE", JV.null), ("METHOD_BACKUP_TABLE", JV.null), ("METHOD_BACKUP_FILE", JV.null), ("METHOD_GET_OUTPUT_STREAM", JV.null), ("TABLE_CREATION_SUCCESS", JV.null), ("DROPPED_SUCCESS", JV.null), ("SAVING", JV.null), ("APPENDING", JV.null), ("TABLE_LABEL", JV.null), ("BACKUP_SUCCESS", JV.null), ("ERROR_CREATING", JV.null), ("TOTAL_LABEL", JV.null), ("SECTION_LABEL", JV.null), ("DASH", JV.null), ("PORTION_RESTORED", JV.null), ("specialCharArray", JV.null), ("NEW_LINE", JV.null), ("stringUtil", JV.null), ("commonStrings", JV.null), ("commonSeps", JV.null), ("sqlStrings", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getOutputStream_2", #["String", "String"], false, m_getOutputStream_2), 
        ("backupFile_3", #["AbPath", "String", "String"], false, m_backupFile_3), 
        ("convertNewLines_1", #["String"], false, m_convertNewLines_1), 
        ("backupTable_1", #["AbSqlTable"], false, m_backupTable_1), 
        ("restoreTable_2", #["AbSqlTable", "Portion"], false, m_restoreTable_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbSqlTableUtil


