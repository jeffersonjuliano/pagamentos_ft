//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRANEX
Upload de Anexos (Espelho de Ponto)
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRANEX()
Local aArea := GetArea()
Local cTitulo := "Upload de Anexo (Espelho de Ponto)"
Local cArquivo := Space(200)
Local cDestino := ""
Local cNomeArq := ""
Private oDlg, oArquivo

// Verifica permissao
If !FWMVCVldAcesso("ZFRCAD",4)
    Alert("Usuario sem permissao para esta rotina!")
    Return Nil
EndIf

// Verifica se o registro esta em edicao
If ZFR->ZFR_STATUS <> "1"
    Alert("Nao e possível anexar arquivos em registros com status Pendente!")
    Return Nil
EndIf

// Monta tela de upload
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 000,000 TO 150,500 PIXEL

@ 010,010 SAY "Arquivo:" SIZE 50,10 PIXEL OF oDlg
@ 010,060 MSGET oArquivo VAR cArquivo SIZE 180,10 PIXEL OF oDlg READONLY
@ 010,250 BUTTON "..." SIZE 10,10 PIXEL OF oDlg ACTION {|| cArquivo := cGetFile("Todos os Arquivos|*.*", "Selecione o arquivo", 0, "", .F., GETF_LOCALHARD + GETF_NETWORKDRIVE, .T.) }

@ 040,100 BUTTON "Confirmar" SIZE 50,15 PIXEL OF oDlg ACTION {|| IIf(ValidaArquivo(cArquivo), (oDlg:End(), UploadArquivo(cArquivo)), Nil) }
@ 040,160 BUTTON "Cancelar" SIZE 50,15 PIXEL OF oDlg ACTION {|| oDlg:End() }

ACTIVATE MSDIALOG oDlg CENTERED

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaArquivo
Validação do arquivo para upload
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValidaArquivo(cArquivo)
Local lRet := .T.
Local nTamanho := 0

If Empty(AllTrim(cArquivo))
    lRet := .F.
    MsgAlert("Selecione um arquivo para upload!")
    Return lRet
EndIf

// Verifica se o arquivo existe
If !File(cArquivo)
    lRet := .F.
    MsgAlert("Arquivo não encontrado!")
    Return lRet
EndIf

// Verifica o tamanho do arquivo (limite de 5MB)
nTamanho := FSize(cArquivo)
If nTamanho > 5242880 // 5MB em bytes
    lRet := .F.
    MsgAlert("O arquivo excede o tamanho máximo permitido de 5MB!")
    Return lRet
EndIf

// Verifica a extensão do arquivo (permitir apenas PDF, JPG, PNG)
If !Upper(Right(cArquivo, 4)) $ ".PDF.JPG.PNG"
    lRet := .F.
    MsgAlert("Formato de arquivo não permitido! Utilize apenas PDF, JPG ou PNG.")
    Return lRet
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} UploadArquivo
Realiza o upload do arquivo
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function UploadArquivo(cArquivo)
Local lRet := .T.
Local cDestino := ""
Local cNomeArq := ""
Local cDirDest := "\\"+AllTrim(GetSrvProfString("RootPath",""))+"\protheus_data\anexos\freelancers\"

// Cria o diretório de destino se não existir
If !ExistDir(cDirDest)
    MakeDir(cDirDest)
EndIf

// Define o nome do arquivo de destino (código do pagamento + extensão original)
cNomeArq := AllTrim(ZFR->ZFR_COD) + "_" + DtoS(Date()) + "_" + StrTran(Time(), ":", "") + Right(cArquivo, 4)
cDestino := cDirDest + cNomeArq

// Copia o arquivo para o destino
If !CpyT2S(cArquivo, cDirDest, .F.)
    lRet := .F.
    MsgAlert("Erro ao copiar o arquivo para o servidor!")
    Return lRet
EndIf

// Renomeia o arquivo no destino para o padrão definido
FRename(cDirDest + SubStr(cArquivo, RAt("\", cArquivo) + 1), cDestino)

// Atualiza o registro com o nome do arquivo
RecLock("ZFR", .F.)
ZFR->ZFR_ANEXO := cNomeArq
MsUnLock()

// Registra log de upload
U_ZFRLOG("Upload", "Upload de anexo: " + cNomeArq, ZFR->ZFR_COD)

MsgInfo("Arquivo anexado com sucesso!")

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ZFRVANX
Visualização de Anexo
@author Seu Nome
@since 01/09/2025
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ZFRVANX()
Local aArea := GetArea()
Local cArquivo := ""
Local cDirDest := "\\"+AllTrim(GetSrvProfString("RootPath",""))+"\protheus_data\anexos\freelancers\"

// Verifica se existe anexo
If Empty(AllTrim(ZFR->ZFR_ANEXO))
    Alert("Não há anexo para este registro!")
    Return Nil
EndIf

// Monta o caminho completo do arquivo
cArquivo := cDirDest + AllTrim(ZFR->ZFR_ANEXO)

// Verifica se o arquivo existe
If !File(cArquivo)
    Alert("Arquivo não encontrado no servidor!")
    Return Nil
EndIf

// Abre o arquivo com o programa padrão do Windows
ShellExecute("OPEN", cArquivo, "", "", 1)

// Registra log de visualização
U_ZFRLOG("Visualização", "Visualização de anexo: " + AllTrim(ZFR->ZFR_ANEXO), ZFR->ZFR_COD)

RestArea(aArea)
Return Nil
