unit icSettingsEditor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxLayoutControlAdapters, Vcl.Menus,
  dxLayoutContainer, Vcl.StdCtrls, cxButtons, cxClasses, dxLayoutControl,
  dxLayoutcxEditAdapters, cxContainer, cxEdit, dxCoreGraphics, cxDropDownEdit,
  cxButtonEdit, cxMaskEdit, cxSpinEdit, cxTextEdit,  icSettingsEditorController,
  System.IOUtils, System.Actions, Vcl.ActnList;

type
  TfrmSettingsEditor = class(TForm)
    dxLayoutControl1Group_Root: TdxLayoutGroup;
    dxLayoutControl1: TdxLayoutControl;
    btnClose: TcxButton;
    liClose: TdxLayoutItem;
    liSave: TdxLayoutItem;
    btnSave: TcxButton;
    lgControlButtons: TdxLayoutGroup;
    edServer: TcxTextEdit;
    liServer: TdxLayoutItem;
    edPort: TcxSpinEdit;
    liPort: TdxLayoutItem;
    edDBPath: TcxButtonEdit;
    liDB: TdxLayoutItem;
    cmbCharacterSet: TcxComboBox;
    liCharSet: TdxLayoutItem;
    dxLayoutAutoCreatedGroup1: TdxLayoutAutoCreatedGroup;
    ActionList1: TActionList;
    acSave: TAction;
    acClose: TAction;
    FileOpenDialog1: TFileOpenDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acSaveUpdate(Sender: TObject);
    procedure edPropertiesEditValueChanged(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edDBPathPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
    FisModified:Boolean;
    FSettingsEditorController: TSettingsEditorController;

    procedure LoadSettingsToUI;
    procedure GetSettingsFromUI;

    function Validate(out AErrorText: string;
                      out AFocusControl: TWinControl): Boolean;
   public
    { Public declarations }
  end;

var
  frmSettingsEditor: TfrmSettingsEditor;

implementation

{$R *.dfm}


resourcestring
  rsErrEmptyServer        = 'Укажите сервер.';
  rsErrInvalidPort        = 'Порт должен быть в диапазоне 1..65535.';
  rsErrEmptyDBPath        = 'Укажите файл базы данных.';
  rsErrDBFileNotFound     = 'Файл базы данных не найден:'#13#10;
  rsErrEmptyCharacterSet  = 'Укажите кодировку.';
  rsMsgUnsavedChanges     = 'Изменения не сохранены. Закрыть без сохранения?';
  rsDBFile = 'Выбор файла базы данных';


{ TfrmSettingsEditor }


procedure TfrmSettingsEditor.FormCreate(Sender: TObject);
begin
   FSettingsEditorController := TSettingsEditorController.Create;
   FSettingsEditorController.LoadSettings;
end;

procedure TfrmSettingsEditor.FormShow(Sender: TObject);
begin
   LoadSettingsToUI;
   FisModified:=false;
end;


procedure TfrmSettingsEditor.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if FIsModified then
    CanClose := MessageDlg(rsMsgUnsavedChanges, mtConfirmation, [mbYes, mbNo], 0) = mrYes
  else
    CanClose := True;
end;


procedure TfrmSettingsEditor.FormDestroy(Sender: TObject);
begin
  FreeAndNil(FSettingsEditorController);
end;


procedure TfrmSettingsEditor.LoadSettingsToUI;
begin
    edServer.Text := FSettingsEditorController.Settings.Server;
    edPort.Text := FSettingsEditorController.Settings.Port;
    edDBPath.Text := FSettingsEditorController.Settings.DatabasePath;
    cmbCharacterSet.Text := FSettingsEditorController.Settings.CharacterSet;
end;


procedure TfrmSettingsEditor.GetSettingsFromUI;
begin
  FSettingsEditorController.SaveSettings(
    Trim(edServer.Text),
    IntToStr(edPort.Value),
    Trim(edDBPath.Text),
    Trim(cmbCharacterSet.Text));
end;


function TfrmSettingsEditor.Validate(out AErrorText: string;
  out AFocusControl: TWinControl): Boolean;
var
  PortValue: Integer;
  DBPath: string;

begin
  AErrorText := '';
  AFocusControl := nil;
  Result := False;

  // Сервер
  if Trim(edServer.Text) = '' then
  begin
    AErrorText := rsErrEmptyServer;
    AFocusControl := edServer;
    Exit;
  end;

  //Порт
  if not TryStrToInt(Trim(edPort.Text), PortValue) or
     (PortValue < 1) or (PortValue > 65535) then
  begin
    AErrorText := rsErrInvalidPort;
    AFocusControl := edPort;
    Exit;
  end;

  DBPath := Trim(edDBPath.Text);
  if DBPath = '' then
  begin
    AErrorText := rsErrEmptyDBPath;
    AFocusControl := edDBPath;
    Exit;
  end;

  if not TFile.Exists(DBPath) then
  begin
    AErrorText := Format(rsErrDBFileNotFound, [DBPath]);
    AFocusControl := edDBPath;
    Exit;
  end;

  // Кодировка
  if Trim(cmbCharacterSet.Text) = '' then
  begin
    AErrorText := rsErrEmptyCharacterSet;
    AFocusControl := cmbCharacterSet;
    Exit;
  end;

  Result := True;
end;


procedure TfrmSettingsEditor.edDBPathPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  FileOpenDialog1.Title := rsDBFile;
  FileOpenDialog1.Options := FileOpenDialog1.Options + [fdoFileMustExist];

  if Trim(edDBPath.Text) <> '' then
  begin
    FileOpenDialog1.FileName := Trim(edDBPath.Text);
    FileOpenDialog1.DefaultFolder := ExtractFileDir(Trim(edDBPath.Text));
  end
  else
    FileOpenDialog1.FileName := '';

  with FileOpenDialog1.FileTypes.Add do
  begin
    DisplayName := 'Файлы базы данных Firebird (*.FDB)';
    FileMask    := '*.FDB';
  end;

  if FileOpenDialog1.Execute then
  begin
    if not SameText(Trim(edDBPath.Text), FileOpenDialog1.FileName) then
    begin
      edDBPath.Text := FileOpenDialog1.FileName;
      FisModified:=true;
    end;
  end;
end;

procedure TfrmSettingsEditor.edPropertiesEditValueChanged(
  Sender: TObject);
begin
  FisModified:=true;
end;


procedure TfrmSettingsEditor.acCloseExecute(Sender: TObject);
begin
  //
end;

procedure TfrmSettingsEditor.acSaveExecute(Sender: TObject);
var
  ErrorText: string;
  FocusControl: TWinControl;
begin
  if not Validate(ErrorText, FocusControl) then
  begin
    MessageDlg(ErrorText, mtError, [mbOK], 0);
    if Assigned(FocusControl) then
      FocusControl.SetFocus;
    Exit;
  end;

  GetSettingsFromUI;
  FIsModified := False;
end;

procedure TfrmSettingsEditor.acSaveUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled:=FisModified;
end;




end.
