unit Forma_Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  Vcl.StdCtrls, Vcl.Buttons,shellApi;

type
  TFormaPrincipal = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Button1: TButton;
    Image1: TImage;
    Image2: TImage;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    Button2: TBitBtn;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormaPrincipal: TFormaPrincipal;

implementation

{$R *.dfm}

uses Forma_LCD;


procedure TFormaPrincipal.BitBtn1Click(Sender: TObject);
begin
  try
        ShellExecute(FormaLCD.handle,nil,pChar('C:\Users\jesus\Desktop\Tecnológico\Septimo semestre\Leng. y Aut. II\PROYECTO HIBRIDO MULTIPLATAFORMA\TxtCiscoScript\reglas-semanticas.txt'),nil,nil,sw_shownormal);
    except
          ShowMessage('No se ha encontrado el texto');
    end;
end;

procedure TFormaPrincipal.BitBtn2Click(Sender: TObject);
begin
  try
        ShellExecute(FormaLCD.handle,nil,pChar('C:\Users\jesus\Desktop\Tecnológico\Septimo semestre\Leng. y Aut. II\PROYECTO HIBRIDO MULTIPLATAFORMA\TxtCiscoScript\codigo_intermedio_ciscoscript.txt'),nil,nil,sw_shownormal);
    except
          ShowMessage('No se ha encontrado la App');
    end;
end;

procedure TFormaPrincipal.BitBtn3Click(Sender: TObject);
begin
  try
        ShellExecute(FormaLCD.handle,nil,pChar('https://github.com/jeespinosabe/CiscoScript'),nil,nil,sw_shownormal);
    except
          ShowMessage('No se ha encontrado la App');
    end;
end;

procedure TFormaPrincipal.BitBtn4Click(Sender: TObject);
begin
  try
    ShellExecute(FormaLCD.Handle, nil,
      'java',
      PChar('-jar "C:\Users\jesus\Desktop\Tecnológico\Septimo semestre\Leng. y Aut. II\PROYECTO HIBRIDO MULTIPLATAFORMA\ARBOL EXPRESION JAVA\ArbolExpresiones.jar"'),
      nil, SW_SHOWNORMAL);
  except
    showMessage('No se encontro la aplicacion');
  end;
end;

procedure TFormaPrincipal.BitBtn5Click(Sender: TObject);
begin
  try
        ShellExecute(FormaLCD.handle,nil,pChar('https://drive.google.com/file/d/1RG2YEWqMv7_hr_oGvsk8OZrWa-Dg01cr/view'),nil,nil,sw_shownormal);
    except
          ShowMessage('No se ha encontrado la App');
    end;
end;

procedure TFormaPrincipal.Button1Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TFormaPrincipal.Button2Click(Sender: TObject);
begin
  FormaLCD.show;
end;

end.
