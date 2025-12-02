unit Unit4;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls,  Vcl.StdCtrls, Vcl.Forms, Vcl.Dialogs
  ,System.JSON
  {ffmpeg}
  ,ffmpeg_types,
  libavcodec,
  libavdevice,
  libavfilter,
  libavformat,
  libavutil,
  libpostproc,
  libswresample,
  libswscale,
  FH.FFMPEG.PROBE

  ;

type
  TForm4 = class(TForm)
    Label1: TLabel;
    edtVideoFilesPath: TEdit;
    Button1: TButton;
    GroupBox1: TGroupBox;
    Memo1: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation
uses mystrutils,myioutils;

{$R *.dfm}
function GetVideoMediaData(input_file:string):string;forward;

function IsAudioAAC(const Filename: string;out codecName:string): Boolean;
var
  jsondata,tmp:string;
begin
   codecName:='未知';
   result:=false;
   jsondata:=GetVideoMediaData(Filename);
 //  Form4.Memo1.Lines.Add(jsondata);
   if jsondata.Contains('"streams":') then
   begin
      tmp:=rightstr(jsondata,'"streams":');
      if tmp.Contains('"Audio:') then
      begin
          tmp:=rightstr(tmp,'"Audio:').Replace('\/','/');
          tmp:=rightstr(tmp,'"name":').Replace('\/','/');
          codecName:=leftstr(tmp,',').Replace('"','').Replace(' ','').ToLower;
          if 'aac'=codecName then
            Result:=true;
      end;
   end;
end;

function GetVideoMediaData(input_file:string):string;
var
   results:string;
begin
    Result:='';
    results:='';
    TMediaInfo.Create(input_file).SetAsync(false).Error(
      procedure(const Sender: TObject; AMessage: string)
      begin
        Form4.Memo1.Lines.Add(AMessage+'：'+input_file);
      end).Probe(
      procedure(const Sender: TObject; const JSONObject : TJSONObject)
      begin
        results:=JSONObject.ToJSON;
      end);
    result:=results;
end;


procedure TForm4.Button1Click(Sender: TObject);
var
  LVideoFiles:TStrings;
  codecName:string;
begin
Button1.Caption:='正在检测'; Button1.Enabled:=false;
edtVideoFilesPath.Enabled:=false;
sleep(100);application.ProcessMessages;
Memo1.Clear;
LVideoFiles:=TStringList.Create;
try
  myioutils.FindFiles(edtVideoFilesPath.Text,LVideoFiles,'*.mp4');
  for var i:=0 to LVideoFiles.Count-1 do
  begin
     if FileExists(LVideoFiles[i]) then
     begin

         if Not IsAudioAAC(LVideoFiles[i],codecName) then
         begin
            Memo1.Lines.Add('视频中的音频编解码器是'+codecName+'类型：'+LVideoFiles[i]);
         end;
     end;
  end;  //for i end
 ShowMessage('完成视频中音频编解码的检测！');
finally
  FreeAndNil(LVideoFiles);
  Button1.Caption:='开始检测'; Button1.Enabled:=true;
  edtVideoFilesPath.Enabled:=true;
end;
end;

procedure TForm4.FormCreate(Sender: TObject);
begin
Memo1.Clear;
end;

end.
