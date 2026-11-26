*&---------------------------------------------------------------------*
*& Report ZCLASSICAL_REPORT_SK11
*&---------------------------------------------------------------------*
REPORT ZCLASSICAL_REPORT_SK11.

TABLES: MARA.

TYPES: BEGIN OF STR_MARA,
         MATNR TYPE MARA-MATNR,
         ERSDA TYPE MARA-ERSDA,
         ERNAM TYPE MARA-ERNAM,
         MTART TYPE MARA-MTART,
         MBRSH TYPE MARA-MBRSH,
       END OF STR_MARA.

DATA:WA_MARA TYPE STR_MARA.

PARAMETERS:P_MATNR TYPE MARA-MATNR.

TOP-OF-PAGE.
  WRITE:  'Material Number',
          10 'Created On',
          30 'Name of Person Who Created the Object',
          60 'Material Type',
          80 'Industry Sector'.
  ULINE.

START-OF-SELECTION.
  SELECT SINGLE MATNR,ERSDA,ERNAM,MTART,MBRSH
    FROM MARA INTO @WA_MARA
    WHERE MATNR = @P_MATNR.

  WRITE: / WA_MARA-MATNR,
  10 WA_MARA-ERSDA,
  30 WA_MARA-ERNAM,
  60 WA_MARA-MTART,
  80 WA_MARA-MBRSH.