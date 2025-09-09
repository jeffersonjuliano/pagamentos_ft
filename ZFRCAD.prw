//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRCAD
Cadastro de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRCAD()
Local oBrowse
Local cFiltro := ""
Private aRotina := MenuDef()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("ZFR")
oBrowse:SetDescription("Controle de Pagamentos de Freelancers")
oBrowse:SetFilterDefault(cFiltro)

//Legendas
oBrowse:AddLegend("ZFR_STATUS == '1'", "BR_VERDE", "Pendente")
oBrowse:AddLegend("ZFR_STATUS == '2'", "BR_AZUL", "Aprovado")
oBrowse:AddLegend("ZFR_STATUS == '3'", "BR_VERMELHO", "Rejeitado")
oBrowse:AddLegend("ZFR_STATUS == '4'", "BR_PRETO", "Baixado")

oBrowse:Activate()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu de opções do cadastro
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

AAdd(aRotina, {"Pesquisar", "AxPesqui", 0, 1, 0, .F.})
AAdd(aRotina, {"Visualizar", "U_ZFRVIEW", 0, 2, 0, Nil})
AAdd(aRotina, {"Incluir", "U_ZFRINC", 0, 3, 0, Nil})
AAdd(aRotina, {"Alterar", "U_ZFRALT", 0, 4, 0, Nil})
AAdd(aRotina, {"Excluir", "U_ZFREXC", 0, 5, 0, Nil})
AAdd(aRotina, {"Aprovar/Rejeitar", "U_ZFRAPR", 0, 6, 0, Nil})
AAdd(aRotina, {"Baixar Pagamento", "U_ZFRBXA", 0, 7, 0, Nil})
AAdd(aRotina, {"Estornar Baixa", "U_ZFREST", 0, 8, 0, Nil})
AAdd(aRotina, {"Imprimir", "U_ZFRREL", 0, 9, 0, Nil})

Return aRotina