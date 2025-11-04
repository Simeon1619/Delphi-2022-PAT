unit oopMen_u;

interface

uses SysUtils, dmSkool_u;

type

  TMenuoop = class(TObject)

  private
  var
    fName, fAge, fSex, fCellphone, fEmail, fDayaccountCreated, fsort : String;

    arrCourseName: Array[1..11] of String;
    arrCourseID : Array[1..11,1..50] of Integer;
    arrStudente : array[1..11,1..50] of String;
    icountStud : integer;
  public
     constructor create(sName, sage, sSex, scellphone, sEmail, sDayAccountCreated : String );
     constructor createoverload(sSort: String) ;
     procedure SortAsc;
     procedure SortDESC;
     procedure displayinfo;
     procedure tostring;
     function getName:string;
     function getAge:string;
     function getSex:string;
     function getCellphone:string;
     function getEmail:string;
     function getDayAccountCreated:string;
  end;

implementation

uses Menu_u ;

constructor TMenuoop.create(sName, sage, sSex, scellphone, sEmail,
  sDayAccountCreated : String);
begin
  fName := sNAme;
  fage := sAge;
  fsex := sSex ;
  fcellphone := sCellphone;
  fEmail :=  sEmail;
  fDayaccountCreated := sDayAccountCreated;
end;
//==============================================================================
constructor TMenuoop.createoverload(sSort: String);
begin
  fsort := sSort;
end;
//==============================================================================
procedure TMenuoop.displayinfo;
begin
  frmMenu.redOutput.Lines.Add('Your Info:'+ #13 + 'Name: ' +  getname + #13 +
    'Age: ' + getAge + #13 + 'Sex: ' + getSex + #13 + 'Cellphone number : ' + getCellphone +
    #13 + 'E-mail: ' + getEmail + #13 + 'Day your account was created: ' + getDayAccountCreated) ;
end;
//==============================================================================
function TMenuoop.getAge: string;
begin
  result := fAge;
end;
//==============================================================================
function TMenuoop.getCellphone: string;
begin
  result := fCellphone
end;
//==============================================================================
function TMenuoop.getDayAccountCreated: string;
begin
  result := fDayaccountCreated;
end;
//==============================================================================
function TMenuoop.getEmail: string;
begin
  result := femail;
end;
//==============================================================================
function TMenuoop.getName: string;
begin
  result := fName;
end;
//==============================================================================
function TMenuoop.getSex: string;
begin
  result := fsex;
end;
//==============================================================================
procedure TMenuoop.SortAsc;
var
  i, k,icount : Integer;
  sInfoName, sName : String;
begin

  frmMenu.redOutput.Lines.Add('Vak Naam' + #9 +'ID and students going');

  datamodSkool.qryCourseinfo.Sort := 'CourseName ASC';
  datamodSkool.qryCourse.Sort := 'CourseName ASC';
  datamodSkool.qryCourseinfo.First;
  datamodSkool.qryCourse.First;
  fsort := 'ASC';
 icountStud := 0;
  for I := 1 to 11 do
    begin
      arrCourseName[i] := datamodSkool.qryCourse['CourseName'];
      icount := 0;
      for k := 1 to 50 do
        begin
          sinfoName := datamodSkool.qryCourseinfo['CourseName'];
          sName := datamodSkool.qryCourse['CourseName'];

          if sName = sinfoName then
            begin
              if dataModSkool.qryCourseinfo['StudentsGo'] = 0 then
                break
              else
                begin
                  arrStudente[i,k] :=  datamodSkool.qryCourseinfo['StudentsGo'];
                  arrCourseID[i,k] := datamodSkool.qryCourseinfo['CourseID'];
                  inc(icount);
                end;

            end
          else
            begin
              icountstud := icount;
              break;
            end;



          datamodSkool.qryCourseinfo.Next;
        end;
      datamodSkool.qryCourse.Next;
    end;
end;
//==============================================================================
procedure TMenuoop.SortDESC;
var
  i, k, icount : Integer;
  sInfoName, sName : String;
begin
  datamodSkool.qryCourseinfo.Sort := 'CourseName DESC';
  datamodSkool.qryCourse.Sort := 'CourseName DESC';
  datamodSkool.qryCourseinfo.First;
  datamodSkool.qryCourse.First;
  fsort := 'DESC';
  icountStud := 0;
  for I := 1 to 11 do
    begin
      arrCourseName[i] := datamodSkool.qryCourse['CourseName'];
      icount := 0;

      for k := 1 to 50 do
        begin
          sinfoName := datamodSkool.qryCourseinfo['CourseName'];
          sName := datamodSkool.qryCourse['CourseName'];

          if sName = sinfoName then
            begin
              if dataModSkool.qryCourseinfo['StudentsGo'] = 0 then
                break
              else
              begin
                arrStudente[i,k] :=  datamodSkool.qryCourseinfo['StudentsGo'];
                arrCourseID[i,k] := datamodSkool.qryCourseinfo['CourseID'];
                inc(icount);
              end;


            end
          else
            begin
              icountstud := icount;
              break;
            end;



          datamodSkool.qryCourseinfo.Next;
        end;
      datamodSkool.qryCourse.Next;

    end;


end;
//==============================================================================
procedure TMenuoop.tostring;
var
  I,k: Integer;
  soneline, svak : String;
begin
  k := 1;
  if fsort = 'ASC' then
    begin
      soneline :='';
      datamodSkool.qryCourseinfo.First;
      for I := 1 to 11 do
        begin
          svak := arrCourseName[i]  ;
          soneline := '';
          k := 1;
          while not datamodSkool.qryCourseinfo.Eof do
            begin
              if (arrStudente[i,k] = '') or (arrCourseID[i,k] = 0) then
                begin
                  break;
                end
              else
                begin
                  soneline := soneline + #9 + Inttostr(arrCourseID[i,k]) + ': ' + arrStudente[i,k]  ;
                  inc(k);
                  datamodSkool.qryCourseinfo.Next;
                end;
            end;
          frmMenu.redOutput.Lines.Add(svak + #9 +soneline);
        end;
    end;
  if fsort = 'DESC' then
    begin
      soneline :='';
      datamodSkool.qryCourseinfo.First ;
      for I := 1 to 11 do
        begin
          svak := arrCourseName[i]  ;
          soneline := '';
          k := 1;
          while not datamodSkool.qryCourseinfo.Eof do
            begin
              if (arrStudente[i,k] = '') or (arrCourseID[i,k] = 0) then
                begin
                  break;
                end
              else
                begin
                  soneline := soneline + #9 + Inttostr(arrCourseID[i,k]) + ': ' + arrStudente[i,k]  ;
                  inc(k);
                  datamodSkool.qryCourseinfo.Next;
                end;

            end;
          frmMenu.redOutput.Lines.Add(svak + #9 +soneline);
        end;
    end;
end;
//==============================================================================
end.
