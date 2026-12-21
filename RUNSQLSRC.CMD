             CMD        PROMPT('Run SQL Action from Qry Source')
             PARM       KWD(SRCFILE) TYPE(QUAL1) MIN(1) MAX(1) +
                          PROMPT('SQL source file' 2)
             PARM       KWD(SRCMBR) TYPE(*CHAR) LEN(10) +
                          SPCVAL((*NONE *NONE)) MIN(1) EXPR(*YES) +
                          CASE(*MONO) PROMPT('Source member' 3)
             PARM       KWD(IFSFILE) TYPE(*CHAR) LEN(255) DFT(*NONE) +
                          SPCVAL((*NONE ' ')) MAX(1) PROMPT('SQL +
                          IFS source file' 4)
             PARM       KWD(PARMS) TYPE(*CHAR) LEN(100) RSTD(*NO) +
                          MAX(30) EXPR(*YES) CASE(*MIXED) +
                          INLPMTLEN(32) PROMPT('SQL placeholder +
                          parm name' 5)
             PARM       KWD(PARMVALS) TYPE(*CHAR) LEN(100) RSTD(*NO) +
                          MAX(30) EXPR(*YES) CASE(*MIXED) +
                          INLPMTLEN(32) PROMPT('SQL parm +
                          replacement value' 6)
             PARM       KWD(PROMPT) TYPE(*CHAR) LEN(4) RSTD(*YES) +
                          DFT(*NO) VALUES(*NO *YES) MIN(0) MAX(1) +
                          PROMPT('Prompt RUNSQL' 7)
             PARM       KWD(DLTTMPSRC) TYPE(*CHAR) LEN(4) RSTD(*YES) +
                          DFT(*YES) VALUES(*NO *YES) MIN(0) MAX(1) +
                          PROMPT('Delete temp source file after' 8)
             PARM       KWD(COMMIT) TYPE(*CHAR) LEN(5) RSTD(*YES) +
                          DFT(*NONE) VALUES(*CHG *UR *CS *ALL *RS +
                          *NONE *NC *RR) MIN(0) MAX(1) +
                          PROMPT('Committment control' 9)
             PARM       KWD(NAMING) TYPE(*CHAR) LEN(4) RSTD(*YES) +
                          DFT(*SYS) VALUES(*SYS *SQL) MIN(0) MAX(1) +
                          PROMPT('Naming' 10)
             PARM       KWD(OPTION) TYPE(*CHAR) LEN(10) RSTD(*YES) +
                          DFT(*LIST) VALUES(*LIST *NOSRC *ERRLIST +
                          *NOLIST) MIN(0) MAX(1) PROMPT('Source +
                          listing options' 11)
             PARM       KWD(OUTPUT) TYPE(*CHAR) LEN(10) RSTD(*YES) +
                          DFT(*NONE) VALUES(*ERROR *NOLIST *MSG +
                          *PRINT *NONE) MIN(0) MAX(1) +
                          PROMPT('Listing output' 12)
             PARM       KWD(SECLVLTXT) TYPE(*CHAR) LEN(4) RSTD(*YES) +
                          DFT(*YES) VALUES(*YES *NO) MIN(0) MAX(1) +
                          PROMPT('Second level text' 13)
             PARM       KWD(DSPOUTPUT) TYPE(*CHAR) LEN(4) +
                          RSTD(*YES) DFT(*NO) VALUES(*NO *YES) +
                          MIN(0) MAX(1) PROMPT('Display output +
                          output report' 14)
             PARM       KWD(DLTCMTLINE) TYPE(*CHAR) LEN(4) +
                          RSTD(*YES) DFT(*YES) VALUES(*NO *YES) +
                          MIN(0) MAX(1) PROMPT('Del comment line +
                          from temp src' 15)
             PARM       KWD(DSPTMPSRC) TYPE(*CHAR) LEN(4) RSTD(*YES) +
                          DFT(*NO) VALUES(*NO *YES) MIN(0) MAX(1) +
                          PROMPT('Display temp source member' 16)
             PARM       KWD(PRTTMPSRC) TYPE(*CHAR) LEN(4) RSTD(*YES) +
                          DFT(*NO) VALUES(*NO *YES) MIN(0) MAX(1) +
                          PROMPT('Print temp source member' 17)
             PARM       KWD(SPLF) TYPE(*CHAR) LEN(10) +
                          DFT(RUNSQLSRCP) SPCVAL((*SRCMBR *SRCMBR)) +
                          MIN(0) MAX(1) PROMPT('Print source spool +
                          file name' 18)
             PARM       KWD(USRDTA) TYPE(*CHAR) LEN(10) +
                          DFT(*SRCMBR) SPCVAL((*SRCMBR *SRCMBR)) +
                          MIN(0) MAX(1) PROMPT('Print source user +
                          data' 19)
             PARM       KWD(USRDFNDTA) TYPE(*CHAR) LEN(255) +
                          DFT(*SRCMBR) SPCVAL((*SRCMBR *SRCMBR)) +
                          MIN(0) MAX(1) CASE(*MIXED) PROMPT('Print +
                          user defined data' 20)
             PARM       KWD(PRTOUTQ) TYPE(QUAL3) MIN(1) +
                          PROMPT('Print to outq' 21)
             PARM       KWD(SQLLOC) TYPE(*CHAR) LEN(10) RSTD(*YES) +
                          DFT(*SRCMBR) VALUES(*SRCMBR *IFSFILE) +
                          MIN(0) MAX(1) PROMPT('SQL source from +
                          location type' 1)
 QUAL3:      QUAL       TYPE(*NAME) LEN(10) DFT(*SAME) +
                          SPCVAL((*SAME)) EXPR(*YES)
             QUAL       TYPE(*NAME) LEN(10) DFT(*LIBL) +
                          SPCVAL((*LIBL)) EXPR(*YES) PROMPT('Library')
 QUAL2:      QUAL       TYPE(*NAME) LEN(10) DFT(SQLTMP0001) EXPR(*YES)
             QUAL       TYPE(*NAME) LEN(10) DFT(QTEMP) EXPR(*YES) +
                          PROMPT('Library')
 QUAL1:      QUAL       TYPE(*NAME) LEN(10) SPCVAL((*NONE *NONE)) +
                          MIN(1) EXPR(*YES)
             QUAL       TYPE(*NAME) LEN(10) DFT(*LIBL) SPCVAL((*LIBL +
                          *LIBL)) EXPR(*YES) PROMPT('Library')
