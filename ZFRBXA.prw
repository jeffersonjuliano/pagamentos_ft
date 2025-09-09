//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRBXA
Baixa de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRBXA()
Local aArea := GetArea()
Local cTitulo := "Baixa de Pagamento"
Local dDataPgto := Date()
Local cComprov := Space(50)
Private oDlg, oDataPgto, oComprov

// Verifica permissão
If !FWMVCVldAcesso("ZFRCAD",7)
    Alert("Usuário sem permissão para esta rotina!")
    Return Nil
EndIf

// Verifica se o registro está aprovado
If ZFR->ZFR_STATUS <> "2"
    Alert("Este registro não está aprovado para baixa!")
    Return Nil
EndIf

// Monta tela de baixa
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 000,000 TO 200,400 PIXEL

@ 010,010 SAY "Data do Pagamento:" SIZE 80,10 PIXEL OF oDlg
@ 010,100 MSGET oDataPgto VAR dDataPgto SIZE 80,10 PIXEL OF oDlg

@ 030,010 SAY "Comprovante/Observação:" SIZE 80,10 PIXEL OF oDlg
@ 030,100 MSGET oComprov VAR cComprov SIZE 180,10 PIXEL OF oDlg

@ 060,100 BUTTON "Confirmar" SIZE 50,15 PIXEL OF oDlg ACTION {|| IIf(ValidaBaixa(dDataPgto, cComprov), (oDlg:End(), EfetuaBaixa(dDataPgto, cComprov)), Nil) }
@ 060,160 BUTTON "Cancelar" SIZE 50,15 PIXEL OF oDlg ACTION {|| oDlg:End() }

ACTIVATE MSDIALOG oDlg CENTERED

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaBaixa
Validação dos dados da baixa
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValidaBaixa(dDataPgto, cComprov)
Local lRet := .T.

If Empty(dDataPgto)
    lRet := .F.
    MsgAlert("A data de pagamento é obrigatória!")
ElseIf dDataPgto < ZFR->ZFR_DATA
    lRet := .F.
    MsgAlert("A data de pagamento não pode ser anterior à data do lançamento!")
ElseIf dDataPgto > Date()
    lRet := .F.
    MsgAlert("A data de pagamento não pode ser futura!")
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} EfetuaBaixa
Efetua a baixa do pagamento
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function EfetuaBaixa(dDataPgto, cComprov)
Local lRet := .T.

If MsgYesNo("Confirma a baixa deste pagamento?")
    Begin Transaction
        RecLock("ZFR", .F.)
        ZFR->ZFR_STATUS := "4" // Baixado
        ZFR->ZFR_DSCSTA := "Baixado"
        ZFR->ZFR_DTAPGT := dDataPgto
        ZFR->ZFR_COMPRO := cComprov
        ZFR->ZFR_USRBXA := cUserName
        ZFR->ZFR_DTABXA := DtoC(Date()) + " " + Time()
        MsUnLock()
        
        // Registra log de baixa
        U_ZFRLOG("Baixa", "Pagamento baixado - Data: " + DtoC(dDataPgto) + " - Comprovante: " + AllTrim(cComprov), ZFR->ZFR_COD)
    End Transaction
    
    MsgInfo("Pagamento baixado com sucesso!")
EndIf

Return lRet