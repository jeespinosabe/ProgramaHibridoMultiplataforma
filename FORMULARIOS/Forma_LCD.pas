unit Forma_LCD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls,ShellAPI,MMSystem;

type
  TFormaLCD = class(TForm)
    Panel1: TPanel;
    Image1: TImage;
    Image2: TImage;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    memoAsm: TMemo;
    editPrograma: TEdit;
    editTexto: TEdit;
    btnExportar: TButton;
    Image3: TImage;
    laHora: TLabel;
    btnCerrar: TButton;
    Label4: TLabel;
    procedure btnCerrarClick(Sender: TObject);
    procedure btnExportarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    emu86,enter,APOSTROFE,INICIO,FIN,programa: String;Archivo: TextFile;
    prog, mensaje:String;
  end;

var
  FormaLCD: TFormaLCD;

implementation

{$R *.dfm}

procedure TFormaLCD.btnCerrarClick(Sender: TObject);
begin
  close;
end;

procedure TFormaLCD.btnExportarClick(Sender: TObject);
begin
  try
    prog:='C:\Users\jesus\Downloads'+editPrograma.Text+'.asm';
    mensaje:=editTexto.text;
    if (length(prog)<>0) AND (Length(mensaje)<>0) THEN
    BEGIN
      emu86:='.MODEL SMALL'+ENTER+
      '.STACK'+ENTER+
      '.DATA'+ENTER+
      'CADENA DB '+APOSTROFE+
      editTexto.Text+APOSTROFE+ENTER+
      '.CODE'+ENTER+ENTER+
      INICIO+ENTER+ENTER+
      'MOV DX,2040H'+ENTER+
      'MOV SI,0'+ENTER+
      'MOV AL,CADENA[SI]'+ENTER+
      'OUT DX,AL'+ENTER+FIN;

      //Creación del archivo
      AssignFile(Archivo,prog);
      Rewrite(Archivo);
      Write(Archivo,emu86);
      laHora.Caption:='Hora de envío '+TimeToStr(now);
      sndPlaySound('C:\Users\jesus\Desktop\Tecnológico\Septimo semestre\Leng. y Aut. II\PROYECTO HIBRIDO MULTIPLATAFORMA\SONIDOS\new-notification-022-370046.wav',
      SND_FILENAME or SND_ASYNC);
      closeFile(Archivo);
      memoAsm.lines.LoadFromFile(prog);
      //
      shellExecute(FormaLCD.handle,nil,pChar(prog),nil,nil,SW_SHOWNORMAL);
  end
  else
  begin
      showMessage('Favor de proporcionar datos');
  end;//if-else

  except
    showMessage('Error.');
  end; //fin try

end;

procedure TFormaLCD.FormActivate(Sender: TObject);
begin
  enter:=#13#10;
  APOSTROFE:='''';
  INICIO:='MOV AX,@DATA'+ENTER+
  'MOV DS,AX'+ENTER;

  FIN:='MOV AX,4C00H'+ENTER+
  'INT 21H'+ENTER+
  'END';
  Programa:='';
end;

end.
