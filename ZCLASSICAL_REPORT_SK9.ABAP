*&---------------------------------------------------------------------*
*& Report YCLASSICAL_REPORT_TASK7
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YCLASSICAL_REPORT_TASK7.

TABLES:MARA,MAKT.

TYPES: BEGIN OF STR_MARA,
        MATNR TYPE MARA-MATNR,
        ERNAM TYPE MARA-ERNAM,
        MTART TYPE MARA-MTART,
        MBRSH TYPE MARA-MBRSH,
        MATKL TYPE MARA-MATKL,
        MEINS TYPE MARA-MEINS,
        MAKTX TYPE MAKT-MAKTX,  "Adding field"
      END OF STR_MARA.

DATA: IT_MARA TYPE TABLE OF STR_MARA,  "Internal table created"
      WA_MARA TYPE STR_MARA.           "Work Area created"

*PARAMETERS: P_MATNR TYPE MARA-MATNR.   "Single Input"

SELECTION-SCREEN BEGIN OF BLOCK B1 WITH FRAME TITLE Text-001.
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
        MARA~MATNR
        ERNAM
        MTART
        MBRSH
        MATKL
        MEINS
        MAKT~MAKTX
        FROM MARA INNER JOIN MAKT ON
        MARA~MATNR = MAKT~MATNR INTO TABLE IT_MARA
        WHERE MARA~MATNR IN P_MATNR.

LOOP AT IT_MARA INTO WA_MARA.
WRITE: / WA_MARA-MATNR,
         10 WA_MARA-ERNAM,
         50 WA_MARA-MTART,
         60 WA_MARA-MBRSH,
         70 WA_MARA-MATNR,
         80 WA_MARA-MEINS.
ENDLOOP.