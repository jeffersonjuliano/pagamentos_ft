//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRLOG
Registro de Log de Operações
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRLOG(cOperacao, cDescricao, cCodigo)
Local aArea := GetArea()
Local cAlias := "ZFL" // Tabela de Log
Local cChave := GetSXENum("ZFL", "ZFL_COD")

// Verifica se a tabela de log existe
If !SX2->(dbSeek("ZFL"))
    MsgAlert("Tabela de log (ZFL) não encontrada!")
    Return Nil
EndIf

// Grava o log
RecLock("ZFL", .T.)
ZFL->ZFL_FILIAL := xFilial("ZFL")
ZFL->ZFL_COD := cChave
ZFL->ZFL_DATA := Date()
ZFL->ZFL_HORA := Time()
ZFL->ZFL_USER := cUserName
ZFL->ZFL_OPER := cOperacao
ZFL->ZFL_DESC := cDescricao
ZFL->ZFL_CODREF := cCodigo
MsUnLock()

// Confirma numeração
ConfirmSX8()

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ZFLCAD
Consulta de Log de Operações
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFLCAD()
Local oBrowse
Local cFiltro := ""
Private aRotina := {}

// Verifica permissão de administrador
If !IsAdmin()
    Alert("Usuário sem permissão para esta rotina!")
    Return Nil
EndIf

// Define as opções do menu
AAdd(aRotina, {"Pesquisar", "AxPesqui", 0, 1, 0, .F.})
AAdd(aRotina, {"Visualizar", "AxVisual", 0, 2, 0, Nil})

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("ZFL")
oBrowse:SetDescription("Consulta de Log de Operações")
oBrowse:SetFilterDefault(cFiltro)
oBrowse:Activate()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} IsAdmin
Verifica se o usuário é administrador
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IsAdmin()
Local lRet := .F.
Local aUserGrp := UsrRetGrp()
Local nI

// Verifica se o usuário pertence ao grupo de administradores
For nI := 1 To Len(aUserGrp)
    If Upper(AllTrim(aUserGrp[nI])) == "000000" // Grupo de administradores
        lRet := .T.
        Exit
    EndIf
Next

Return lRet