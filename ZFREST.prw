//-------------------------------------------------------------------
/*/{Protheus.doc} ZFREST
Estorno de Baixa de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFREST()
Local aArea := GetArea()
Local cTitulo := "Estorno de Baixa de Pagamento"
Local cMotivo := Space(100)
Private oDlg, oMotivo

// Verifica permissão
If !FWMVCVldAcesso("ZFRCAD",8)
    Alert("Usuário sem permissão para esta rotina!")
    Return Nil
EndIf

// Verifica se o registro está baixado
If ZFR->ZFR_STATUS <> "4"
    Alert("Este registro não está baixado para estorno!")
    Return Nil
EndIf

// Monta tela de estorno
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 000,000 TO 200,400 PIXEL

@ 010,010 SAY "Motivo do Estorno:" SIZE 80,10 PIXEL OF oDlg
@ 020,010 GET oMotivo VAR cMotivo SIZE 180,40 PIXEL OF oDlg MULTILINE

@ 070,100 BUTTON "Confirmar" SIZE 50,15 PIXEL OF oDlg ACTION {|| IIf(ValidaEstorno(cMotivo), (oDlg:End(), EfetuaEstorno(cMotivo)), Nil) }
@ 070,160 BUTTON "Cancelar" SIZE 50,15 PIXEL OF oDlg ACTION {|| oDlg:End() }

ACTIVATE MSDIALOG oDlg CENTERED

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaEstorno
Validação dos dados do estorno
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValidaEstorno(cMotivo)
Local lRet := .T.

If Empty(AllTrim(cMotivo))
    lRet := .F.
    MsgAlert("O motivo do estorno é obrigatório!")
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} EfetuaEstorno
Efetua o estorno da baixa
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function EfetuaEstorno(cMotivo)
Local lRet := .T.

If MsgYesNo("Confirma o estorno da baixa deste pagamento?")
    Begin Transaction
        RecLock("ZFR", .F.)
        ZFR->ZFR_STATUS := "2" // Volta para Aprovado
        ZFR->ZFR_DSCSTA := "Aprovado"
        ZFR->ZFR_DTAPGT := CtoD("") // Limpa data de pagamento
        ZFR->ZFR_COMPRO := "" // Limpa comprovante
        ZFR->ZFR_USRBXA := "" // Limpa usuário de baixa
        ZFR->ZFR_DTABXA := "" // Limpa data/hora de baixa
        MsUnLock()
        
        // Registra log de estorno
        U_ZFRLOG("Estorno", "Estorno de baixa - Motivo: " + AllTrim(cMotivo), ZFR->ZFR_COD)
    End Transaction
    
    MsgInfo("Estorno de baixa realizado com sucesso!")
EndIf

Return lRet