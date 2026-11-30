program InfoCardsApp;

uses
  Vcl.Forms,
  icMainForm in 'Views\icMainForm.pas' {frmMain},
  icAppVersionInfo in 'Helpers\icAppVersionInfo.pas',
  icResourcesDM in 'Resources\icResourcesDM.pas' {dmResources: TDataModule},
  icSettingsEditor in 'Views\icSettingsEditor.pas' {frmSettingsEditor},
  InfoCardsApp.dxSettings in 'InfoCardsApp.dxSettings.pas',
  icMainController in 'Classes\icMainController.pas',
  icSettingsEditorController in 'Classes\icSettingsEditorController.pas',
  icDBConnectionService in 'Services\icDBConnectionService.pas',
  icSettingsStorageService in 'Services\icSettingsStorageService.pas',
  icDatabaseSettings in 'Models\icDatabaseSettings.pas',
  icDatabaseDM in 'Core\icDatabaseDM.pas' {dmDB: TDataModule},
  icContactsRegisterFilter in 'Models\icContactsRegisterFilter.pas' {fraContactsRegister: TFrame},
  icContactsRegisterController in 'Classes\icContactsRegisterController.pas',
  icContactsRegisterFrame in 'Views\icContactsRegisterFrame.pas' {fraContactsRegister: TFrame},
  icContactsRegisterDBService in 'Services\icContactsRegisterDBService.pas',
  icUtils in 'Helpers\icUtils.pas',
  icConverters in 'Helpers\icConverters.pas',
  icContactsRegisterModels in 'Models\icContactsRegisterModels.pas',
  icContactsPersonEditor in 'Views\icContactsPersonEditor.pas' {frmContactsPersonEditor},
  icContactsContactInfoEditor in 'Views\icContactsContactInfoEditor.pas' {frmContactsContactInfoEditor};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmResources, dmResources);
  Application.CreateForm(TdmDB, dmDB);
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
