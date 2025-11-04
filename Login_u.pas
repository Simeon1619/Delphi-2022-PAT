unit Login_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dmSkool_u, signininfo_u, Data.DB, Vcl.ComCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask, Vcl.Buttons,
  Vcl.Imaging.jpeg, System.UITypes, Menu_u, Math;

type
  Tfrmlog = class(TForm)
    imgBack: TImage;
    pnlBack: TPanel;
    lblPass: TLabel;
    lblNameNSr: TLabel;
    lblLengthPass: TLabel;
    lblUserLength: TLabel;
    btnLogin: TButton;
    btnSign: TButton;
    btnShow: TButton;
    bitHelp: TBitBtn;
    mskPass: TMaskEdit;
    msknamensr: TMaskEdit;
    lblWelcome: TLabel;
    btnBack: TButton;
    BitClose: TBitBtn;
    btnGiveRepport: TButton;
    btnMoreinfo: TButton;
    btnaddneAdmin: TButton;
    TmrStatus: TTimer;
    dbgUserinfo: TDBGrid;
    StatBarTime: TStatusBar;
    btnAddCourse: TButton;
    redOutput: TRichEdit;
    procedure btnSignClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnAddCourseClick(Sender: TObject);
    procedure btnMoreinfoClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure btnaddneAdminClick(Sender: TObject);
    procedure btnGiveRepportClick(Sender: TObject);
    procedure TmrStatusTimer(Sender: TObject);
    procedure bitHelpClick(Sender: TObject);
    procedure btnShowEnter(Sender: TObject);
    procedure btnShowExit(Sender: TObject);
    procedure btnShowMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnShowMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
    tTutor, tlogins : textfile;


  public
    { Public declarations }
    suser, sSur : String;
    iID : integer;
    procedure Getdata ;
    procedure emailDec(var sEmails : String);
    procedure teleDecrypt(var sTelephone : String);
    procedure restrictions;
    procedure passEncrypt(sEnpas: String);
    procedure passDecrypt(sDePas: String);
  end;

var
  frmlog: Tfrmlog;
  susername,sPassword, sAdminline, sadmindec: String;
  iNN, ID : integer;
  arrTelephone, arrNamenSur, arrUserpass, ArrEmail, ArrAdminname : Array[1..100] of String;
  arrID : Array[1..100] of Integer;
  bwork, bstudent, bTutor : Boolean;


implementation

{$R *.dfm}

{ TForm2 }                    //Deadla Le Roux ,  AdminPass12!

procedure Tfrmlog.bitHelpClick(Sender: TObject);
begin
   MessageDlg( 'Your password needs to be at least 8 characters long.Your username needs to be at least 5 characters long. There must be an cappend , uncapped and an number in your' +
  'password , as well as there shouldnt be an special character',mtinformation,[mbOK],0);
end;

procedure Tfrmlog.btnAddCourseClick(Sender: TObject);
var
  sCourseNaam, sSQL :String;
  icourseID,istudgo, iCourseAvg : Integer;
begin
  sCourseNaam := Inputbox('What is the course subject?','Course Subject:','Afrikaans');
  icourseID := randomRange(10000, 99999);
  istudgo := StrtoInt(Inputbox('How many students is going?','',''));
  iCourseAvg := StrtoInt(inputbox('The course average?','',''));


  datamodSkool.qryCourseinfo.First;
  while not datamodSkool.qryCourseinfo.Eof do
    begin
      if datamodSkool.qryCourseinfo['CourseID'] = icourseID then
        icourseID := randomRange(10000, 99999);
      datamodSkool.qryCourseinfo.Next;
    end;



  sSQL := 'INSERT INTO tblCourseInfo (CourseID, CourseName, StudentsGo, CourseAverage) VALUES ( ' +
  Inttostr(icourseID) + ',' + QuotedStr(sCourseNaam) + ',' + Inttostr(istudgo) + ',' + Inttostr(iCourseAvg) + ' ) ';

  dataModSkool.qryStudentInfo.SQL.Clear;
  dataModskool.qryStudentInfo.SQL.Add(sSQL);
  dataModskool.qryStudentInfo.ExecSQL;

  sSQL := 'SELECT * FROM tblStudentInfo';
  dataModskool.qryStudentInfo.SQL.Clear;
  dataModskool.qryStudentInfo.SQL.Add(sSQL);

  dataModskool.qryStudentInfo.Open;
  dataModSkool.qryStudentInfo.Refresh;




  dbguserinfo.Columns[0].Width := 50;
  dbguserinfo.Columns[1].Width := 90;
  dbgUserinfo.Columns[2].Width := 50;
  dbgUserinfo.Columns[3].Width := 50;
  dbgUserinfo.Columns[4].Width := 50;
  dbgUserinfo.Columns[5].Width := 50;
  dbgUserinfo.Columns[6].Width := 50;
  dbgUserinfo.Columns[7].Width := 50;
  dbgUserinfo.Columns[8].Width := 50;
  dbgUserInfo.Columns[2].Visible := false;
  dbgUserInfo.Columns[3].Visible := false;
  dbgUserInfo.Columns[5].Visible := false;

end;
//==============================================================================
procedure Tfrmlog.btnaddneAdminClick(Sender: TObject);
var
sAdminpass, snewAdmininfo, snewAdminpas, soneline, soneline1, scode  : String;
  i, iran, k, iram, islinleng : Integer;
  bfound, bcopy : Boolean;
begin
  bfound := false;
  sAdminpass := inputbox('The Tutor`s password','Please let the Tutor enter its password','');
  reset(tTutor);
  while not eof(tTutor) AND (bfound = false) do
    begin
      readln(tTutor,soneline);
      soneline := copy(soneline,pos(',',soneline)+1,length(sOneline));
      passdecrypt(soneline);
      soneline := sadmindec;
      if sAdminPass = soneline then
          bfound := true
      else
        begin
          showmessage('Please enter the correct password.');
          exit;
        end;

    end;
  bfound := false;
  snewAdmininfo := inputbox('New admins Admin name and Password','Enter here and seperate the password with a comma','');
  snewAdminpas := copy(sNewAdmininfo,pos(',',snewAdmininfo),length(snewAdmininfo));
  delete(sNewAdmininfo,pos(',',snewAdmininfo),length(snewAdmininfo));
  bfound := false;
  reset(tTutor);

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
      for I := 1 to 3 do
        begin
          if iran = 2 then
            begin
              islinleng := length(soneline1);
              scode := scode + copy(soneline1,randomrange(1,islinleng) ,1);
            end;
          if iran = 1 then
            begin
              islinleng :=  length(soneline);
              scode := scode + copy(soneline,randomrange(1,islinleng) ,1);
            end;
        end;

      datamodSkool.qryTutor.First;
      while not dataModSkool.qryTutor.Eof do
        begin
          if dataModSkool.qryTutor['TutorID'] = scode then
            begin
              bcopy := True;

            end
          else
            begin
              bcopy := false;
              break;
            end;

          dataModSkool.qryTutor.Next;
        end;
    end;

  showmessage('Your code is: ' + scode);
  while not eof(tTutor) AND (bfound = false) do
    begin
      if arrAdminname[i] = snewAdmininfo then
        begin
          showmessage('Please enter an other admin name');
          exit;
        end
      else
        begin

          bfound := True;
          passencrypt(snewAdminpas);
          datamodSkool.qryTutor.last;
          datamodSkool.qryTutor.insert;
          datamodSkool.qryTutor['TutorID'] := scode;
          datamodSkool.qryTutor['Password'] := snewAdminpas;
          datamodSkool.qryTutor['TutorID'] := snewAdmininfo;
          datamodSkool.qryTutor.Post;
        end;
    end;
  closefile(tTutor);
end;
//==============================================================================
procedure Tfrmlog.btnBackClick(Sender: TObject);
begin
  btnGiveRepport.Visible := false;
  btnmoreinfo.Visible := false;
  btnaddneAdmin.Visible := false;
  dbgUserinfo.visible := False;
  lblWelcome.Caption := 'Please login or create a new account';
  btnBack.Visible := false;
end;
//==============================================================================
procedure Tfrmlog.btnGiveRepportClick(Sender: TObject);
  var
  trepport : textfile;
  icount : Integer;
begin

  icount := 0;

  assignfile(trepport, datamodSkool.qryStudentInfo['FName'] + '.txt');

  repeat
    inc(icount);
  until arrnamenSur[icount] = datamodSkool.qryStudentInfo['FName']  ;


  rewrite(trepport);
  append(trepport);  // hulp was in die lyn ontvang van pieter
  writeln(trepport,arrNamenSur[icount]);
  writeln(trepport,'Telephone: '+ arrTelephone[icount]);
  writeln(trepport,'E-Mail: ' + arremail[icount]);

  writeln(trepport,'Sex: ' + datamodSkool.qryStudentInfo['Sex'] );
  writeln(trepport,'Age: ' + Inttostr(datamodSkool.qryStudentInfo['Age']));                                  //  skryf alles in n rapport in
  writeln(trepport,'Day the account was created: ' + datamodSkool.qryStudentInfo['DayAccountCreated']);
  closefile(trepport);
  showmessage('The textfile has been created and is ready for you to access it!');
end;
//==============================================================================
procedure Tfrmlog.btnLoginClick(Sender: TObject);
var
  i : integer;
  slogUsername, slogPassword, sOneline, sCompairUsername, sAdminline : string;
  bUser, bPassw : boolean   ;
begin
  getdata;

  assignfile(tlogins, 'LoginInfo.txt'); //file word geassign

    if not(FileExists('LoginInfo.txt')) then//maak die file reg
      begin
        rewrite(tlogins);
        reset(tlogins);
      end
    else
      reset(tlogins);
  susername := msknamensr.Text;
  slogUsername := msknamensr.Text;
  slogPassword := mskPass.Text;

  bUser := false;
  bPassw := false;
  bTutor := false;

  if length(slogUsername) = 0 then   //maak seker dat daar iets in die password en username textbox is
    begin
      MessageDlg('Username can not be empty', mtError, [mbOk], 0);
      closefile(tlogins);
      exit
    end;
  if length(slogPassword)= 0 then
    begin
      messageDlg('Your password can not be empty', mtError, [mbOk], 0);
      closefile(tlogins);
      exit
    end;

  reset(tTutor);
  reset(tlogins);
  while not eof(tlogins) and (bUser = false) do //kyk of username in data basis is
    begin


      readln(tTutor,sAdminline);
      readln(tlogins, sOneline);
                                                                  //Simeon le Roux,asdasd,6525

      sCompairUsername := Copy(sOneline, 1, pos(',',sOneline) - 1);


      if slogusername = sCompairUsername then
        begin

          bUser := true;
          delete(sOneline, 1, pos(',',sOneline));
          passDecrypt(sOneline);

          if slogpassword = sOneline then
            bPassw := true;

        end;
      sCompairUsername := Copy(sAdminline, 1, pos(',',sAdminline) - 1);
      if slogusername = sCompairUsername then                          // kyk of dit dalk `n admin is
        begin
          bTutor :=true;
          bUser := true;
          delete(sAdminline, 1, pos(',',sAdminline));
          passDecrypt(sAdminline);
          sAdminline := sadmindec;
          if slogpassword = sAdminline  then
            bpassw := true;

        end;



    end;

  if (bUser = True) and (bPassw = true) AND (bTutor = false) then             // as dit n user is,maar die admin nie
    Begin

      MessageDlg('Login successfully', mtConfirmation, [mbOk], 0);
      msknamensr.Clear;
      Mskpass.Clear;
      msknamensr.SetFocus;

      frmMenu.Show;
      frmlog.Hide;                                                         // maak volgende form oop



      for i := 1 to iNN do
          begin
            if arrNamenSur[i] = susername then
              begin
                ID := ArrID[i];                                         //Kry die user se ID
              end;

          end;

    End

  else
   if (buser = false) then
      MessageDlg('Username not found', mtError, [mbOk], 0)       // username bestaan nie
   else if not(bPassw) then
      MessageDlg('Password is incorrect', mterror, [mbOk], 0);   //username bestaan,maar user het verkeerd getik die password

  if (bTutor = True) and (bPassw = true) then                // admin is gevind so maak alles reg vir die admin
    begin
      redOutput.Visible:= true;
      redOutput.Lines.Add('ID' + #9 + 'Telephone' + #9 + 'E-mail');
      for I := 1 to iNN do
        begin
          redOutput.Lines.Add(Inttostr(arrID[i]) + ': ' + #9 + Arrtelephone[i] + #9 + arrEmail[i]);
        end;






      showmessage('Hello admin ' + slogusername );
      btnMoreInfo.Visible := true;
      btnMoreInfo.Left := 664;
      btnMoreInfo.Width := 75;
      btnMoreInfo.Top := 103;
      btnAddneAdmin.Visible := true;
      btnAddneAdmin.Width := 80;
      btnAddneAdmin.Left := 666;
      btnAddneAdmin.Top  := 189;
      btnGiveRepport.Visible := true;
      btnGiveRepport.Width := 75;
      btnGiveRepport.Left := 665;
      btnGiveRepport.Top := 287;

      dbgUserinfo.Visible := true;
      dbgUserinfo.Top := 103;
      dbgUserinfo.Width := 553;
      dbgUserinfo.Left := 90;
      lblWelcome.Caption := 'Welcome back.';
      dbgUserInfo.DataSource := datamodSkool.dsrStudentInfo;

      dbguserinfo.Columns[0].Width := 70;
      dbguserinfo.Columns[1].Width := 70;
      dbgUserinfo.Columns[4].Width := 70;
      dbgUserinfo.Columns[6].Width := 70;
      dbgUserinfo.Columns[7].Width := 70;
      dbgUserinfo.Columns[8].Width := 90;

      dbgUserInfo.Columns[2].Visible := false;
      dbgUserInfo.Columns[3].Visible := false;
      dbgUserInfo.Columns[5].Visible := false;

      pnlBack.Visible := False;
      btnAddCourse.Visible := true;

      datamodSkool.qryStudentInfo.First;
      btnBack.Visible := true;
      mskPass.Clear;
      msknamensr.Clear;

    end;                                              // form lyk nou baie anders vir die admin


  closefile(tlogins);
  closefile(tTutor);
  susername := slogusername;

end;
//==============================================================================
procedure Tfrmlog.btnMoreinfoClick(Sender: TObject);
begin
  frmMenu.Visible := true;
  frmlog.Visible := false;
end;
//==============================================================================
procedure Tfrmlog.btnShowEnter(Sender: TObject);
begin
mskpass.PasswordChar := #0 ;
end;

procedure Tfrmlog.btnShowExit(Sender: TObject);
begin
  mskPass.PasswordChar := '#' ;
end;

procedure Tfrmlog.btnShowMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
 mskPass.PasswordChar := #0 ;
end;

procedure Tfrmlog.btnShowMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
   mskPass.PasswordChar := '#' ;
end;

procedure Tfrmlog.btnSignClick(Sender: TObject);
var
  sOneline, sCompairUsername : string;
  bFound : boolean;
begin
  getdata;

  bwork := True;
  susername := msknamensr.Text;
  spassword := mskPass.Text;

  restrictions;
  if bwork = False then
    exit;

  bFound := false;

  assignfile(tlogins, 'LoginInfo.txt');
   if not(FileExists('LoginInfo.txt')) then//Kyk vir file en as dit nie bestaan nie,maak bestaan
     Begin
        rewrite(tlogins);
        reset(tlogins);
     End
  else
    reset(tlogins);

  datamodSkool.qryStudentInfo.First;
  while not eof(tlogins) and (bFound = false) do //kyk of die username bestaan
    begin
      readln(tlogins, sOneline);



      sCompairUsername := Copy(sOneline, 1, pos(',',sOneline) - 1);
        if susername = sCompairUsername then
          begin
            bfound := true;
          end;
    end;

  sOneLine := '';

  if bFound = false then //as username nie  bestaan nie,encrypt die password en "save" die account
    Begin
      passEncrypt(spassword);
      sOneLine := sUsername + ',' + sPassword;
      append(tlogins);
      writeln(tlogins , sOneline);
      arrNamenSur[iNN+1] := sUsername;
      arrUserpass[iNN+1] := spassword;                               // kry die persoon se ID en save sy username en password in array
      arrID[iNN+1] := iNN + 1;
      ID := iNN +1;

      MessageDlg('Username created successfully', mtConfirmation, [mbOk], 0);
      msknamensr.Clear;
      Mskpass.Clear;
      msknamensr.SetFocus;
      frmSigninfo.Show ;
      frmlog.hide;
    End
  else                  //Die usernaam bestaan so persoon moet n nuwe een maak.
    Begin
      MessageDlg('Username already exists', mtError, [mbOk], 0);
      msknamensr.SetFocus;
    End;
  closefile(tlogins);
end;
//==============================================================================
procedure Tfrmlog.emailDec(var sEmails: String);
var
  i, ipos : Integer;
  sord, suse : String;
begin
  ipos := StrtoInt(copy(sEmails,1,pos('.',sEmails)-1));           //decrypt email
  sord := char(ipos);
  delete(sEmails,1,pos('.',sEmails));
  suse := sord;

  for i := 1 to length(sEmails) do
    begin
      if pos('.',sEmails) > 0 then
        begin
          ipos := StrtoInt(copy(sEmails,1,pos('.',sEmails)-1));        //  kry getal
          sord := char(ipos);                                         // verander na character
          delete(sEmails,1,pos('.',sEmails));
          suse := suse +  sord;                                       //bou die string op
        end
      else
        begin
          ipos := strtoint(copy(sEmails,1,length(sEmails)));
          sord := char(ipos);                                         //selfde hier
          delete(sEmails,1,length(sEmails));
          suse := suse + sord;
          break;
        end;
    end;
   sEmails := suse;

end;
//==============================================================================
procedure Tfrmlog.FormCreate(Sender: TObject);
begin
 bStudent := false ;
 bTutor := false ;
end;
//==============================================================================
procedure Tfrmlog.Getdata;
var
  susnpa, stelie, semail : String;
begin
  datamodSkool.qryStudentInfo.First;
    assignfile(tlogins, 'LoginInfo.txt'); //file word geassign
   //maak die file reg
  rewrite(tlogins);
  iNN := 0;

  datamodSkool.qryStudentInfo.First;
  while not datamodSkool.qryStudentInfo.Eof do
    begin

      inc(iNN);
      susnpa := datamodSkool.qryStudentInfo['FName'] + ',' + datamodSkool.qryStudentInfo['Password']  ;
      stelie := datamodSkool.qryStudentInfo['PhoneNumber'];             //Stoor mense se goed in variables om dit dan weer in n array te stoor
      semail := datamodSkool.qryStudentInfo['email'];
      teleDecrypt(sTelie);
      emailDec(semail);                   // decrypt die variables om reg te maak vir die arrays



      arrNamenSur[iNN] := datamodSkool.qryStudentInfo['Fname'] ;
      arrUserpass[iNN] := datamodSkool.qryStudentInfo['Password'];
      arrTelephone[iNN] := sTelie;
      arrID[iNN] := datamodSkool.qryStudentInfo['StudentID'];
      ArrEmail[iNN] := semail;                                    //Alles word nou in die arrays gestoor vir loops en afvoer redes
      append(tlogins);
      writeln(tlogins, susnpa);
      datamodSkool.qryStudentInfo.next;                                     //Usernames en hul passwords word in n textfile gestoor

    end;

  assignfile(tTutor,'AdminInfo.txt');
  rewrite(tTutor);

  datamodSkool.qryTutor.First;
  while not datamodSkool.qryTutor.Eof do
    begin                                                   // die admin name en password word gedycrypt en gestoor in n textfile
      append(tTutor);
      writeln(tTutor,datamodSkool.qryTutor['Tname'] + ',' + datamodSkool.qryTutor['Password']);
      datamodSkool.qryTutor.Next;
    end;
  closefile(tTutor);
  closefile(tlogins);

end;
//==============================================================================
procedure Tfrmlog.passDecrypt(sDePas: String);
var
  i : Integer;
  sOneline : String;
begin
  soneline := sDePAs;
  for I := 1 to length(soneline) do
    begin
      dec(soneline[i],2);
    end;
  sadmindec := soneline;
end;
//==============================================================================
procedure Tfrmlog.passEncrypt(sEnpas: String);
var
  i : Integer;
begin
  for I := 1 to length(sEnpas) do
    begin
      inc(sEnpas[i],2);
    end;

end;
//==============================================================================
procedure Tfrmlog.restrictions;
var
  spasleng, sUserLength, slogUsername, slogPassword : string;
  iCaps, iUncap, iNum, ispes, i, iSpace : Integer  ;
begin

  sUserLength := msknamensr.Text;
  spasleng := mskpass.Text;
  suser := msknamensr.Text;                 //initialising
  spassword := mskpass.Text;
  slogUsername :=  msknamensr.Text;
  slogPassword := mskPass.Text;


  iNum := 0;
  iUncap := 0;
  iCaps := 0;
  iSpes := 0;
  iSpace := 0;

  if length(slogUsername) = 0 then   //maak seker dat daar iets in die password en username textbox is
    begin
      MessageDlg('Username can not be empty', mtError, [mbOk], 0);
      bwork := false;
      exit
    end;
  if length(slogPassword)= 0 then
    begin
      messageDlg('Your password can not be empty', mtError, [mbOk], 0);
      bwork := false;
      exit
    end;

  if Length(sUserLength) < 5 then                            //Username standarde
    begin
      MessageDlg( 'Username must be longer than 5 characters.', mtError, [mbOk], 0);
      closefile(tlogins);
      bwork := false;
      exit;
    end;
  if length(spasleng) < 8 then                              //Password standarde
    begin
       MessageDlg('Password needs to be longer than 8 characters.', mtError, [mbOk], 0);
       closefile(tlogins);
       bwork := false;
       exit;
    end;

  for I := 1 to Length(sPassword) do //Die uitvinding van no-nos van die password
    Begin
      if sPassword[i] in ['0'..'9'] then
        Inc(iNum)
      else
      if sPassword[i] in ['a'..'z'] then
        Inc(iUncap)
      else
      if sPassword[i] in ['A'..'Z'] then
        Inc(iCaps)
      else
      if sPassword[i] in ['!' , '@' , '#' , '$' , '%' , '^' , '&' , '*' , '(' , ')' ,
       '_' , '-' , '=' , '+' , '\' , '|' , '{' , '[' , '}' , ']' , ';' , ':' , '"' ,
       ',' , '<' , '.' , '>' , '?' , '/' , '`' , '~' ]then
        Inc(iSpes)
      else
      if sPassword[i] = ' ' then
        inc(iSpace);

    End;

  if (iNum = 0) or (iCaps = 0) or (iUncap = 0) or (ispes = 0) or (iSpace > 0) then //as daar no nos is dan stop die program
    Begin
      MessageDlg('The password must contain one number , '
       + 'capped letter, one uncapped letter and must have spesial '
       + 'characters and must have no spaces ' , mtError , [mbOk] , 0);
      mskPass.Clear;
      bwork := false;
      exit;
    End;

end;
//==============================================================================
procedure Tfrmlog.teleDecrypt(var sTelephone: String);
var
  i : Integer;
begin
  for I := 1 to length(sTelephone) do
    begin
      case sTelephone[i] of
        'ò' : sTelephone[i] := '0';
        '⌂' : sTelephone[i] := '1';
        'í' : sTelephone[i] := '2';
        'W' : sTelephone[i] := '3';
        '╕' : sTelephone[i] := '4';
        'u' : sTelephone[i] := '5';                  // telefoon nommer decrypt
        '█' : sTelephone[i] := '6';
        '┼' : sTelephone[i] := '7';
        '|' : sTelephone[i] := '8';
        'Ω' : sTelephone[i] := '9';
      end;
    end;

end;
//==============================================================================
procedure Tfrmlog.TmrStatusTimer(Sender: TObject);
begin
  StatbarTime.Panels[0].Text := timetostr(time) ;
  StatbarTime.Panels[2].Text := datetostr(date) ;
end;
//==============================================================================
end.
