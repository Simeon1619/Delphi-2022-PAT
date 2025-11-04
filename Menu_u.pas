unit Menu_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.Imaging.jpeg, oopMen_u, dmSkool_u ;

type
  TfrmMenu = class(TForm)
    imgMenuBack: TImage;
    pnlBackGrnd: TPanel;
    btnBack: TButton;
    stbTimeNuser: TStatusBar;
    stbUserinfo: TStatusBar;
    btnEditinfo: TButton;
    cmbfieldedit: TComboBox;
    btnSortASC: TButton;
    dbgUser: TDBGrid;
    redOutput: TRichEdit;
    btnSortDSC: TButton;
    btnDelete: TButton;
    tmrTime: TTimer;
    btnShowrec: TButton;
    btnTakepart: TButton;
    DBGCourses: TDBGrid;
    btnPayinfo: TButton;
    btnPay: TButton;
    btnAddmark: TButton;
    btnAverageadd: TButton;
    procedure btnSortASCClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CreateParams(var Params :TCreateParams); override;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSortDSCClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure tmrTimeTimer(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnShowrecClick(Sender: TObject);
    procedure btnTakepartClick(Sender: TObject);
    procedure btnPayinfoClick(Sender: TObject);
    procedure btnPayClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnAddmarkClick(Sender: TObject);
    procedure btnAverageaddClick(Sender: TObject);
    procedure btnEditinfoClick(Sender: TObject);
  private
    { Private declarations }
    objMenuOop :TMenuoop;
  public
    { Public declarations }
     procedure teleEncrypt(var sTelel: String);
     procedure mailencrypt(var sMail: String);
  end;

var
  frmMenu: TfrmMenu;

implementation

{$R *.dfm}

uses Login_u ;

procedure TfrmMenu.btnDeleteClick(Sender: TObject);
var
  sSQL, sInput : String;
begin
  sInput := Inputbox('Enter the course ID you like to delete','','12354');

  sSQL := 'DELETE FROM tblMarks WHERE CourseID = ' + sInput;
  datamodSkool.qryCourseinfo.SQL.Clear;
  datamodSkool.qryCourseinfo.SQL.ADD(sSQL);
  dataModskool.qryStudentInfo.ExecSQL;                              //  Tutor delete n course


  sSQL := 'SELECT * FROM tblMarks' ;
  datamodSkool.qryCourseinfo.SQL.Clear;
  datamodSkool.qryCourseinfo.SQL.ADD(sSQL);
  datamodSkool.qryCourseinfo.Open;

   dataModSkool.qryCourseinfo.Refresh;

  sSQL := 'DELETE FROM tblCourseInfo WHERE CourseID = ' + sInput;
  dataModSkool.qryStudentInfo.SQL.Clear;
  dataModskool.qryStudentInfo.SQL.Add(sSQL);
  dataModskool.qryStudentInfo.ExecSQL;

  sSQL := 'SELECT * FROM tblCourseInfo';
  dataModskool.qryCourseinfo.SQL.Clear;
  dataModskool.qryCourseinfo.SQL.Add(sSQL);
  dataModskool.qryCourseinfo.Open;

  dataModSkool.qryCourseinfo.Refresh;

    dbguser.Columns[0].Width := 70;
  dbguser.Columns[1].Width := 70;
  dbgUser.Columns[2].Width := 70;
  dbgUser.Columns[3].Width := 80;


end;
procedure TfrmMenu.btnEditinfoClick(Sender: TObject);
var
  sEdititem, sNewEdit : String;
  rlength, rweight : Real;
  icount : Integer;
begin
  sEdititem := cmbfieldedit.Text;
  sNewEdit := Inputbox('Please enter the new info','ENter new info about '+ sEdititem,'');     // persoon select wat hy wil edit en voeg in wat die nuwe is
  if sEdititem = '' then
    begin
      messagedlg('Please select the field you want to edit', mtError, [mbOk], 0);
      exit;
    end;
  datamodSkool.qryStudentInfo.first;

  icount := 0;
  datamodSkool.qryStudentInfo.Edit;

  while not datamodSkool.qryStudentInfo.Eof do
    begin
      inc(icount);
      if datamodSkool.qryStudentInfo['StudentID'] = ID then
        begin

          datamodSkool.qryStudentInfo.Edit;


          if sEdititem = 'Telephone' then
            begin
              arrTelephone[icount] := sNewEdit;
              teleEncrypt(sNewEdit);
               datamodSkool.qryStudentInfo[sEdititem] := sNewEdit;              // edit telefoon
               datamodSkool.qryStudentInfo.Post;
              stbUserinfo.Panels[0].Text := arrTelephone[icount]  ;
              break;
            end
          else if sEdititem = 'E-Mail' then
            begin
              ArrEmail[icount] := sNewedit;
              mailencrypt(sNewEdit);
               datamodSkool.qryStudentInfo[seditItem] := sNewedit;        // edit email
               datamodSkool.qryStudentInfo.Post;
              break;
            end



        end;
      datamodSkool.qryStudentInfo.Next;

    end;
end;

//==============================================================================
procedure TfrmMenu.btnAddmarkClick(Sender: TObject);
var
sSort : string;
begin
  if (datamodSkool.qryMarks['Mark'] = 0) AND (bTutor = false) then
    begin
      datamodSkool.qryMarks.Edit;
      datamodSkool.qryMarks['Mark'] := StrtoInt(inputbox('Enter your mark out of 100','Enter here :','60'));
      datamodSkool.qryMarks.Post;
      redOutput.Clear;
      sSort := 'ASC';
      objMenuOop := Tmenuoop.createoverload(sSort);
      objMenuOop.SortAsc;
      objMenuOop.tostring;
       MessageDlg( 'Change has been made!',mtinformation,[mbOK],0);
    end
  else if btutor = True then
    begin
      datamodSkool.qryMarks.Edit;
      datamodSkool.qryMarks['Mark'] := StrtoInt(inputbox('Enter your mark out of 100','Enter here :','60'));
      datamodSkool.qryMarks.Post;
      redOutput.Clear;
      sSort := 'ASC';
      objMenuOop := Tmenuoop.createoverload(sSort);
      objMenuOop.SortAsc;
      objMenuOop.tostring;
      MessageDlg( 'Change has been made!',mtinformation,[mbOK],0);
    end;


end;
//==============================================================================
procedure TfrmMenu.btnAverageaddClick(Sender: TObject);
begin
  datamodSkool.qryCourseinfo.Edit;
  datamodSkool.qryCourseinfo['CourseAverage'] := Strtoint(Inputbox('Enter the average','Enter here','69'));
  datamodSkool.qryCourseinfo.Post;
   MessageDlg( 'Change has been made!',mtinformation,[mbOK],0);
end;
//==============================================================================
procedure TfrmMenu.btnBackClick(Sender: TObject);
begin
  frmMenu.Visible := False;
  frmlog.Visible := true;
end;
//==============================================================================
procedure TfrmMenu.btnPayClick(Sender: TObject);
var
  scoursiD, soneline : String;
  icount : Integer;
  rAmountPaid, rPrice, rPayingamount, rNeededAmou : real;
begin
  soneline := '';
  icount := 0;
  while not datamodSKool.qryMarks.Eof do
    begin
      if ID = datamodSkool.qryMarks['StudentID'] then
        begin
          inc(icount);
          soneline :=  datamodSkool.qryMarks['CourseID'] + ', ' + soneline ;
        end;
    end;
  if icount = 0 then
    begin
      showmessage('You have nothing to pay');
      exit;
    end;
   showmessage('Course/s ' + soneline+ ' can be payed');
   scoursid := inputbox('What course are you paying for?','','');

  datamodSkool.qryCourseinfo.First;
  while not datamodSkool.qryCourseinfo.eof do
    begin
      if scoursid = datamodSkool.qryCourseinfo['CourseID'] then
        begin
          soneline := datamodSkool.qryCourseinfo['CourseName'];
        end;
      datamodSkool.qryCourseinfo.Next;
    end;

  datamodSkool.qryCourse.First;
  while not datamodSkool.qryCourse.eof do
    begin
      if soneline = datamodSkool.qryCourse['CourseName'] then
        rPrice := datamodSkool.qryCourse['Price'];
      datamodSkool.qryCourse.Next;
    end;

  dataModSkool.qryMarks.First;
  while datamodSkool.qryMarks.Eof do
    begin
      if (scoursid = datamodSkool.qryMarks['CourseID']) AND (ID = datamodSkool.qryMarks['StudentID']) then
        begin
          ramountpaid := datamodSkool.qryMarks['Payed'];
        end;
      dataModSkool.qryMarks.Next;
    end;
                                                 //(amount1, ffCurrency, 8, 4));
  rNeededAmou := rprice - ramountpaid;
  Showmessage('You paid ' + floattostrf(ramountpaid,ffFixed,8,2) + ' out of ' + floattostrF(rprice,ffFixed,8,2) + '. You owe: ' + floattostrF(rNeededAmou,ffFixed,8,2));

  rPayingamount := StrtoFloat(Inputbox('Amount paying out of ' + floattostrF(rNeededAmou,ffFixed,8,2),'','' ));

  ramountpaid := ramountpaid + rpayingamount;

  datamodSkool.qryMarks.First;
  while not datamodSkool.qryMarks.eof do
    begin
      if (scoursid = datamodSkool.qryMarks['CourseID']) AND (ID = datamodSkool.qryMarks['StudentID']) then
        begin
          datamodSkool.qryMarks.Edit;
          datamodSkool.qryMarks['Payed'] := ramountpaid;
          datamodSkool.qryMarks.Post;
        end;
      dataModSkool.qryMarks.Next;
    end;

 MessageDlg( 'Succesfully paid!',mtinformation,[mbOK],0);


end;
//==============================================================================
procedure TfrmMenu.btnPayinfoClick(Sender: TObject);
var
  rPaid : Real;
  bfound : Boolean;
  soneline : String;
begin
  redOutput.clear;
  bfound  := false;
  datamodSkool.qryMarks.First;
  while (not datamodSkool.qryMarks.Eof) or (bfound = false) do
    begin
      if ID = datamodSkool.qryMarks['StudentID'] then
        begin
          bfound := true;
          soneline := ' For course ' + Inttostr(dataModSkool.qryMarks['CourseID']) + ' You have paid ' + Inttostr(datamodSkool.qryMarks['Payed']);

        end;
      datamodSKool.qryMarks.Next;
      redOutput.Lines.Add(sOneline);

    end;

  if bfound = false then
    begin
      redOutput.lines.Add('You have not joined a course.');
    end;

end;
//==============================================================================
procedure TfrmMenu.btnShowrecClick(Sender: TObject);
var
  sName, sage, sSex, scellphone, sEmail, sDayAccountCreated : String;
  i : Integer;
begin
  redOutput.Clear;
  datamodSkool.qryStudentInfo.First;
  i := 0;
  repeat
    inc(i);
    sCellphone := arrTelephone[i];
    sEmail := ArrEmail[i];
    sName := SUsername;
    sage := datamodSkool.qryStudentInfo['Age'];
    sSex := dataModSkool.qryStudentInfo['Sex'];
    sDayAccountCreated := dataModSkool.qryStudentInfo['DayAccountCreated'];
    datamodSkool.qryStudentInfo.Next;
  until ID = arrID[i] ;
  objMenuOop := tMenuoop.create(sname,sage,ssex,scellphone,semail,sdayaccountcreated);
  objMenuOop.displayinfo;

end;
//==============================================================================
procedure TfrmMenu.btnSortASCClick(Sender: TObject);
var
  sSort : String;
begin
  redOutput.Clear;
  sSort := 'ASC';
  objMenuOop := Tmenuoop.createoverload(sSort);
  objMenuOop.SortAsc;
  objMenuOop.tostring;

end;
//==============================================================================
procedure TfrmMenu.btnSortDSCClick(Sender: TObject);
var
  sSort : String;
begin
  redOutput.Clear;
  sSort := 'DESC';
  objMenuOop := Tmenuoop.createoverload(sSort);
  objMenuoop.SortDESC;
  objMenuOop.tostring;
end;
//==============================================================================
procedure TfrmMenu.btnTakepartClick(Sender: TObject);
var
  sSQL, scourseID, sCourseNaam, sinc : String;
  rPaid : real;
  iMark : Integer;
begin
  //tblmarks
  scourseID := inputbox('What course are you taking part in','Course ID :','');
  rpaid := StrtoFloat(Inputbox('How much are you paying?', 'Enter here:','50'));
  iMark := 0;

  datamodSkool.qryCourseinfo.First;
  while not datamodSkool.qryCourseinfo.Eof do
    begin
      if scourseID = datamodSkool.qryCourseinfo['CourseID'] then
        sCourseNaam := datamodSkool.qryCourseinfo['CourseName'];
      dataModSkool.qryCourseinfo.next;

    end;
    sinc := '1';
  sSQL := 'INSERT INTO tblMarks (CourseID, Mark, CourseName, StudentID, Payed) VALUES ( ' + scourseID + ',' +
          InttoStr(imark) + ',' + QuotedStr(sCourseNaam) + ',' + Inttostr(ID)
          + ',' + FloattostrF(rpaid,FFfixed,10,2 )+   ' ) ';


  dataModSkool.qryMarks.SQL.Clear;
  dataModskool.qryMarks.SQL.Add(sSQL);
  dataModskool.qryMarks.ExecSQL;

  sSQL := 'SELECT * FROM tblMarks';
  dataModskool.qryMarks.SQL.Clear;
  dataModskool.qryMarks.SQL.Add(sSQL);

  dataModskool.qryMarks.Open;
  dataModSkool.qryMarks.Refresh;


  datamodSkool.qryCourseinfo.First;
  while not datamodSkool.qryCourseinfo.Eof do
    begin
      if scourseID = datamodSkool.qryCourseinfo['CourseID'] then
        begin
          datamodSkool.qryCourseinfo.Edit;
          datamodSkool.qryCourseinfo['StudentsGo'] := datamodSkool.qryCourseinfo['StudentsGo'] +1 ;
        end;
      datamodSkool.qryCourseinfo.Next;
    end;
   MessageDlg( 'Change has been made!',mtinformation,[mbOK],0);
//  sSQL := 'UPDATE tblCourseInfo SET StudentsGo = StudentsGo + '  + sinc + ' WHERE CourseID = ' + QuotedStr(scourseID);
//
//  datamodSkool.qryCourseinfo.SQL.Text := sSQL;
//  datamodSkool.qryCourseinfo.ExecSQL;
//  datamodSkool.qryCourseinfo.Active := false;
//  datamodSkool.qryCourseinfo.SQL.Text := 'SELECT * FROM tblCourseInfo' ;
//  datamodSkool.qryCourseinfo.Active := True;


end;
//==============================================================================
procedure TfrmMenu.CreateParams(var Params: TCreateParams);
begin
  inherited;
  Params.ExStyle := Params.ExStyle OR WS_EX_APPWINDOW;              // icon vir window
end;
//==============================================================================
procedure TfrmMenu.FormActivate(Sender: TObject);
var
  sSQL : String;
  I: Integer;
begin
if btutor = true then
    begin

      btnTakepart.Visible := False;
      btnPayInfo.Visible := false;
      btnPay.Visible := false;
      btnShowrec.Visible := false;

      DBGCOurses.Columns[2].Visible := false;
      DBGCOurses.Columns[3].Visible := false;
      DBGCOurses.Columns[5].Visible := false;
      DBGCOurses.Columns[0].Width := 50;
      DBGCOurses.Columns[1].Width := 90;
      DBGCOurses.Columns[4].Width := 90;
      DBGCOurses.Columns[6].Width := 90;
      DBGCOurses.Columns[7].Width := 90;
      DBGCOurses.Columns[8].Width := 90;

      btnSortDSC.Left := 776;
      btnSortDSC.Top := 159;
      btnSortDSC.Width := 75;

      frmMenu.ClientHeight := 641;
      frmMenu.ClientWidth := 911;
      frmMenu.Height := 680;
      frmMenu.Width := 927;

   

      DBGCourses.Visible := false;
      DBGCourses.Height := 275;
      DBGCourses.left := 656;
      DbgCourses.Top := 306;
      dbgCourses.Width := 545;

      cmbFieldedit.Visible := false;
      btnEditinfo.Visible := false;


    end
  else
    begin
      frmMenu.Width := 1135;
      frmMenu.ClientHeight := 641;
      frmMenu.ClientWidth := 1119;
      frmMenu.Height := 680;

      btnSortASC.Left := 776;
      btnSortAsc.Top := 120;
      btnSortASC.Width := 75;
      btnSortDSC.Left := 872;
      btnSortDSC.Top := 120;
      btnSortDSC.Width := 75;

      dbgUser.Height := 275;
      dbgUSer.Left := 16;
      dbgUSer.Top := 306;
      dbgUSer.Width := 545;

      dbgUser.Height := 275;
      dbgUser.Left := 16;
      dbgUSer.Top := 306;
      dbgUser.Width := 601;

      DBGCourses.Height := 275;
      DBGCourses.left := 567;
      DbgCourses.Top := 306;
      dbgCourses.Width := 545;

      DBGCourses.Visible := true;
      DBGCourses.DataSource := datamodSkool.dsrMarks;
      btnDelete.Visible := false;
      btnaverageADD.Visible := false;
      for I := 1 to 50 do
        begin
          if arrNamenSur[i] = sUsername then
            begin
              ID := arrID[i];
              break;
            end;
        end;
      sSQL := 'SELECT CourseID, Mark, CourseName, Payed FROM tblMarks WHERE StudentID =  ' + InttoStr(ID) ;
      dataModSkool.qryMarks.SQL.Clear;
      dataModskool.qryMarks.SQL.Add(sSQL);
      dataModskool.qryMarks.ExecSQL;


      dataModskool.qryMarks.Open;

      DBGCOurses.Columns[2].Width := 90;

    end;
end;
//==============================================================================
procedure TfrmMenu.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  application.Terminate;
end;
//==============================================================================
procedure TfrmMenu.FormCreate(Sender: TObject);
var
  sSQL : String;
begin
  dbgUser.DataSource := datamodsKool.dsrCourseinfo;
  DBGCourses.DataSource := datamodSkool.dsrCourse;
//  redOutput.Paragraphs

  redoutput.Paragraph.TabCount := 11;
  redoutput.Paragraph.Tab[0] := 45;
  redoutput.Paragraph.Tab[1] := 45;
  redoutput.Paragraph.Tab[2] := 45;
  redoutput.Paragraph.Tab[3] := 45;
  redoutput.Paragraph.Tab[4] := 45;
  redoutput.Paragraph.Tab[5] := 45;
  redoutput.Paragraph.Tab[6] := 45;
  redoutput.Paragraph.Tab[7] := 45;
  redoutput.Paragraph.Tab[8] := 45;
  redoutput.Paragraph.Tab[9] := 45;
  redoutput.Paragraph.Tab[10] := 45;

  dbguser.Columns[0].Width := 45;
  dbguser.Columns[1].Width := 45;
  dbgUser.Columns[2].Width := 45;
  dbgUser.Columns[3].Width := 45;





end;
procedure TfrmMenu.mailencrypt(var sMail: String);
VAR
  i : Integer;
  sNewenc : String;
begin
   sNewenc := Inttostr(ord(sMail[1]));
  for I := 2 to length(sMail) do
    sNewenc := sNewenc + '.' + Inttostr(ord(sMail[i]));
  sMail := sNewenc;                                    // encrypt die email
  datamodSkool.qryStudentInfo.Edit;
  datamodSkool.qryStudentInfo['email'] := sMail;
end;

//==============================================================================
procedure TfrmMenu.teleEncrypt(var sTelel: String);
var
  I: Integer;
begin
  for I := 1 to length(sTelel) do
    begin
      case sTelel[i] of
        '0' : sTelel[i] := 'ò';
        '1' : sTelel[i] := '⌂';
        '2' : sTelel[i] := 'í';
        '3' : sTelel[i] := 'W';
        '4' : sTelel[i] := '╕';
        '5' : sTelel[i] := 'u';
        '6' : sTelel[i] := '█';
        '7' : sTelel[i] := '┼';
        '8' : sTelel[i] := '|';      //telefoon encrypt
        '9' : sTelel[i] := 'Ω';

      end;
    end;
  datamodSkool.qryStudentInfo.Edit;
  datamodSkool.qryStudentInfo['Telephone'] := sTelel;

end;

procedure TfrmMenu.tmrTimeTimer(Sender: TObject);
begin
  stbTimeNuser.Panels[0].Text := timetostr(time) ;
  stbTimeNuser.Panels[2].Text := datetostr(date) ;
  stbTimeNuser.Panels[1].Text := susername;


end;
//==============================================================================
end.
