//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRAPR
Aprovação/Rejeição de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRAPR()
Local aArea := GetArea()
Local cTitulo := "Aprovação/Rejeição de Pagamento"
Local nOpcao := 0
Local cMotivo := Space(100)
Private oDlg, oMotivo

// Verifica permissão
If !FWMVCVldAcesso("ZFRCAD",6)
    Alert("Usuário sem permissão para esta rotina!")
    Return Nil
EndIf

// Verifica se o registro está pendente
If ZFR->ZFR_STATUS <> "1"
    Alert("Este registro não está pendente de aprovação!")
    Return Nil
EndIf

// Monta tela de aprovação/rejeição
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 000,000 TO 200,400 PIXEL

@ 010,010 SAY "Deseja aprovar ou rejeitar este pagamento?" SIZE 180,10 PIXEL OF oDlg
@ 030,010 SAY "Motivo (obrigatório para rejeição):" SIZE 180,10 PIXEL OF oDlg
@ 040,010 GET oMotivo VAR cMotivo SIZE 180,40 PIXEL OF oDlg MULTILINE

@ 090,050 BUTTON "Aprovar" SIZE 50,15 PIXEL OF oDlg ACTION {|| nOpcao := 1, oDlg:End() }
@ 090,110 BUTTON "Rejeitar" SIZE 50,15 PIXEL OF oDlg ACTION {|| nOpcao := 2, oDlg:End() }
@ 090,170 BUTTON "Cancelar" SIZE 50,15 PIXEL OF oDlg ACTION {|| nOpcao := 0, oDlg:End() }

ACTIVATE MSDIALOG oDlg CENTERED

// Processa a opção escolhida
If nOpcao == 1 // Aprovar
    If MsgYesNo("Confirma a APROVAÇÃO deste pagamento?")
        RecLock("ZFR", .F.)
        ZFR->ZFR_STATUS := "2" // Aprovado
        ZFR->ZFR_DSCSTA := "Aprovado"
        ZFR->ZFR_USRAPR := cUserName
        ZFR->ZFR_DTAAPR := DtoC(Date()) + " " + Time()
        MsUnLock()
        
        // Registra log de aprovação
        U_ZFRLOG("Aprovação", "Pagamento aprovado", ZFR->ZFR_COD)
        
        MsgInfo("Pagamento aprovado com sucesso!")
    EndIf
ElseIf nOpcao == 2 // Rejeitar
    If Empty(AllTrim(cMotivo))
        Alert("É necessário informar o motivo da rejeição!")
    Else
        If MsgYesNo("Confirma a REJEIÇÃO deste pagamento?")
            RecLock("ZFR", .F.)
            ZFR->ZFR_STATUS := "3" // Rejeitado
            ZFR->ZFR_DSCSTA := "Rejeitado"
            ZFR->ZFR_USRAPR := cUserName
            ZFR->ZFR_DTAAPR := DtoC(Date()) + " " + Time()
            MsUnLock()
            
            // Registra log de rejeição
            U_ZFRLOG("Rejeição", "Pagamento rejeitado: " + AllTrim(cMotivo), ZFR->ZFR_COD)
            
            MsgInfo("Pagamento rejeitado com sucesso!")
        EndIf
    EndIf
EndIf

RestArea(aArea)
Return Nil