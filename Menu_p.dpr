program Menu_p;

uses
  Vcl.Forms,
  Menu_u in 'Menu_u.pas' {frmMenusigns},
  DMSkool_u in 'DMSkool_u.pas' {DataModule1: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMenusigns, frmMenusigns);
//  Application.CreateForm(dmSkool, TdmSkool);
  Application.Run;
end.
