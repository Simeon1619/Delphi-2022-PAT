unit dmSkool_u;

interface

uses
 System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB;

type
  TdatamodSkool = class(TDataModule)
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
      conComputer: TADOConnection;
      qryCourse, qryMarks, qryStudentInfo, qryTutor, qryCourseinfo : TADOQuery;
      dsrCourse, dsrMarks, dsrStudentInfo, dsrTutor, dsrCourseinfo : TDataSource;
  end;

var
  datamodSkool: TdatamodSkool;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdatamodSkool.DataModuleCreate(Sender: TObject);
var
  conString, scurdir : widestring;
begin
  conComputer := TADOConnection.Create(datamodSkool);

  qryCourseinfo := TADOQuery.Create(datamodSkool);
  dsrCourseinfo := tdatasource.Create(datamodSkool);

  qryCourse := TADOQuery.Create(datamodSkool);
  dsrCourse :=  tdatasource.Create(datamodSkool);

  qryMarks := TADOQuery.Create(datamodSkool);
  dsrMarks :=  tdatasource.Create(datamodSkool);

  qryStudentInfo := TADOQuery.Create(datamodSkool);
  dsrStudentInfo := tdatasource.Create(datamodSkool);

  qryTutor := TADOQuery.Create(datamodSkool);
  dsrTutor := tdatasource.Create(datamodSkool);

  scurdir := getcurrentdir;
  constring := 'Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Data Source='+scurdir +
  '\SkoolDataB.mdb;Mode=ReadWrite;Jet OLEDB:' +
  'System database="";Jet OLEDB:Registry Path="";Jet OLEDB:Database Password="";Jet '+
  'OLEDB:Engine Type=5;Jet OLEDB:Database Locking Mode=0;Jet OLEDB:Global Partial Bulk'+
  ' Ops=2;Jet OLEDB:Global Bulk Transactions=1;Jet OLEDB:New Database Password="";Jet OLEDB:Create '+
  'System Database=False;Jet OLEDB:Encrypt Database=False;Jet OLEDB:Don''t Copy Locale on '+
  'Compact=False;Jet OLEDB:Compact Without Replica Repair=False;Jet OLEDB:SFP=False;';
  //With DBModule's components do:
  //Assign the connection string to the connection

  with datamodSkool do
    begin
      conComputer.ConnectionString  := constring;
      conComputer.LoginPrompt := false;
      conComputer.Connected := True;

      qryStudentInfo.connection := conComputer;
      qryStudentInfo.SQL.Text :='SELECT * from tblStudentInfo';

      dsrStudentInfo.DataSet := qryStudentInfo;
      qryStudentInfo.Active := true;
      dsrStudentInfo.Enabled :=True;

      qryCourse.connection := conComputer ;
      qryCourse.SQL.Text :='SELECT * from tblCourse';

      dsrCourse.DataSet := qryStudentInfo;
      qryCourse.Active := true;
      dsrCourse.Enabled :=True;

      qryMarks.connection := conComputer ;
      qryMarks.SQL.Text :='SELECT * from tblMarks';

      dsrMarks.DataSet := qryMarks;
      qryMarks.Active := true;
      dsrmarks.Enabled :=True;

      qryTutor.connection := conComputer ;
      qryTutor.SQL.Text :='SELECT * from tblTutor';

      dsrTutor.DataSet := qryTutor;
      qryTutor.Active := true;
      dsrTutor.Enabled :=True;

      qryCourseinfo.connection := conComputer;
      qryCourseinfo.SQL.Text :='SELECT * from tblCourseInfo';

      dsrCourseinfo.DataSet := qryCourseinfo;
      qryCourseinfo.Active := true;
      dsrCourseinfo.Enabled :=True;

    end;
end;
//==============================================================================
end.
