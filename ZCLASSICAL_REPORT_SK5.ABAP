*&---------------------------------------------------------------------*
*& Report ZCLASSICAL_REPORT_TASK6
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZCLASSICAL_REPORT_TASK6.

TABLES:EKKO.

TYPES: BEGIN OF ST_EKKO,
*        EKKO
        EBELN     TYPE EKKO-EBELN,
        LPONR     TYPE EKKO-LPONR,
        BSTYP     TYPE EKKO-BSTYP,
        BSART     TYPE EKKO-BSART,
*        EKPO
        MATKL     TYPE EKPO-MATKL,
        EBELP     TYPE EKPO-EBELP,
        LOEKZ     TYPE EKPO-LOEKZ,
*        LFA1
        LIFNR     TYPE LFA1-LIFNR,
*        ADRC
       ADDRNUMBER TYPE ADRC-ADDRNUMBER,
*        ADR6
        SMTP_ADDR  TYPE ADR6-SMTP_ADDR,
*        T001
        BUKRS     TYPE T001-BUKRS,
      END OF ST_EKKO.

DATA: IT_EKKO TYPE TABLE OF ST_EKKO,
      WA_EKKO TYPE ST_EKKO.

PARAMETERS: P_EBELN TYPE EKKO-EBELN.

START-OF-SELECTION.
  SELECT
    EBELN
    LPONR
    BSTYP
    BSART
    EKKP~MATKL
    EBELP
    LOEKZ
    LIFNR
    DDRNUMBER
    SMTP_ADDR
    BUKRS
    FROM EKKO INTO TABLE IT_EKKO
    WHERE EBELN IN P_MATNR.

  LOOP AT IT_EKKO INTO WA_MARA.

    WRITE: / WA_EKKO-EBELN,
             WA_EKKO-LPONR,
              WA_EKKO-BSTYP,
               WA_EKKO-MATKL,
               WA_EKKO-EBELP,
                WA_EKKO-LOEKZ,
                 WA_EKKO-DDRNUMBER,
                  WA_EKKO-SMTP_ADDR,
                  WA_EKKO-BUKRS.
    CLEAR: WA_EKKO.
  ENDLOOP.

*  IT Working : *