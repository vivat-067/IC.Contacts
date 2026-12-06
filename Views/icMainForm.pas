//-------------------------------------------------------------------- --
//            InfoCards: Реестр контактов.
// --------------------------------------------------------------------
// Демонстрационный проект информационной системы для ведения базы данных 
// физических лиц и управления их контактной информацией.
//----------------------------------------------------------------------
// RAD Delphi 11.1 / DevExpress 24.2
// Vit Vatkov   vivat-067@mail.ru

unit icMainForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxGroupBox, cxLabel, cxClasses, dxLayoutContainer, dxLayoutControl,
  dxLayoutControlAdapters, Vcl.Menus, Vcl.StdCtrls, cxButtons, System.Actions,
  Vcl.ActnList, dxCore, dxSkinsForm, dxLayoutLookAndFeels,System.StrUtils,
  icResourcesDM,  icMainController, icDatabaseDM, icContactsRegisterFrame;

type

  TfrmMain = class(TForm)
    grpHeader: TcxGroupBox;
    labAppHeader: TcxLabel;
    gbBottomControls: TcxGroupBox;
    lcBottomControls: TdxLayoutControl;
    lcBottomControlsGroup_Root: TdxLayoutGroup;
    lgDB: TdxLayoutGroup;
    liDBConnect: TdxLayoutItem;
    btnDBConnect: TcxButton;
    ActionList1: TActionList;
    acDBConnect: TAction;
    acExitApp: TAction;
    liExitApp: TdxLayoutItem;
    btnExitApp: TcxButton;
    panClientContainer: TcxGroupBox;
    liAppVersionInfo: TdxLayoutItem;
    acSettingsEditor: TAction;
    liSettings: TdxLayoutItem;
    btnSettings: TcxButton;
    dxSkinController1: TdxSkinController;
    procedure acDBConnectExecute(Sender: TObject);
    procedure acDBConnectUpdate(Sender: TObject);
    procedure acExitAppExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure acSettingsEditorExecute(Sender: TObject);
    procedure acSettingsEditorUpdate(Sender: TObject);
  private
    { Private declarations }
    FMainController: TMainController;

    FContactsRegisterFrame: TfraContactsRegister;
    procedure CreateContactsRegisterFrame;

    procedure SetFormCaption(APrimary:string; AExt:string='');
    procedure DisplayVersionInfo;
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

uses
  icUtils,
  icAppVersionInfo,
  icSettingsEditor;

{$R *.dfm}


resourcestring
  rsAppCaption = 'Тестовый модуль';
  rsAppCustomerName = 'VVV';
  rsAppIsBusyWarning = 'Выполняется загрузка данных из базы. Пожалуйста, дождитесь завершения операции перед выходом.';

  reDBConnectionErr = 'Не удалось подключиться к БД ';
  rsDBFailedDisconnect = 'Не удалось безопасно закрыть соединение с базой данных. Попробуйте еще раз.';


  rsExitAppQuery = 'Вы хотите завершить работу и выйти из приложения?';


procedure TfrmMain.FormCreate(Sender: TObject);
begin
  FMainController := TMainController.Create(dmDB.FDConnection1, dmDB.FDPhysFBDriverLink1);
  SetFormCaption(rsAppCaption);
  DisplayVersionInfo;
end;

procedure TfrmMain.FormDestroy(Sender: TObject);
begin
  FreeAndNil(FContactsRegisterFrame);
  FreeAndNil(FMainController);
end;

procedure TfrmMain.SetFormCaption(APrimary:string; AExt: string='');
begin
  Self.Caption := ifthen(AExt.IsEmpty,APrimary,Format('%s - %s', [APrimary, AExt]))
end;

procedure TfrmMain.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin

 if Assigned(FContactsRegisterFrame) and FContactsRegisterFrame.IsBusy then
  begin
    MessageDlg(rsAppIsBusyWarning, mtInformation, [mbOK], 0);
    CanClose := False;
    Exit;
  end;

  if MessageDlg(rsExitAppQuery, mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
  begin
    CanClose := False;
    Exit;
  end;

  if Assigned(FContactsRegisterFrame) then
    FContactsRegisterFrame.Done;

  CanClose := FMainController.DisconnectFromDB;

  if not CanClose then
    ShowMessage(rsDBFailedDisconnect);

end;


procedure TfrmMain.CreateContactsRegisterFrame;
begin
   if not Assigned(FContactsRegisterFrame) then
   begin
    FContactsRegisterFrame := TfraContactsRegister.Create(Self);
      SetFrameParent(panClientContainer, FContactsRegisterFrame);
     FContactsRegisterFrame.Init(dmDB.FDConnection1);
   end;
end;

procedure TfrmMain.DisplayVersionInfo;
begin
  liAppVersionInfo.CaptionOptions.Text:= Format('Версия: %s (%s)',
     [TAppVersionInfo.ToShortString, TAppVersionInfo.ToAssembleyString]);
end;

procedure TfrmMain.acDBConnectExecute(Sender: TObject);
begin
  if FMainController.ConnectToDB then begin
     CreateContactsRegisterFrame;
     SetFormCaption(rsAppCaption, rsAppCustomerName);
  end else
    MessageDlg(reDBConnectionErr + #13#10 +
               FMainController.ErrorStr, mtError, [mbOK], 0);
end;

procedure TfrmMain.acDBConnectUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled := not FMainController.isDBConnected;
end;

procedure TfrmMain.acExitAppExecute(Sender: TObject);
begin
  Close;
end;


procedure TfrmMain.acSettingsEditorExecute(Sender: TObject);
begin
 var frmSettingsEditor := TfrmSettingsEditor.Create(nil);
  try
    if frmSettingsEditor.ShowModal = mrOk then
    begin
       //
    end;
  finally
    FreeAndNil(frmSettingsEditor);
  end;
end;

procedure TfrmMain.acSettingsEditorUpdate(Sender: TObject);
begin
   (Sender as TAction).Enabled := not FMainController.isDBConnected;
end;

initialization
  TdxVisualRefinements.LightBorders := True;

end.

