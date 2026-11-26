*&---------------------------------------------------------------------*
*& Report ZCLASSICAL_REPORT_TASK5
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZCLASSICAL_REPORT_SK4.

DATA:BKPF.

TYPES: BEGIN OF SDR_BKPF,
         BUKRS TYPE BKPF-BUKRS,
         BELNR TYPE BKPF-BELNR,
         GJAHR TYPE BKPF-GJAHR,
         BLDAT TYPE BKPF-BLDAT,
         USNAM TYPE BKPF-USNAM,
       END OF SDR_BKPF.

DATA:WA_BKPF TYPE SDR_BKPF.

PARAMETERS: P_BUKRS TYPE BKPF-BUKRS.

START-OF-SELECTION.
  SELECT
    BUKRS
    BELNR
    GJAHR
    BLDAT
    USNAM
    FROM BKPF
    INTO CORRESPONDING FIELDS OF WA_BKPF
    WHERE BUKRS = P_BUKRS.

  WRITE: / WA_BKPF-BUKRS,
  WA_BKPF-BELNR,
  WA_BKPF-GJAHR,
  WA_BKPF-BLDAT,
  WA_BKPF-USNAM.

  ENDSELECT.