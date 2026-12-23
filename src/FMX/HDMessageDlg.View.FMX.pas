unit HDMessageDlg.View.FMX;

interface

uses
  FMX.Controls,
  FMX.Controls.Presentation,
  FMX.Dialogs,
  FMX.Effects,
  FMX.Forms,
  FMX.Graphics,
  FMX.Layouts,
  FMX.Objects,
  FMX.StdCtrls,
  FMX.Types,
  HDMessageDlg.Interfaces,
  System.Classes,
  System.SysUtils,
  System.UITypes;

type
  THDMessageDlgFMX = class(TForm)
    RecBackground     : TRectangle;
    LayoutContainer   : TLayout;
    LayoutTop         : TLayout;
    RecLblTitle: TRectangle;
    lbl_Title         : TLabel;
    LayoutContainerMessage: TLayout;
    LayoutIMG         : TLayout;
    LayoutMessage     : TLayout;
    lbl_Question      : TLabel;
    ScrollBody        : TVertScrollBox;
    lbl_BodyMessage   : TLabel;
    LayoutButtons     : TLayout;
    LayoutYes         : TLayout;
    BackbtnYes        : TRectangle;
    btnYes            : TButton;
    ShadowEffectBtnSim: TShadowEffect;
    LayoutNo          : TLayout;
    BackbtnNo         : TRectangle;
    btnNo             : TButton;
    ShadowEffectBtnNao: TShadowEffect;
    StyleBook         : TStyleBook;
    PathIconSVG: TPath;
    procedure FormKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnNoClick(Sender: TObject);
    procedure btnYesClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure RecLblTitleMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X,
      Y: Single);
  private
    FMsgTitle         : string;
    FMsgQuestion      : string;
    FMsgBody          : string;
    FMsgType          : THDMessageType;
    FMsgIcon          : string;
    FColorSvgIcon     : TAlphaColor;
    FMsgResponse      : Boolean;
    FColorBackground : TAlphaColor;
    FLanguage         : TLanguage;
    procedure SetMsgIcon(const Value: string);
    procedure SetMsgBody(const Value: string);
    procedure SetMsgQuestion(const Value: string);
    procedure SetMsgType(const Value: THDMessageType);
    procedure SetMsgTitle(const Value: string);
    procedure SetupOk;
    procedure SetupQuestion;
    procedure ConfirmNo;
    procedure ConfirmYes;
    function  TextHeight(ALabel: TLabel; const AText: string; AWidth: Single): Single;
    function  ScrollByKey(AKey: Word): Boolean;
  public
    // Ajusta a altura ao texto. Chamar antes de mostrar, para a janela ja nascer centralizada
    procedure AdjustHeight;
  published
    property MsgTitle         : string      read FMsgTitle         write SetMsgTitle;
    property MsgQuestion      : string      read FMsgQuestion      write SetMsgQuestion;
    property MsgBody          : string      read FMsgBody          write SetMsgBody;
    property MsgIcon          : string      read FMsgIcon          write SetMsgIcon;
    property MsgResponse      : Boolean     read FMsgResponse;
    property MsgType          : THDMessageType read FMsgType       write SetMsgType;
    property Language         : TLanguage   read FLanguage         write FLanguage;
    property ColorSvgIcon     : TAlphaColor read FColorSvgIcon     write FColorSvgIcon;
    property ColorBackground  : TAlphaColor read FColorBackground  write FColorBackground;
  end;

implementation

uses
  FMX.TextLayout,
  HDMessageDlg.Consts,
  System.Math,
  System.Types;

const
  cMAX_SCREEN = 0.7; // altura maxima da janela em relacao a area util do monitor
  cSCROLLBAR  = 18;  // largura reservada para a barra de rolagem
  cLINE       = 20;  // rolagem das setas

{$R *.fmx}

function THDMessageDlgFMX.TextHeight(ALabel: TLabel; const AText: string; AWidth: Single): Single;
var
  LLayout: TTextLayout;
begin
  if AText = '' then Exit(0);
  LLayout := TTextLayoutManager.DefaultTextLayout.Create;
  try
    LLayout.BeginUpdate;
    try
      LLayout.Font.Assign(ALabel.TextSettings.Font);
      LLayout.HorizontalAlign := ALabel.TextSettings.HorzAlign;
      LLayout.VerticalAlign   := TTextAlign.Leading;
      LLayout.WordWrap        := True;
      LLayout.MaxSize         := PointF(AWidth, TTextLayout.MaxLayoutSize.Y);
      LLayout.Text            := AText;
    finally
      LLayout.EndUpdate;
    end;
    Result := Ceil(LLayout.Height) + 1;
  finally
    LLayout.Free;
  end;
end;

procedure THDMessageDlgFMX.AdjustHeight;
var
  LFixed, LWidth, LQuestion, LBody: Single;
  LMax: Integer;
begin
  LMax   := Max(ClientHeight, Trunc(Screen.WorkAreaRect.Height * cMAX_SCREEN));
  LWidth := ClientWidth - LayoutIMG.Width - ScrollBody.Margins.Left - ScrollBody.Margins.Right;
  // Tudo o que nao e texto: titulo, margens e botoes
  LFixed := LayoutTop.Height +
            lbl_Question.Margins.Top  + lbl_Question.Margins.Bottom +
            ScrollBody.Margins.Top    + ScrollBody.Margins.Bottom +
            LayoutButtons.Margins.Top + LayoutButtons.Margins.Bottom + LayoutButtons.Height;

  // A pergunta fica no maximo com metade do espaco, para sobrar lugar para o corpo
  LQuestion := Max(lbl_Question.Height, TextHeight(lbl_Question, FMsgQuestion, LWidth));
  LQuestion := Min(LQuestion, (LMax - LFixed) / 2);
  LBody     := TextHeight(lbl_BodyMessage, FMsgBody, LWidth);
  // Passou do limite: a barra de rolagem aparece e estreita o texto
  if LFixed + LQuestion + LBody > LMax then
    LBody := TextHeight(lbl_BodyMessage, FMsgBody, LWidth - cSCROLLBAR);

  lbl_Question.Height    := LQuestion;
  lbl_BodyMessage.Height := LBody;
  ClientHeight := EnsureRange(Ceil(LFixed + LQuestion + LBody), ClientHeight, LMax);
end;

// True = o texto nao coube e a tecla rolou o corpo da mensagem
function THDMessageDlgFMX.ScrollByKey(AKey: Word): Boolean;
var
  LLimit, LStep: Single;
begin
  LLimit := lbl_BodyMessage.Height - ScrollBody.Height;
  Result := LLimit > 0;
  if not Result then Exit;
  case AKey of
    vkUp   : LStep := -cLINE;
    vkDown : LStep := cLINE;
    vkPrior: LStep := cLINE - ScrollBody.Height;
    vkNext : LStep := ScrollBody.Height - cLINE;
  else
    Exit(False);
  end;
  ScrollBody.ViewportPosition := PointF(0, EnsureRange(ScrollBody.ViewportPosition.Y + LStep, 0, LLimit));
end;

procedure THDMessageDlgFMX.btnNoClick(Sender: TObject);
begin
  ConfirmNo;
end;

procedure THDMessageDlgFMX.btnYesClick(Sender: TObject);
begin
  ConfirmYes;
end;

procedure THDMessageDlgFMX.FormCreate(Sender: TObject);
begin
  // Set Color
  RecLblTitle.Fill.Color     := TAlphaColor(FMXColorTop);
  BackbtnNo.Fill.Color       := TAlphaColor(FMXColorButtonNo);
  BackbtnYes.Fill.Color      := TAlphaColor(FMXColorButtonYes);
  lbl_Title.FontColor        := TAlphaColor(FMXLabelTitle);
  lbl_Question.FontColor     := TAlphaColor(FMXLabelQuestion);
  lbl_BodyMessage.FontColor  := TAlphaColor(FMXLabelBodyMessage);
  btnNo.FontColor            := TAlphaColor(FMXTextButtonNo);
  btnYes.FontColor           := TAlphaColor(FMXTextButtonYes);
  FLanguage                  := lgPortuguese;
end;

procedure THDMessageDlgFMX.FormKeyDown(Sender: TObject; var Key: Word;
  var KeyChar: Char; Shift: TShiftState);
begin
  if LayoutYes.Visible and (Key = vkReturn) then
  begin
    Key     := 0;
    KeyChar := #0;
    ConfirmYes;
    Exit;
  end;

  if LayoutNo.Visible and (Key = vkEscape) then
  begin
    Key     := 0;
    KeyChar := #0;
    ConfirmNo;
    Exit;
  end;

  if ScrollByKey(Key) then
    Key := 0;
end;

procedure THDMessageDlgFMX.FormShow(Sender: TObject);
begin
  FMsgResponse             := False;
  lbl_Title.Text           := FMsgTitle;
  lbl_Question.Text        := FMsgQuestion;
  lbl_BodyMessage.Text     := FMsgBody;
  RecBackground.Fill.Color := TAlphaColor(FColorBackground);
  PathIconSVG.Fill.Color   := FColorSvgIcon;
  PathIconSVG.Data.Data    := FMsgIcon;

  case FMsgType of
   TyOK      : SetupOk;
   TyQuestion: SetupQuestion;
  end;
end;

procedure THDMessageDlgFMX.RecLblTitleMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Single);
begin
  if (Button = TMouseButton.mbLeft) then StartWindowDrag;
end;

procedure THDMessageDlgFMX.SetMsgIcon(const Value: string);
begin
  FMsgIcon := Value;
end;

procedure THDMessageDlgFMX.SetMsgBody(const Value: string);
begin
  FMsgBody := Value;
end;

procedure THDMessageDlgFMX.ConfirmNo;
begin
  FMsgResponse := False;
  Close;
end;

procedure THDMessageDlgFMX.SetMsgQuestion(const Value: string);
begin
  FMsgQuestion := Value;
end;

procedure THDMessageDlgFMX.ConfirmYes;
begin
  FMsgResponse := True;
  Close;
end;

procedure THDMessageDlgFMX.SetMsgType(const Value: THDMessageType);
begin
  FMsgType := Value;
end;

procedure THDMessageDlgFMX.SetMsgTitle(const Value: string);
begin
  FMsgTitle := Value;
end;

procedure THDMessageDlgFMX.SetupOk;
begin
  LayoutNo.Visible := False;
  btnYes.Text      := TextButtonOK(FLanguage);
end;

procedure THDMessageDlgFMX.SetupQuestion;
begin
  LayoutNo.Visible      := True;
  btnYes.Text           := TextButtonYes(FLanguage);
  btnNo.Text            := TextButtonNo(FLanguage);
  BackbtnYes.Fill.Color := TAlphaColor(FMXColorButtonYes);
end;

end.
