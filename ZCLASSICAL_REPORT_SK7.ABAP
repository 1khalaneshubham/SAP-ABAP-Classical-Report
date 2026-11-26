*&---------------------------------------------------------------------*
*& Report ZCLASSICAL_REPORT_TASK_2
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZCLASSICAL_REPORT_TASK_2.

TABLES:MARA.

TYPES: BEGIN OF SKSTR_MARA,
         MATNR TYPE MARA-MATNR,
         ERNAM TYPE MARA-ERNAM,
         MTART TYPE MARA-MTART,
         MBRSH TYPE MARA-MBRSH,
         MATKL TYPE MARA-MATKL,
         MEINS TYPE MARA-MEINS,
       END OF SKSTR_MARA.

DATA: IT_MARA TYPE TABLE OF SKSTR_MARA,
      WA_MARA TYPE SKSTR_MARA.

PARAMETERS: P_MATNR TYPE MARA-MATNR.

TOP-OF-PAGE.
  WRITE: 'MATERIAL NO',
         10 'DISCRIPTION',
         40 'USER NO',
         50 'MAT TYPE',
         60 'IND SEC',
         70 'MAT GRUP'.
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
    WHERE MATNR = P_MATNR.

  LOOP AT IT_MARA INTO WA_MARA.
    WRITE: / WA_MARA-MATNR,
             10 WA_MARA-ERNAM,
             40 WA_MARA-MTART,
             50 WA_MARA-MBRSH,
             60 WA_MARA-MATNR,
             70 WA_MARA-MEINS.
  ENDLOOP.