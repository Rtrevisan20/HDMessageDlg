unit Samples.Principal;

interface

uses
  FMX.Controls,
  FMX.Controls.Presentation,
  FMX.Dialogs,
  FMX.Forms,
  FMX.Graphics,
  FMX.Memo,
  FMX.Memo.Types,
  FMX.ScrollBox,
  FMX.StdCtrls,
  FMX.Types,

  System.Classes,
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Variants;

type
  TForm1 = class(TForm)
    BtnQuestion: TButton;
    BtnMessage: TButton;
    BtnLike: TButton;
    BtnError: TButton;
    BtnAttention: TButton;
    mm: TMemo;
    BtnMedium: TButton;
    BtnHuge: TButton;
    BtnLongQuestion: TButton;
    procedure BtnQuestionClick(Sender: TObject);
    procedure BtnMessageClick(Sender: TObject);
    procedure BtnLikeClick(Sender: TObject);
    procedure BtnErrorClick(Sender: TObject);
    procedure BtnAttentionClick(Sender: TObject);
    procedure BtnMediumClick(Sender: TObject);
    procedure BtnHugeClick(Sender: TObject);
    procedure BtnLongQuestionClick(Sender: TObject);
  private
    function LongText(ALines: Integer): string;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  HDMessageDlg,
  HDMessageDlg.Interfaces;
{$R *.fmx}


// Linhas numeradas: fica fácil ver se alguma foi cortada
function TForm1.LongText(ALines: Integer): string;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to ALines do
    Result := Result + Format('%d de %d - Correção no relatório de vendas e melhoria no cadastro de clientes.',
      [I, ALines]) + sLineBreak;
  Result := Result + 'FIM DO TEXTO';
end;

// A janela cresce até caber tudo
procedure TForm1.BtnMediumClick(Sender: TObject);
begin
  THDMessageDlg.New
    .MsgTitle('Texto médio')
    .MsgQuestion('')
    .MsgBody(LongText(8))
    .MsgIcon(TiMessage)
    .MsgType(TyOK)
    .DisplayMessage;
end;

// A janela para no limite e aparece a rolagem (roda do mouse, barra, setas, PgUp e PgDn)
procedure TForm1.BtnHugeClick(Sender: TObject);
begin
  THDMessageDlg.New
    .MsgTitle('Texto enorme')
    .MsgQuestion('Novidades desta versão')
    .MsgBody(LongText(80))
    .MsgIcon(TiLike)
    .MsgType(TyOK)
    .DisplayMessage;
end;

procedure TForm1.BtnLongQuestionClick(Sender: TObject);
begin
  if THDMessageDlg.New
    .MsgTitle('Pergunta longa')
    .MsgQuestion('Deseja voltar para a versão anterior do sistema? O banco de dados não volta junto, ' +
      'e o aviso de atualização só aparece de novo quando sair uma versão mais nova que a atual.')
    .MsgBody(LongText(5))
    .MsgIcon(TiQuestion)
    .MsgType(TyQuestion)
    .DisplayQuestion then
    mm.Lines.Add('Pergunta longa: Sim')
  else
    mm.Lines.Add('Pergunta longa: Não');
end;

procedure TForm1.BtnAttentionClick(Sender: TObject);
var
  Msg: IHDMessageDlg;
begin
  Msg := THDMessageDlg.New;

  Msg
   .MsgTitle('Essa é uma mensagem')
   .MsgQuestion('')
   .MsgBody('Atenção isso pode não dar certo!!!')
   .MsgIcon(TiAttention)
   .MsgType(TyOK)
   .DisplayMessage;
end;

procedure TForm1.BtnErrorClick(Sender: TObject);
var
  Msg: IHDMessageDlg;
begin
  Msg := THDMessageDlg.New;

  Msg
   .MsgTitle('Essa é uma mensagem')
   .MsgQuestion('')
   .MsgBody('Não deu nada certo, não precisa se desesperar!')
   .MsgIcon(TiError)
   .MsgType(TyOK)
   .DisplayMessage;
end;

procedure TForm1.BtnLikeClick(Sender: TObject);
var
  Msg: IHDMessageDlg;
begin
  Msg := THDMessageDlg.New;

  Msg
   .MsgTitle('Essa é uma mensagem')
   .MsgQuestion('')
   .MsgBody('Deu tudo certo, pode ficar tranquilo!')
   .MsgIcon(TiLike)
   .MsgType(TyOK)
   .DisplayMessage;
end;

procedure TForm1.BtnMessageClick(Sender: TObject);
var
  Msg: IHDMessageDlg;
begin
  Msg := THDMessageDlg.New;

  Msg
   .MsgTitle('Essa é uma mensagem')
   .MsgQuestion('')
   .MsgBody('Isso é apenas uma informação para você!')
   .MsgIcon(TiMessage)
   .MsgType(TyOK)
   .DisplayMessage;
end;

procedure TForm1.BtnQuestionClick(Sender: TObject);
var
  Msg: IHDMessageDlg;
begin
  Msg := THDMessageDlg.New;
 if
  Msg
   .MsgTitle('Essa é uma pergunta')
   .MsgQuestion('Deseja Continuar?')
   .MsgBody('Selecione uma das opções')
   .MsgIcon(TiQuestion)
   .MsgType(TyQuestion)
   .MsgLanguage(lgEnglish)
   .DisplayQuestion then
   mm.Lines.Add('Você selecionou Sim') else
   mm.Lines.Add('Você selecionou Não');
end;

end.
