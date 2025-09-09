//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRREL
Relatório de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRREL()
Local oReport
Local aPergs := {}

// Verifica permissão
If !FWMVCVldAcesso("ZFRCAD",9)
    Alert("Usuário sem permissão para esta rotina!")
    Return Nil
EndIf

// Define os parâmetros do relatório
AAdd(aPergs, {1, "Data De", dDataBase - 30, "", "", "", "", 50, .T.})
AAdd(aPergs, {1, "Data Até", dDataBase, "", "", "", "", 50, .T.})
AAdd(aPergs, {1, "Dt.Pagto De", CtoD(""), "", "", "", "", 50, .F.})
AAdd(aPergs, {1, "Dt.Pagto Até", CtoD(""), "", "", "", "", 50, .F.})
AAdd(aPergs, {1, "RE Coberto", Space(6), "", "", "AA1", "", 50, .F.})
AAdd(aPergs, {1, "RE Cobertura", Space(6), "", "", "AA1", "", 50, .F.})
AAdd(aPergs, {1, "Posto Origem", Space(6), "", "", "ABS", "", 50, .F.})
AAdd(aPergs, {1, "Posto Cobertura", Space(6), "", "", "ABS", "", 50, .F.})
AAdd(aPergs, {2, "Status", "1", {"1=Pendente", "2=Aprovado", "3=Rejeitado", "4=Baixado", "5=Todos"}, 120, "", .T.})
AAdd(aPergs, {2, "Forma Pagto", "1", {"1=Folha", "2=Alelo", "3=Todas"}, 120, "", .T.})

If ParamBox(aPergs, "Parâmetros do Relatório")
    oReport := ReportDef()
    oReport:PrintDialog()
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
Definição do relatório
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ReportDef()
Local oReport
Local oSection1
Local cTitulo := "Relatório de Pagamentos de Freelancers"
Local cDescricao := "Este relatório apresenta os pagamentos de freelancers conforme os filtros selecionados."

// Cria o objeto do relatório
oReport := TReport():New("ZFRREL", cTitulo, "", {|oReport| PrintReport(oReport)}, cDescricao)
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

// Cria a seção do relatório
oSection1 := TRSection():New(oReport, "Pagamentos", {"ZFR"})

// Define as colunas do relatório
TRCell():New(oSection1, "ZFR_COD", "ZFR", "Código", PesqPict("ZFR", "ZFR_COD"), TamSX3("ZFR_COD")[1])
TRCell():New(oSection1, "ZFR_DATA", "ZFR", "Data", PesqPict("ZFR", "ZFR_DATA"), TamSX3("ZFR_DATA")[1])
TRCell():New(oSection1, "ZFR_RECOB", "ZFR", "RE Coberto", PesqPict("ZFR", "ZFR_RECOB"), TamSX3("ZFR_RECOB")[1])
TRCell():New(oSection1, "ZFR_NOMCOB", "ZFR", "Nome Coberto", PesqPict("ZFR", "ZFR_NOMCOB"), TamSX3("ZFR_NOMCOB")[1])
TRCell():New(oSection1, "ZFR_RECOBR", "ZFR", "RE Cobertura", PesqPict("ZFR", "ZFR_RECOBR"), TamSX3("ZFR_RECOBR")[1])
TRCell():New(oSection1, "ZFR_NOMCBR", "ZFR", "Nome Cobertura", PesqPict("ZFR", "ZFR_NOMCBR"), TamSX3("ZFR_NOMCBR")[1])
TRCell():New(oSection1, "ZFR_PSTORG", "ZFR", "Posto Origem", PesqPict("ZFR", "ZFR_PSTORG"), TamSX3("ZFR_PSTORG")[1])
TRCell():New(oSection1, "ZFR_DSCORG", "ZFR", "Desc. Origem", PesqPict("ZFR", "ZFR_DSCORG"), TamSX3("ZFR_DSCORG")[1])
TRCell():New(oSection1, "ZFR_PSTCOB", "ZFR", "Posto Cobertura", PesqPict("ZFR", "ZFR_PSTCOB"), TamSX3("ZFR_PSTCOB")[1])
TRCell():New(oSection1, "ZFR_DSCCOB", "ZFR", "Desc. Cobertura", PesqPict("ZFR", "ZFR_DSCCOB"), TamSX3("ZFR_DSCCOB")[1])
TRCell():New(oSection1, "ZFR_MOTIVO", "ZFR", "Motivo", PesqPict("ZFR", "ZFR_MOTIVO"), TamSX3("ZFR_MOTIVO")[1])
TRCell():New(oSection1, "ZFR_DSCMOT", "ZFR", "Desc. Motivo", PesqPict("ZFR", "ZFR_DSCMOT"), TamSX3("ZFR_DSCMOT")[1])
TRCell():New(oSection1, "ZFR_VALOR", "ZFR", "Valor", PesqPict("ZFR", "ZFR_VALOR"), TamSX3("ZFR_VALOR")[1],, {|| ZFR->ZFR_VALOR})
TRCell():New(oSection1, "ZFR_STATUS", "ZFR", "Status", PesqPict("ZFR", "ZFR_STATUS"), TamSX3("ZFR_STATUS")[1],, {|| ZFR->ZFR_DSCSTA})
TRCell():New(oSection1, "ZFR_FORPAG", "ZFR", "Forma Pagto", PesqPict("ZFR", "ZFR_FORPAG"), TamSX3("ZFR_FORPAG")[1],, {|| ZFR->ZFR_DSCFOR})
TRCell():New(oSection1, "ZFR_DTAPGT", "ZFR", "Data Pagto", PesqPict("ZFR", "ZFR_DTAPGT"), TamSX3("ZFR_DTAPGT")[1])

// Define totalizadores
TRFunction():New(oSection1:Cell("ZFR_VALOR"), NIL, "SUM", NIL, "Total Valor", PesqPict("ZFR", "ZFR_VALOR"), NIL, .T., .F., .T.)
TRFunction():New(oSection1:Cell("ZFR_COD"), NIL, "COUNT", NIL, "Total Registros", NIL, NIL, .T., .F., .T.)

Return oReport

//-------------------------------------------------------------------
/*/{Protheus.doc} PrintReport
Impressão do relatório
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1)
Local cFiltro := ""
Local cAliasZFR := GetNextAlias()
Local cQuery := ""

// Monta a query com os filtros
cQuery := "SELECT * FROM " + RetSqlName("ZFR") + " ZFR "
cQuery += "WHERE ZFR_FILIAL = '" + xFilial("ZFR") + "' "
cQuery += "AND D_E_L_E_T_ = ' ' "

// Filtro de data de lançamento
If !Empty(MV_PAR01) .And. !Empty(MV_PAR02)
    cQuery += "AND ZFR_DATA BETWEEN '" + DtoS(MV_PAR01) + "' AND '" + DtoS(MV_PAR02) + "' "
EndIf

// Filtro de data de pagamento
If !Empty(MV_PAR03) .And. !Empty(MV_PAR04)
    cQuery += "AND ZFR_DTAPGT BETWEEN '" + DtoS(MV_PAR03) + "' AND '" + DtoS(MV_PAR04) + "' "
EndIf

// Filtro de RE coberto
If !Empty(MV_PAR05)
    cQuery += "AND ZFR_RECOB = '" + MV_PAR05 + "' "
EndIf

// Filtro de RE cobertura
If !Empty(MV_PAR06)
    cQuery += "AND ZFR_RECOBR = '" + MV_PAR06 + "' "
EndIf

// Filtro de posto origem
If !Empty(MV_PAR07)
    cQuery += "AND ZFR_PSTORG = '" + MV_PAR07 + "' "
EndIf

// Filtro de posto cobertura
If !Empty(MV_PAR08)
    cQuery += "AND ZFR_PSTCOB = '" + MV_PAR08 + "' "
EndIf

// Filtro de status
If MV_PAR09 <> "5" // Se não for "Todos"
    cQuery += "AND ZFR_STATUS = '" + Left(MV_PAR09, 1) + "' "
EndIf

// Filtro de forma de pagamento
If MV_PAR10 == "1" // Folha
    cQuery += "AND ZFR_FORPAG = 'FO' "
ElseIf MV_PAR10 == "2" // Alelo
    cQuery += "AND ZFR_FORPAG = 'AL' "
EndIf

// Ordena por data e código
cQuery += "ORDER BY ZFR_DATA, ZFR_COD "

// Executa a query
dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), cAliasZFR, .F., .T.)

// Define o total da régua
Count To nTotal
(cAliasZFR)->(dbGoTop())
oReport:SetMeter(nTotal)

// Imprime o relatório
oSection1:Init()

While !(cAliasZFR)->(EOF())
    // Verifica se o usuário cancelou a impressão
    If oReport:Cancel()
        Exit
    EndIf
    
    // Incrementa a régua
    oReport:IncMeter()
    
    // Imprime a linha
    oSection1:Cell("ZFR_COD"):SetValue((cAliasZFR)->ZFR_COD)
    oSection1:Cell("ZFR_DATA"):SetValue(StoD((cAliasZFR)->ZFR_DATA))
    oSection1:Cell("ZFR_RECOB"):SetValue((cAliasZFR)->ZFR_RECOB)
    oSection1:Cell("ZFR_NOMCOB"):SetValue((cAliasZFR)->ZFR_NOMCOB)
    oSection1:Cell("ZFR_RECOBR"):SetValue((cAliasZFR)->ZFR_RECOBR)
    oSection1:Cell("ZFR_NOMCBR"):SetValue((cAliasZFR)->ZFR_NOMCBR)
    oSection1:Cell("ZFR_PSTORG"):SetValue((cAliasZFR)->ZFR_PSTORG)
    oSection1:Cell("ZFR_DSCORG"):SetValue((cAliasZFR)->ZFR_DSCORG)
    oSection1:Cell("ZFR_PSTCOB"):SetValue((cAliasZFR)->ZFR_PSTCOB)
    oSection1:Cell("ZFR_DSCCOB"):SetValue((cAliasZFR)->ZFR_DSCCOB)
    oSection1:Cell("ZFR_MOTIVO"):SetValue((cAliasZFR)->ZFR_MOTIVO)
    oSection1:Cell("ZFR_DSCMOT"):SetValue((cAliasZFR)->ZFR_DSCMOT)
    oSection1:Cell("ZFR_VALOR"):SetValue((cAliasZFR)->ZFR_VALOR)
    oSection1:Cell("ZFR_STATUS"):SetValue(GetDescStatus((cAliasZFR)->ZFR_STATUS))
    oSection1:Cell("ZFR_FORPAG"):SetValue(GetDescForma((cAliasZFR)->ZFR_FORPAG))
    oSection1:Cell("ZFR_DTAPGT"):SetValue(StoD((cAliasZFR)->ZFR_DTAPGT))
    
    oSection1:PrintLine()
    
    (cAliasZFR)->(dbSkip())
EndDo

oSection1:Finish()
(cAliasZFR)->(dbCloseArea())

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDescStatus
Retorna a descrição do status
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetDescStatus(cStatus)
Local cDesc := ""

If cStatus == "1"
    cDesc := "Pendente"
ElseIf cStatus == "2"
    cDesc := "Aprovado"
ElseIf cStatus == "3"
    cDesc := "Rejeitado"
ElseIf cStatus == "4"
    cDesc := "Baixado"
EndIf

Return cDesc

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDescForma
Retorna a descrição da forma de pagamento
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetDescForma(cForma)
Local cDesc := ""

If cForma == "FO"
    cDesc := "Folha"
ElseIf cForma == "AL"
    cDesc := "Alelo"
EndIf

Return cDesc