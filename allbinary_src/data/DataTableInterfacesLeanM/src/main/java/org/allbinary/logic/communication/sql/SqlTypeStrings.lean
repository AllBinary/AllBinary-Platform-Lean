-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SqlTypeStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "CHAR_COLUMN" (JV.str "VARCHAR")
    JR.setField this "INT_COLUMN" (JV.str "VARCHAR")
    JR.setField this "MAX_SIZE" (JV.str "(255)")
    JR.setField this "SIXTY_SIZE" (JV.str "(60)")
    JR.setField this "NOT_NULL" (JV.str "NOT NULL")
    JR.setField this "ONE_SIZE" (JV.str "(1)")
    JR.setField this "TWO_SIZE" (JV.str "(2)")
    JR.setField this "THREE_SIZE" (JV.str "(3)")
    JR.setField this "SIX_SIZE" (JV.str "(6)")
    JR.setField this "ELEVEN_SIZE" (JV.str "(11)")
    JR.setField this "TWELVE_SIZE" (JV.str "(12)")
    JR.setField this "ONE_KB_CHAR_COLUMN" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.getField this "CHAR_COLUMN")]) "append_1" #[(JV.str "(1024)")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA_SEP")]) "toString_0" #[])
    JR.setField this "MAX_CHAR_COLUMN" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.getField this "CHAR_COLUMN")]) "append_1" #[(<- JR.getField this "MAX_SIZE")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA_SEP")]) "toString_0" #[])
    JR.setField this "MAX_CHAR_COLUMN_NOT_NULL" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.getField this "CHAR_COLUMN")]) "append_1" #[(<- JR.getField this "MAX_SIZE")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.getField this "NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA_SEP")]) "toString_0" #[])
    JR.setField this "SIXTY_CHAR_COLUMN_NOT_NULL" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.getField this "CHAR_COLUMN")]) "append_1" #[(<- JR.getField this "SIXTY_SIZE")]) "append_1" #[(<- JR.getField this "NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA_SEP")]) "toString_0" #[])
    JR.setField this "ONE_CHAR_COLUMN_NOT_NULL" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.getField this "CHAR_COLUMN")]) "append_1" #[(<- JR.getField this "ONE_SIZE")]) "append_1" #[(<- JR.getField this "NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA_SEP")]) "toString_0" #[])
    JR.setField this "SIX_CHAR_COLUMN_NOT_NULL" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.getField this "CHAR_COLUMN")]) "append_1" #[(<- JR.getField this "SIX_SIZE")]) "append_1" #[(<- JR.getField this "NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA_SEP")]) "toString_0" #[])
    JR.setField this "TWELVE_CHAR_COLUMN_NOT_NULL" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.getField this "CHAR_COLUMN")]) "append_1" #[(<- JR.getField this "TWELVE_SIZE")]) "append_1" #[(<- JR.getField this "NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA_SEP")]) "toString_0" #[])
    JR.setField this "TWO_INT_NOT_NULL" (JV.str " INT(2) NOT NULL, ")
    JR.setField this "THREE_INT_NOT_NULL" (JV.str " INT(3) NOT NULL, ")
    JR.setField this "FOUR_INT_NOT_NULL" (JV.str " INT(4) NOT NULL, ")
    JR.setField this "MAX_INT_NOT_NULL" (JV.str " INT(11) NOT NULL, ")
    JR.setField this "MAX_INT_UNSIGNED" (JV.str " INT(11) UNSIGNED, ")
    JR.setField this "MAX_INT_UNSIGNED_NOT_NULL" (JV.str " INT(11) UNSIGNED NOT NULL, ")
    JR.setField this "MAX_BIG_INT_NOT_NULL" (JV.str " BIGINT(19) NOT NULL, ")
    JR.setField this "MAX_BIG_INT_UNSIGNED" (JV.str " BIGINT(19) UNSIGNED, ")
    JR.setField this "MAX_BIG_INT_UNSIGNED_NOT_NULL" (JV.str " BIGINT(19) UNSIGNED NOT NULL, ")
    JR.setField this "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL" (JV.str " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,")
    JR.setField this "LONG_BLOB" (JV.str " LONGBLOB, ")
    JR.setField this "BLOB" (JV.str " BLOB, ")
    JR.setField this "BLOB_NOT_NULL" (JV.str " BLOB NOT NULL, ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SqlTypeStrings" "instance" (<- JR.new "SqlTypeStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SqlTypeStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SqlTypeStrings",
    javaName := "org.allbinary.logic.communication.sql.SqlTypeStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("CHAR_COLUMN", JV.null), ("INT_COLUMN", JV.null), ("MAX_SIZE", JV.null), ("SIXTY_SIZE", JV.null), ("NOT_NULL", JV.null), ("ONE_SIZE", JV.null), ("TWO_SIZE", JV.null), ("THREE_SIZE", JV.null), ("SIX_SIZE", JV.null), ("ELEVEN_SIZE", JV.null), ("TWELVE_SIZE", JV.null), ("ONE_KB_CHAR_COLUMN", JV.null), ("MAX_CHAR_COLUMN", JV.null), ("MAX_CHAR_COLUMN_NOT_NULL", JV.null), ("SIXTY_CHAR_COLUMN_NOT_NULL", JV.null), ("ONE_CHAR_COLUMN_NOT_NULL", JV.null), ("SIX_CHAR_COLUMN_NOT_NULL", JV.null), ("TWELVE_CHAR_COLUMN_NOT_NULL", JV.null), ("TWO_INT_NOT_NULL", JV.null), ("THREE_INT_NOT_NULL", JV.null), ("FOUR_INT_NOT_NULL", JV.null), ("MAX_INT_NOT_NULL", JV.null), ("MAX_INT_UNSIGNED", JV.null), ("MAX_INT_UNSIGNED_NOT_NULL", JV.null), ("MAX_BIG_INT_NOT_NULL", JV.null), ("MAX_BIG_INT_UNSIGNED", JV.null), ("MAX_BIG_INT_UNSIGNED_NOT_NULL", JV.null), ("MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL", JV.null), ("LONG_BLOB", JV.null), ("BLOB", JV.null), ("BLOB_NOT_NULL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SqlTypeStrings


