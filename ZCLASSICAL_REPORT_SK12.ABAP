*&---------------------------------------------------------------------*
*& Report ZCLASSICAL_REPORT_SK12
*&---------------------------------------------------------------------*
REPORT ZCLASSICAL_REPORT_SK12.

TYPES: BEGIN OF STR_LFA1,
         LIFNR TYPE LFA1-LIFNR,
         NAME1 TYPE LFA1-NAME1,
         KTOKK TYPE LFA1-KTOKK,
         LAND1 TYPE LFA1-LAND1,
         REGIO TYPE LFA1-REGIO,
         ORT01 TYPE LFA1-TELF1,
         STRAS TYPE LFA1-STRAS,
         TELF1 TYPE LFA1-TELF1,
         BUKRS TYPE LFB1-BUKRS,
       END OF STR_LFA1.

DATA: IT_LFA1 TYPE TABLE OF STR_LFA1,
      WA_LFA1 TYPE STR_LFA1.

PARAMETERS:P_BUKRS TYPE LFB1-BUKRS OBLIGATORY,
           P_KTOKK TYPE LFA1-KTOKK,
           P_LAND1 TYPE LFA1-LAND1.

TOP-OF-PAGE.

  WRITE: / 'VENDOR MASTER REPORT'.
  ULINE.

  WRITE:  'Vendor No.   :',
         10 'Vendor Name  :',
         20 'Account Group:',
         30 'Country      :',
         50 'Region       :',
         70 'City         :',
         80 'Street       :',
         90 'Telephone    :'.
  ULINE.

START-OF-SELECTION.

  SELECT LFA1~LIFNR
         NAME1
         KTOKK
         LAND1
         REGIO
         ORT01
         STRAS
         TELF1
         LFB1~BUKRS
    FROM LFA1
    INNER JOIN LFB1 ON LFA1~LIFNR = LFB1~LIFNR
    INTO TABLE IT_LFA1
    WHERE LFB1~BUKRS = P_BUKRS AND
          LFA1~KTOKK = P_KTOKK AND
          LFA1~LAND1 = P_LAND1.

*IF IT_LFA1 IS Not INITIAL.
    LOOP AT IT_LFA1 INTO WA_LFA1.

      WRITE: /  WA_LFA1-LIFNR,
         10 WA_LFA1-NAME1,
         20 WA_LFA1-KTOKK,
         30 WA_LFA1-LAND1,
         50 WA_LFA1-REGIO,
         70 WA_LFA1-ORT01,
         80 WA_LFA1-STRAS,
         90 WA_LFA1-TELF1.
    ENDLOOP.