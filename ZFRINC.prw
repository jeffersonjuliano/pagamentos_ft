//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRINC
Inclusão de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRINC()
Local aArea := GetArea()
Local nOpc := 3 // Inclusão
Local aButtons := {}
Local cTitulo := "Inclusão de Pagamento de Freelancer"
Local lOk := .T.
Private oDlg, oGet
Private aHeader := {}
Private aCols := {}
Private aAux := {}
Private nUsado := 0
Private cAlias := "ZFR"

// Verifica permissão
If !FWMVCVldAcesso("ZFRCAD",nOpc)
    Alert("Usuário sem permissão para esta rotina!")
    Return Nil
EndIf

// Monta tela de inclusão
RegToMemory("ZFR", .T.)

// Inicializa campos
M->ZFR_FILIAL := xFilial("ZFR")
M->ZFR_COD := GetSXENum("ZFR", "ZFR_COD")
M->ZFR_DATA := dDataBase
M->ZFR_STATUS := "1" // Pendente
M->ZFR_DSCSTA := "Pendente"
M->ZFR_USRINC := cUserName
M->ZFR_DTAINC := DtoC(Date()) + " " + Time()

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 000,000 TO 600,800 PIXEL

oGet := MSGetDados():New(001,001,280,400,nOpc,"U_ZFRLINOK","U_ZFRTUDOK","+ZFR_COD",.T.)
oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| lOk:=U_ZFRTUDOK(), IIf(lOk,(oDlg:End(),U_ZFRGRAVA(nOpc)),Nil)}, {|| oDlg:End()},, aButtons) CENTERED

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRLINOK
Validação de linha
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRLINOK()
Local lRet := .T.
Local dData := aCols[n, GdFieldPos("ZFR_DATA")]
Local cRecobr := aCols[n, GdFieldPos("ZFR_RECOBR")]

// Verifica se já existe lançamento para este atendente na mesma data
If !Empty(cRecobr) .And. !Empty(dData)
    cQuery := "SELECT COUNT(*) AS TOTAL FROM " + RetSqlName("ZFR") + " "
    cQuery += "WHERE ZFR_FILIAL = '" + xFilial("ZFR") + "' "
    cQuery += "AND ZFR_RECOBR = '" + cRecobr + "' "
    cQuery += "AND ZFR_DATA = '" + DtoS(dData) + "' "
    cQuery += "AND D_E_L_E_T_ = ' ' "
    
    If nOpc == 4 // Alteração
        cQuery += "AND ZFR_COD <> '" + M->ZFR_COD + "' "
    EndIf
    
    If Select("TMP") > 0
        TMP->(DbCloseArea())
    EndIf
    
    DbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), "TMP", .F., .T.)
    
    If TMP->TOTAL > 0
        lRet := .F.
        MsgAlert("Já existe um pagamento para este atendente nesta data!")
    EndIf
    
    TMP->(DbCloseArea())
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRTUDOK
Validação de todos os dados
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRTUDOK()
Local lRet := .T.

// Validações gerais
If Empty(M->ZFR_RECOB)
    lRet := .F.
    MsgAlert("O campo RE do funcionário coberto é obrigatório!")
ElseIf Empty(M->ZFR_RECOBR)
    lRet := .F.
    MsgAlert("O campo RE do funcionário que fez a cobertura é obrigatório!")
ElseIf Empty(M->ZFR_VALOR) .Or. M->ZFR_VALOR <= 0
    lRet := .F.
    MsgAlert("O valor deve ser maior que zero!")
ElseIf Empty(M->ZFR_DATA)
    lRet := .F.
    MsgAlert("A data de lançamento é obrigatória!")
ElseIf Empty(M->ZFR_PSTORG)
    lRet := .F.
    MsgAlert("O posto de origem é obrigatório!")
ElseIf Empty(M->ZFR_PSTCOB)
    lRet := .F.
    MsgAlert("O posto de cobertura é obrigatório!")
ElseIf Empty(M->ZFR_MOTIVO)
    lRet := .F.
    MsgAlert("O motivo da cobertura é obrigatório!")
ElseIf Empty(M->ZFR_FORPAG)
    lRet := .F.
    MsgAlert("A forma de pagamento é obrigatória!")
EndIf

// Validação específica para cartão Alelo
If M->ZFR_FORPAG == "AL" .And. Empty(M->ZFR_NUMALC)
    lRet := .F.
    MsgAlert("Para pagamento via cartão Alelo, o número do cartão é obrigatório!")
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRGRAVA
Gravação dos dados
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRGRAVA(nOpc)
Local aArea := GetArea()
Local lRet := .T.

Begin Transaction
    If nOpc == 3 // Inclusão
        RecLock("ZFR", .T.)
        ZFR->ZFR_FILIAL := xFilial("ZFR")
        ZFR->ZFR_COD := M->ZFR_COD
        ZFR->ZFR_RECOB := M->ZFR_RECOB
        ZFR->ZFR_NOMCOB := M->ZFR_NOMCOB
        ZFR->ZFR_FUNCAO := M->ZFR_FUNCAO
        ZFR->ZFR_VALOR := M->ZFR_VALOR
        ZFR->ZFR_DATA := M->ZFR_DATA
        ZFR->ZFR_PERINI := M->ZFR_PERINI
        ZFR->ZFR_PERFIM := M->ZFR_PERFIM
        ZFR->ZFR_SOLICI := M->ZFR_SOLICI
        ZFR->ZFR_RECOBR := M->ZFR_RECOBR
        ZFR->ZFR_NOMCBR := M->ZFR_NOMCBR
        ZFR->ZFR_PSTORG := M->ZFR_PSTORG
        ZFR->ZFR_DSCORG := M->ZFR_DSCORG
        ZFR->ZFR_PSTCOB := M->ZFR_PSTCOB
        ZFR->ZFR_DSCCOB := M->ZFR_DSCCOB
        ZFR->ZFR_HORENT := M->ZFR_HORENT
        ZFR->ZFR_HORSAI := M->ZFR_HORSAI
        ZFR->ZFR_MOTIVO := M->ZFR_MOTIVO
        ZFR->ZFR_DSCMOT := M->ZFR_DSCMOT
        ZFR->ZFR_STATUS := M->ZFR_STATUS
        ZFR->ZFR_DSCSTA := M->ZFR_DSCSTA
        ZFR->ZFR_FORPAG := M->ZFR_FORPAG
        ZFR->ZFR_DSCFOR := M->ZFR_DSCFOR
        ZFR->ZFR_NUMALC := M->ZFR_NUMALC
        ZFR->ZFR_ANEXO := M->ZFR_ANEXO
        ZFR->ZFR_USRINC := cUserName
        ZFR->ZFR_DTAINC := DtoC(Date()) + " " + Time()
        MsUnLock()
        
        ConfirmSX8()
    ElseIf nOpc == 4 // Alteração
        RecLock("ZFR", .F.)
        ZFR->ZFR_RECOB := M->ZFR_RECOB
        ZFR->ZFR_NOMCOB := M->ZFR_NOMCOB
        ZFR->ZFR_FUNCAO := M->ZFR_FUNCAO
        ZFR->ZFR_VALOR := M->ZFR_VALOR
        ZFR->ZFR_DATA := M->ZFR_DATA
        ZFR->ZFR_PERINI := M->ZFR_PERINI
        ZFR->ZFR_PERFIM := M->ZFR_PERFIM
        ZFR->ZFR_SOLICI := M->ZFR_SOLICI
        ZFR->ZFR_RECOBR := M->ZFR_RECOBR
        ZFR->ZFR_NOMCBR := M->ZFR_NOMCBR
        ZFR->ZFR_PSTORG := M->ZFR_PSTORG
        ZFR->ZFR_DSCORG := M->ZFR_DSCORG
        ZFR->ZFR_PSTCOB := M->ZFR_PSTCOB
        ZFR->ZFR_DSCCOB := M->ZFR_DSCCOB
        ZFR->ZFR_HORENT := M->ZFR_HORENT
        ZFR->ZFR_HORSAI := M->ZFR_HORSAI
        ZFR->ZFR_MOTIVO := M->ZFR_MOTIVO
        ZFR->ZFR_DSCMOT := M->ZFR_DSCMOT
        ZFR->ZFR_FORPAG := M->ZFR_FORPAG
        ZFR->ZFR_DSCFOR := M->ZFR_DSCFOR
        ZFR->ZFR_NUMALC := M->ZFR_NUMALC
        ZFR->ZFR_ANEXO := M->ZFR_ANEXO
        ZFR->ZFR_USRALT := cUserName
        ZFR->ZFR_DTAALT := DtoC(Date()) + " " + Time()
        MsUnLock()
    EndIf
End Transaction

RestArea(aArea)
Return lRet