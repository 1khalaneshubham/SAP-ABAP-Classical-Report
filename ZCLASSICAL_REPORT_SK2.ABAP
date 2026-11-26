*&---------------------------------------------------------------------*
*& Report ZCLASSICAL_REPORT_TASK3
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZCLASSICAL_REPORT_SK2.

TABLES:MARA.

TYPES: BEGIN OF STR_MARA,
         MATNR TYPE MARA-MATNR,
         ERNAM TYPE MARA-ERNAM,
         MTART TYPE MARA-MTART,
         MBRSH TYPE MARA-MBRSH,
         MATKL TYPE MARA-MATKL,
         MEINS TYPE MARA-MEINS,
       END OF STR_MARA.

TYPES: BEGIN OF STR_MAKT,
         MATNR TYPE MAKT-MATNR,
         MAKTX TYPE MAKT-MAKTX,
       END OF STR_MAKT.


DATA: IT_MARA TYPE TABLE OF STR_MARA,
      WA_MARA TYPE STR_MARA,
      WA_MAKT TYPE STR_MAKT.


SELECT-OPTIONS: P_MATNR FOR MARA-MATNR.

TOP-OF-PAGE.
  WRITE: 'MATERIAL NO',
         10 'DISCRIPTION',
         40 'USER NO',
         50 'MAT TYPE',
         60 'IND SEC',
         70 'MAT GRUP',
         80 'UNIT'.
  ULINE.

START-OF-SELECTION.

  SELECT
   MATNR
   ERNAM
   MTART
   MBRSH
   MATKL
   MEINS
   FROM MARA INTO TABLE IT_MARA
   WHERE MATNR IN P_MATNR.

  SELECT SINGLE
    MATNR
    MAKTX
    FROM MAKT INTO WA_MAKT
    WHERE MATNR = WA_MARA.

  LOOP AT IT_MARA INTO WA_MARA.

    SELECT SINGLE
        MATNR
        MAKTX
        FROM MAKT INTO WA_MAKT
        WHERE MATNR = WA_MARA-MATNR.

    WRITE: / WA_MARA-MATNR,
             10 WA_MAKT-MAKTX,
             50 WA_MARA-MTART,
             60 WA_MARA-MBRSH,
             70 WA_MARA-MATNR,
             80 WA_MARA-MEINS.
    CLEAR WA_MAKT.
  ENDLOOP.