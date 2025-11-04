program Login_p;

uses
  Vcl.Forms,
  Login_u in 'Login_u.pas' {frmlog},
  dmSkool_u in 'dmSkool_u.pas' {datamodSkool: TDataModule},
  signininfo_u in 'signininfo_u.pas' {frmSigninfo},
  Menu_u in 'Menu_u.pas' {frmMenu},
  oopMen_u in 'oopMen_u.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tfrmlog, frmlog);
  Application.CreateForm(TdatamodSkool, datamodSkool);
  Application.CreateForm(TfrmSigninfo, frmSigninfo);
  Application.CreateForm(TfrmMenu, frmMenu);
  Application.Run;
end.
