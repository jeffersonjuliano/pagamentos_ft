//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRSX1
Criação da tabela ZFR - Controle de Pagamentos de Freelancers
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRSX1()
Local aSX1   := {}
Local aSX2   := {}
Local aSX3   := {}
Local aSX7   := {}

//Tabela ZFR
AAdd(aSX2,{"ZFR","CONTROLE DE PAGAMENTOS DE FREELANCERS","CONTROLE DE PAGAMENTOS DE FREELANCERS","E","ZFR","ZFR"})

//Campos da ZFR
AAdd(aSX3,{"ZFR","ZFR_FILIAL","Filial","C",2,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_COD","Código","C",6,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_RECOB","RE Coberto","C",10,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_NOMCOB","Nome Coberto","C",40,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_FUNCAO","Função","C",30,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_VALOR","Valor","N",12,2,"@E 999,999,999.99"})
AAdd(aSX3,{"ZFR","ZFR_DATA","Data Lançamento","D",8,0,""})
AAdd(aSX3,{"ZFR","ZFR_PERINI","Período Inicial","D",8,0,""})
AAdd(aSX3,{"ZFR","ZFR_PERFIM","Período Final","D",8,0,""})
AAdd(aSX3,{"ZFR","ZFR_SOLICI","Solicitante","C",40,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_RECOBR","RE Cobertura","C",10,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_NOMCBR","Nome Cobertura","C",40,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_PSTORG","Posto Origem","C",6,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DSCORG","Desc. Posto Origem","C",30,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_PSTCOB","Posto Cobertura","C",6,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DSCCOB","Desc. Posto Cobertura","C",30,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_HORENT","Hora Entrada","C",5,0,"99:99"})
AAdd(aSX3,{"ZFR","ZFR_HORSAI","Hora Saída","C",5,0,"99:99"})
AAdd(aSX3,{"ZFR","ZFR_MOTIVO","Motivo","C",3,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DSCMOT","Desc. Motivo","C",30,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_STATUS","Status","C",1,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DSCSTA","Desc. Status","C",15,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_FORPAG","Forma Pagto","C",2,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DSCFOR","Desc. Forma Pagto","C",30,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DTAPAG","Data Pagamento","D",8,0,""})
AAdd(aSX3,{"ZFR","ZFR_NUMALC","Num. Cartão Alelo","C",20,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_ANEXO","Anexo","C",100,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_USRINC","Usuário Inclusão","C",25,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DTAINC","Data/Hora Inclusão","C",19,0,""})
AAdd(aSX3,{"ZFR","ZFR_USRALT","Usuário Alteração","C",25,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DTAALT","Data/Hora Alteração","C",19,0,""})
AAdd(aSX3,{"ZFR","ZFR_USRAPR","Usuário Aprovação","C",25,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DTAAPR","Data/Hora Aprovação","C",19,0,""})
AAdd(aSX3,{"ZFR","ZFR_USRBXA","Usuário Baixa","C",25,0,"@!"})
AAdd(aSX3,{"ZFR","ZFR_DTABXA","Data/Hora Baixa","C",19,0,""})

//Validações
AAdd(aSX7,{"ZFR_RECOB","001","POSICIONE(\"AA1\",1,XFILIAL(\"AA1\")+M->ZFR_RECOB,\"AA1_NOMTEC\")","ZFR_NOMCOB"})
AAdd(aSX7,{"ZFR_RECOBR","001","POSICIONE(\"AA1\",1,XFILIAL(\"AA1\")+M->ZFR_RECOBR,\"AA1_NOMTEC\")","ZFR_NOMCBR"})
AAdd(aSX7,{"ZFR_PSTORG","001","POSICIONE(\"ABS\",1,XFILIAL(\"ABS\")+M->ZFR_PSTORG,\"ABS_DESCRI\")","ZFR_DSCORG"})
AAdd(aSX7,{"ZFR_PSTCOB","001","POSICIONE(\"ABS\",1,XFILIAL(\"ABS\")+M->ZFR_PSTCOB,\"ABS_DESCRI\")","ZFR_DSCCOB"})
AAdd(aSX7,{"ZFR_STATUS","001","IIF(M->ZFR_STATUS==\"1\",\"Pendente\",IIF(M->ZFR_STATUS==\"2\",\"Aprovado\",IIF(M->ZFR_STATUS==\"3\",\"Rejeitado\",\"Baixado\")))","ZFR_DSCSTA"})

Return {aSX1, aSX2, aSX3, aSX7}