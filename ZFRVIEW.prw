//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRVIEW
Visualização de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRVIEW()
Local aArea := GetArea()
Local nOpc := 2 // Visualização
Local aButtons := {}
Local cTitulo := "Visualização de Pagamento de Freelancer"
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

// Monta tela de visualização
RegToMemory("ZFR", .F.)

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 000,000 TO 600,800 PIXEL

oGet := MSGetDados():New(001,001,280,400,nOpc,"U_ZFRLINOK","U_ZFRTUDOK","+ZFR_COD",.T.)
oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| oDlg:End()}, {|| oDlg:End()},, aButtons) CENTERED

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRALT
Alteração de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRALT()
Local aArea := GetArea()
Local nOpc := 4 // Alteração
Local aButtons := {}
Local cTitulo := "Alteração de Pagamento de Freelancer"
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

// Verifica se o registro está pendente
If ZFR->ZFR_STATUS <> "1"
    Alert("Só é possível alterar registros com status Pendente!")
    Return Nil
EndIf

// Monta tela de alteração
RegToMemory("ZFR", .F.)

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 000,000 TO 600,800 PIXEL

oGet := MSGetDados():New(001,001,280,400,nOpc,"U_ZFRLINOK","U_ZFRTUDOK","+ZFR_COD",.T.)
oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| lOk:=U_ZFRTUDOK(), IIf(lOk,(oDlg:End(),U_ZFRGRAVA(nOpc)),Nil)}, {|| oDlg:End()},, aButtons) CENTERED

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ZFREXC
Exclusão de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFREXC()
Local aArea := GetArea()

// Verifica permissão
If !FWMVCVldAcesso("ZFRCAD",5)
    Alert("Usuário sem permissão para esta rotina!")
    Return Nil
EndIf

// Verifica se o registro está pendente
If ZFR->ZFR_STATUS <> "1"
    Alert("Só é possível excluir registros com status Pendente!")
    Return Nil
EndIf

// Confirma a exclusão
If MsgYesNo("Confirma a exclusão deste pagamento?")
    Begin Transaction
        // Registra log de exclusão
        U_ZFRLOG("Exclusão", "Pagamento excluído", ZFR->ZFR_COD)
        
        // Exclui o registro
        RecLock("ZFR", .F.)
        dbDelete()
        MsUnLock()
    End Transaction
    
    MsgInfo("Pagamento excluído com sucesso!")
EndIf

RestArea(aArea)
Return Nil