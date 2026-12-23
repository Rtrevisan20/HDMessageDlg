unit HDMessageDlg.IconsSVG;

interface

uses
  HDMessageDlg.Interfaces,

  System.Classes,
  System.SysUtils,
  System.UITypes;

type
  THDMessageDlgIconsSVG = class
  private
  public
    class function Icon(ATipo : THDMessageDlgIcon) : string;
    class function ColorSvgIcon(ATipo : THDMessageDlgIcon) : TAlphaColor;
    class function ColorBackground(ATipo : THDMessageDlgIcon) : TAlphaColor;
  end;

const
 CIconQuestion =
  'M124,64 C124,97.14 97.14,124 64,124 C30.86,124 4,97.14 4,64 C4,30.86 30.86,4 64,4 C97.14,4 '+
  '124,30.86 124,64 Z M41,48 C41,51.31 43.69,54 47,54 C50.31,54 53,51.31 53,48 C53,42.66 '+
  '56.83,38.09 62.09,37.17 C67.35,36.24 72.51,39.22 74.34,44.24 C76.16,49.25 74.12,54.86 '+
  '69.5,57.53 C62.38,61.63 58,69.23 58,77.44 C58,80.76 60.69,83.44 64,83.44 C67.31,83.44 '+
  '70,80.76 70,77.44 C70,73.51 72.1,69.88 75.5,67.92 C85.17,62.34 89.43,50.62 85.61,40.13 '+
  'C81.8,29.64 71,23.41 60.01,25.35 C49.01,27.29 41,36.84 41,48 Z M71.5,98 C71.5,93.86 '+
  '68.14,90.5 64,90.5 C59.86,90.5 56.5,93.86 56.5,98 C56.5,102.14 59.86,105.5 64,105.5 '+
  'C68.14,105.5 71.5,102.14 71.5,98 Z';
 CIconMessage =
  'M6,28 C6,19.16 13.16,12 22,12 L106,12 C114.84,12 122,19.16 122,28 L122,76 C122,84.84 '+
  '114.84,92 106,92 L63.24,92 C62.45,92 61.68,92.32 61.12,92.88 L40.83,113.17 C38.31,115.69 '+
  '34,113.91 34,110.34 L34,95 C34,93.34 32.66,92 31,92 L22,92 C13.16,92 6,84.84 6,76 Z M32,43 '+
  'L96,43 C98.76,43 101,40.76 101,38 C101,35.24 98.76,33 96,33 L32,33 C29.24,33 27,35.24 27,38 '+
  'C27,40.76 29.24,43 32,43 Z M32,67 L76,67 C78.76,67 81,64.76 81,62 C81,59.24 78.76,57 76,57 '+
  'L32,57 C29.24,57 27,59.24 27,62 C27,64.76 29.24,67 32,67 Z';
 CIconLike =
  'M8,62 C8,58.69 10.69,56 14,56 L26,56 C29.31,56 32,58.69 32,62 L32,110 C32,113.31 29.31,116 '+
  '26,116 L14,116 C10.69,116 8,113.31 8,110 Z M40,61.82 C40,60.63 40.35,59.47 41.01,58.49 '+
  'L53.95,39.08 C55.29,37.06 56.09,34.73 56.26,32.31 L57.6,13.57 C57.83,10.43 60.44,8 63.59,8 '+
  'L68.19,8 C76.78,8 83.62,15.21 83.17,23.79 L82.28,40.74 C82.13,43.6 84.41,46 87.27,46 '+
  'L108.16,46 C115.47,46 121.08,52.47 120.04,59.7 L113.96,102.26 C112.84,110.15 106.09,116 '+
  '98.12,116 L56.36,116 C54.81,116 53.28,115.64 51.89,114.94 L42.76,110.38 C41.07,109.54 '+
  '40,107.8 40,105.91 Z';
 CIconError =
  'M119.43,83.23 C119.43,85.62 118.48,87.91 116.8,89.6 L89.6,116.8 C87.91,118.48 85.62,119.43 '+
  '83.23,119.43 L44.77,119.43 C42.38,119.43 40.09,118.48 38.4,116.8 L11.2,89.6 C9.52,87.91 '+
  '8.57,85.62 8.57,83.23 L8.57,44.77 C8.57,42.38 9.52,40.09 11.2,38.4 L38.4,11.2 C40.09,9.52 '+
  '42.38,8.57 44.77,8.57 L83.23,8.57 C85.62,8.57 87.91,9.52 89.6,11.2 L116.8,38.4 '+
  'C118.48,40.09 119.43,42.38 119.43,44.77 Z M85.93,51.97 C88.66,49.24 88.66,44.82 85.93,42.09 '+
  'L85.91,42.07 C83.18,39.34 78.76,39.34 76.03,42.07 L65.41,52.69 C64.63,53.47 63.37,53.47 '+
  '62.59,52.69 L51.97,42.07 C49.24,39.34 44.82,39.34 42.09,42.07 L42.07,42.09 C39.34,44.82 '+
  '39.34,49.24 42.07,51.97 L52.69,62.59 C53.47,63.37 53.47,64.63 52.69,65.41 L42.07,76.03 '+
  'C39.34,78.76 39.34,83.18 42.07,85.91 L42.09,85.93 C44.82,88.66 49.24,88.66 51.97,85.93 '+
  'L62.59,75.31 C63.37,74.53 64.63,74.53 65.41,75.31 L76.03,85.93 C78.76,88.66 83.18,88.66 '+
  '85.91,85.93 L85.93,85.91 C88.66,83.18 88.66,78.76 85.93,76.03 L75.31,65.41 C74.53,64.63 '+
  '74.53,63.37 75.31,62.59 Z';
 CIconAttention =
  'M52.64,28.46 C57.59,19.54 70.41,19.54 75.36,28.46 L113.27,96.69 C118.08,105.35 111.82,116 '+
  '101.91,116 L26.09,116 C16.18,116 9.92,105.35 14.73,96.69 Z M58.68,78.85 C58.86,81.19 '+
  '60.82,83 63.17,83 L64.83,83 C67.18,83 69.14,81.19 69.32,78.85 L71.59,49.38 C71.81,46.48 '+
  '69.51,44 66.6,44 L61.4,44 C58.49,44 56.19,46.48 56.41,49.38 Z M71,96 C71,92.13 67.87,89 '+
  '64,89 C60.13,89 57,92.13 57,96 C57,99.87 60.13,103 64,103 C67.87,103 71,99.87 71,96 Z';
  //Colors SVG
  CColorSvgError             = $FFD54309;
  CColorSvgAttention         = $FFFFBE2E;
  CColorSvgLike              = $FF00BDE3;
  CColorSvgQuestion          = $FF9C3D10;
  CColorSvgMessage           = $FF00BDE3;
  CColorSvgDefault           = $FF086FFB;

  CColorBackgroundAttention = $FFFAF3D1;
  CColorBackgroundError     = $FFF4E3DB;
  CColorBackgroundLike      = $FFE7F6F8;
  CColorBackgroundMessage   = $FFE7F6F8;
  CColorBackgroundQuestion  = $FFF4E3DB;
  CColorBackgroundDefault   = $FFD7D8DB;


implementation

class function THDMessageDlgIconsSVG.ColorBackground(ATipo: THDMessageDlgIcon): TAlphaColor;
begin
  Result := CColorBackgroundDefault;
  case ATipo of
    TiAttention : Result := CColorBackgroundAttention;
    TiError     : Result := CColorBackgroundError;
    TiLike      : Result := CColorBackgroundLike;
    TiMessage   : Result := CColorBackgroundMessage;
    TiQuestion  : Result := CColorBackgroundQuestion;
  end;
end;

class function THDMessageDlgIconsSVG.ColorSvgIcon(ATipo: THDMessageDlgIcon): TAlphaColor;
begin
  Result := CColorSvgDefault;
  case ATipo of
    TiAttention: Result := CColorSvgAttention;
    TiError:     Result := CColorSvgError;
    TiLike:      Result := CColorSvgLike;
    TiMessage:   Result := CColorSvgMessage;
    TiQuestion:  Result := CColorSvgQuestion;
  end;
end;

class function THDMessageDlgIconsSVG.Icon(ATipo : THDMessageDlgIcon) : string;
begin
  case ATipo of
    TiAttention : Result := CIconAttention;
    TiError     : Result := CIconError;
    TiLike      : Result := CIconLike;
    TiMessage   : Result := CIconMessage;
    TiQuestion  : Result := CIconQuestion;
    else
      Result := '';
  end;
end;

end.
