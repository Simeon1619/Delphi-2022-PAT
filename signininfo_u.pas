unit signininfo_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Samples.Spin, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.DBCtrls, dmSkool_u, Menu_u, math,
  Vcl.Imaging.jpeg;

type
  TfrmSigninfo = class(TForm)
    pnlBack: TPanel;
    lblAge: TLabel;
    lblEm: TLabel;
    lblSex: TLabel;
    lblTele: TLabel;
    cmbSex: TComboBox;
    btnOk: TBitBtn;
    edtMail: TEdit;
    edtTele: TEdit;
    spnAge: TSpinEdit;
    memOutput: TDBMemo;
    memOutput1: TDBMemo;
    imgSignBack: TImage;
    procedure FormActivate(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure CreateParams(var Params :TCreateParams); override;
  private
    { Private declarations }
  public
    { Public declarations }
    stele,seMail : String;
    iAge : Integer;
    procedure teleEncrypt(var sTelel: String);
    procedure mailencrypt(var seMail: String);
  end;

var
  frmSigninfo: TfrmSigninfo;

implementation

{$R *.dfm}

uses Login_u ;

procedure TfrmSigninfo.btnOkClick(Sender: TObject);
var
  i, iran, iram, islinleng, icourseID, istud : Integer;
  sSex, soneline, soneline1, scode : String;
  k: Integer;
  bCopy : Boolean;
const
  Alfa = ['a'..'z', 'A'..'Z'];
begin
  sTele := edtTele.Text;
  seMail := edtMail.Text;           //max length vir email is 320 characters
  sSex := cmbSex.Text;
  iAge := spnAge.Value;

//==============================================================================
                              // Check of als reg is

  if (edtTele.Text = '') or (length(edtTele.Text) <> 10) then
    begin
      MessageDlg('Please enter your cellphone number correctly', mtError, [mbOk], 0);
      edttele.Clear;
      edtTele.SetFocus;
      exit;
    end;
  for I := 1 to length(edtTele.text) do
    if (edtTele.text[i] in Alfa) then
      begin
        MessageDlg('Please enter your cellphone number correctly', mtError, [mbOk], 0);
        edttele.Clear;
        edtTele.SetFocus;
        exit;
      end;


  if (edtMail.Text = '') or (pos('@',edtmail.Text) = 0) then
    begin
      MessageDlg('Please enter your e-mail correctly', mtError, [mbOk], 0);
      edtMAil.Clear;
      edtMail.SetFocus;
      exit;
    end;
//==============================================================================

  for I := 1 to INN do
    begin
      if sTele = ArrTelephone[i] then
        begin
          if messagedlg(arrNamenSur[i] + ' has this number. Do you want to make this person your contact number?',
          mtConfirmation, [mbYes, mbNo], 0) = MrNo then
            begin
              edtTele.SetFocus;
              MessageDlg('Please enter the correct cellphone number.', mtError, [mbOk], 0);                         // kyk vir dieselfde nommer
              exit;
            end
          else
            MessageDlg(arrNamenSur[i] + ' shall be your contact person.', mtInformation, [mbOk], 0);


        end;
    end;


  ArrTelephone[ID] := sTele;
  arrEmail[ID] := seMail;

  teleEncrypt(sTele) ;
  mailencrypt(seMail);                               //encrypt die goed wat moet encrypt
//==============================================================================
  bcopy := true;
  while bCopy = True do
    begin
      soneline := '';
      soneline1 := '';
      scode := '';
      for I := 1 to 10 do
        begin
          iran := randomrange(0,9);
          soneline := soneline + inttostr(iran);
          for k := 1 to 10 do
            begin
              iram := randomrange(50,100);
              soneline1 := soneline1 + inttostr(iram);
            end;

        end;
      iran := randomrange(1,3);


      for I := 1 to 4 do
        begin
          if iran = 2 then
            begin
              islinleng := length(soneline1);
              scode := scode + copy(soneline1,randomrange(1,islinleng) ,1);
            end;
          if iran = 1 then
            begin
              islinleng := length(soneline1);
              scode := scode + copy(soneline1,randomrange(1,islinleng) ,1);
            end;
        end;


      datamodSkool.qryStudentInfo.First;
      while not dataModSkool.qryStudentInfo.Eof do
        begin
          if dataModSkool.qryStudentInfo['StudentiD'] = scode then
            begin
              bcopy := True;
            end
          else
            begin
              bcopy := false;
              break;
            end;
          datamodSkool.qryStudentInfo.Next;
        end;



    end;
   datamodSkool.qryStudentInfo.last;
  datamodSkool.qryStudentInfo.Insert;
  datamodSkool.qryStudentInfo['StudentID'] := scode;
// ===================================================
  icourseID := Strtoint(Inputbox('What course are you taking part in?','CourseID:', '88888'));
  datamodSkool.qryStudentInfo['Age'] := iAge;
  datamodSkool.qryStudentInfo['Sex'] := sSex;
  datamodSkool.qryStudentInfo['DayAccountCreated'] := datetostr(date);
  datamodSkool.qryStudentInfo['CourseCode'] := icourseID;
  datamodSkool.qryStudentInfo['FName'] := sUsername;
  datamodSkool.qryStudentInfo['Password']:= spassword;
  datamodSkool.qryStudentInfo['PhoneNumber']:= stele;
  datamodSkool.qryStudentInfo['email']:= seMail;

  datamodSkool.qryStudentInfo.Post;
  datamodSkool.qryCourseinfo.First;

  while not datamodSkool.qryCourseinfo.Eof do
    begin
      if datamodSkool.qryCourseinfo['CourseID'] = icourseID then
        begin
          datamodSkool.qryCourseInfo.edit;
          istud := datamodSkool.qryCourseinfo['StudentsGo'] + 1;

          datamodSkool.qryCourseInfo['StudentsGo'] := istud ;
          dataModskool.qrycourseInfo.post;
          break;
        end;
      datamodSkool.qryCourseinfo.Next;
    end;


  edtTele.Clear;
  edtMail.Clear;
  spnAge.Value := 14;


  frmMenu.Show;
  frmSigninfo.Hide;                              // vertoon volgende form


end;
//==============================================================================
procedure TfrmSigninfo.CreateParams(var Params: TCreateParams);
begin
  inherited;
  Params.ExStyle := Params.ExStyle OR WS_EX_APPWINDOW;
end;
//==============================================================================
procedure TfrmSigninfo.FormActivate(Sender: TObject);
var
  i, k : integer;
  soutput : String;
begin
  sOutput := '';
  for i := 1 to 18 + 2 do
    sOutput := sOutput + '#';
  memOutput.Lines.Add(sOutput);
  memOutput1.Lines.Add(sOutput);
  for i := 1 to 18 do
    begin
      sOutput := '#';
      for k := 1 to 18 do
        sOutput := sOutput + '^';
      sOutput := sOutput + '#';
      memOutput.Lines.Add(sOutput);
      memOutput1.Lines.Add(sOutput);
    end;
  sOutput := '';
  for i := 1 to 18 + 2 do
    sOutput := sOutput + '#';
  memOutput.Lines.Add(sOutput);
  memOutput1.Lines.Add(sOutput);

  memOutput.Enabled := false;
  memOutput1.Enabled := false;
end;
//==============================================================================
procedure TfrmSigninfo.mailencrypt(var seMail: String);
VAR
  i : Integer;
  sNewenc : String;
begin
  sNewenc := Inttostr(ord(seMail[1]));
  for I := 2 to length(seMail) do
    sNewenc := sNewenc + '.' + Inttostr(ord(seMail[i]));  // mail encrypt
  semail := sNewenc;
end;
//==============================================================================
procedure TfrmSigninfo.teleEncrypt(var sTelel: String);
var
  I: Integer;
begin
  for I := 1 to length(sTelel) do
    begin
      case sTelel[i] of
        '0' : sTelel[i] := 'ò';
        '1' : sTelel[i] := '⌂';
        '2' : sTelel[i] := 'í';
        '3' : sTelel[i] := 'W';                                    //telefoon encrypt
        '4' : sTelel[i] := '╕';
        '5' : sTelel[i] := 'u';
        '6' : sTelel[i] := '█';
        '7' : sTelel[i] := '┼';
        '8' : sTelel[i] := '|';
        '9' : sTelel[i] := 'Ω';

      end;
    end;

end;
//==============================================================================
end.
