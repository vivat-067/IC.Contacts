unit icContactsPersonEditor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  System.Actions, Vcl.ActnList,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxLayoutControlAdapters, Vcl.Menus, dxLayoutContainer, Vcl.StdCtrls,
  cxButtons, cxClasses, dxLayoutControl, dxLayoutcxEditAdapters, cxContainer,
  cxEdit, cxMaskEdit, cxDropDownEdit, cxTextEdit, Vcl.ComCtrls, dxCore,
  cxDateUtils, cxCalendar, cxGroupBox, cxRadioGroup,
  icContactsRegisterController, icContactsRegisterModels;

type
  TfrmContactsPersonEditor = class(TForm)
    dxLayoutControl1Group_Root: TdxLayoutGroup;
    dxLayoutControl1: TdxLayoutControl;
    btnClose: TcxButton;
    liClose: TdxLayoutItem;
    liSave: TdxLayoutItem;
    btnSave: TcxButton;
    lgControlButtons: TdxLayoutGroup;
    edID: TcxTextEdit;
    liID: TdxLayoutItem;
    ActionList1: TActionList;
    acSave: TAction;
    acClose: TAction;
    edLastName: TcxMaskEdit;
    liLastName: TdxLayoutItem;
    liMiddleName: TdxLayoutItem;
    edMiddleName: TcxMaskEdit;
    liFirstName: TdxLayoutItem;
    edFirstName: TcxMaskEdit;
    rgGender: TcxRadioGroup;
    liGender: TdxLayoutItem;
    edBirthDate: TcxDateEdit;
    liBirthDate: TdxLayoutItem;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutAutoCreatedGroup1: TdxLayoutAutoCreatedGroup;
    dxLayoutItem1: TdxLayoutItem;
    dxLayoutSeparatorItem1: TdxLayoutSeparatorItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acSaveUpdate(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edEditorPropertiesChange(Sender: TObject);
  private
    FController: TContactsRegisterController;
    FMode: TEditorMode;
    FIsSaved: Boolean;
    FIsModified: Boolean;

    procedure LoadPersonToUI;
    procedure SeUIState;

    function ReadPersonFromUI: TPersonData;
    function ValidatePersonData(const APerson: TPersonData): Boolean;
    function SaveData(const APerson: TPersonData): Boolean;
  public
    procedure Init(AController: TContactsRegisterController; AMode: TEditorMode);
  end;

var
  frmContactsPersonEditor: TfrmContactsPersonEditor;

implementation

{$R *.dfm}

resourcestring
  rsCaptionCreate      = 'Добавление карточки';
  rsCaptionView        = 'Просмотр карточки';
  rsCaptionEdit        = 'Редактирование карточки';
  rsFillRequiredFields = 'Заполните обязательные поля: Фамилия, Имя, Пол и Дата рождения.';
  rsFutureBirthDate    = 'Дата рождения не может быть больше текущей даты.';

{ TfrmContacsPersonEditor }

procedure TfrmContactsPersonEditor.FormCreate(Sender: TObject);
begin
  FIsSaved := False;
  FIsModified := False;
end;

procedure TfrmContactsPersonEditor.FormShow(Sender: TObject);
begin
  if FMode in [cemCreate, cemEdit] then
    edLastName.SetFocus;
end;

procedure TfrmContactsPersonEditor.Init(AController: TContactsRegisterController; AMode: TEditorMode);
begin
  FController := AController;
  FMode := AMode;

  FIsSaved := False;
  SeUIState;

  if not (FMode in [cemCreate]) then
    LoadPersonToUI;

  FIsModified := False;
end;

procedure TfrmContactsPersonEditor.LoadPersonToUI;
var
  PersonData: TPersonData;
begin
  if Assigned(FController) and FController.GetCurrentPersonData(PersonData) then
  begin
    edID.Text          := IntToStr(PersonData.ID);
    edLastName.Text    := PersonData.LastName;
    edFirstName.Text   := PersonData.FirstName;
    edMiddleName.Text  := PersonData.MiddleName;
    edBirthDate.Date   := PersonData.BirthDate;
    rgGender.EditValue := PersonData.Gender;
  end;
end;

procedure TfrmContactsPersonEditor.SeUIState;
var
  IsEditable: Boolean;
begin
  IsEditable := FMode in [cemCreate, cemEdit];

  case FMode of
    cemCreate:
      begin
        Caption := rsCaptionCreate;
        liID.Visible := False;

        edLastName.Clear;
        edFirstName.Clear;
        edMiddleName.Clear;
        edBirthDate.Clear;
        if rgGender.Properties.Items.Count > 0 then
          rgGender.ItemIndex := 0;
      end;

    cemView:
      begin
        Caption := rsCaptionView;
        liID.Visible := True;
        edID.Properties.ReadOnly := True;
      end;

    cemEdit:
      begin
        Caption := rsCaptionEdit;
        liID.Visible := True;
        edID.Properties.ReadOnly := True;
      end;
  end;

  liSave.Visible := IsEditable;

  edLastName.Properties.ReadOnly   := not IsEditable;
  edFirstName.Properties.ReadOnly  := not IsEditable;
  edMiddleName.Properties.ReadOnly := not IsEditable;
  rgGender.Properties.ReadOnly     := not IsEditable;
  edBirthDate.Properties.ReadOnly  := not IsEditable;
end;

function TfrmContactsPersonEditor.ValidatePersonData(const APerson: TPersonData): Boolean;
begin
  Result := False;

  if (APerson.LastName = '') or (APerson.FirstName = '') or
     (APerson.Gender = '') or (APerson.BirthDate = 0) then
  begin
    MessageDlg(rsFillRequiredFields, mtWarning, [mbOK], 0);
    Exit;
  end;

  if APerson.BirthDate > Date then
  begin
    MessageDlg(rsFutureBirthDate, mtWarning, [mbOK], 0);
    edBirthDate.SetFocus;
    Exit;
  end;

  Result := True;
end;

function TfrmContactsPersonEditor.ReadPersonFromUI: TPersonData;
begin
  Result := Default(TPersonData);
  if FMode in [cemView, cemEdit] then
    Result.ID := StrToIntDef(edID.Text, 0);

  Result.LastName   := Trim(edLastName.Text);
  Result.FirstName  := Trim(edFirstName.Text);
  Result.MiddleName := Trim(edMiddleName.Text);
  Result.Gender     := VarToStr(rgGender.EditValue);

  if edBirthDate.Date > 0 then
    Result.BirthDate := edBirthDate.Date;
end;

function TfrmContactsPersonEditor.SaveData(const APerson: TPersonData): Boolean;
begin
  Result := False;

  case FMode of
    cemCreate:
      Result := FController.AddPerson(APerson);
    cemEdit:
      // Заглушка: Result := FController.UpdatePerson(APerson);
      Result := False;
  end;

  if Result then
  begin
    FIsSaved := True;
    FIsModified := False;
  end
  else if FController.ErrorStr <> '' then
    MessageDlg(FController.ErrorStr, mtWarning, [mbOK], 0);
end;

procedure TfrmContactsPersonEditor.acCloseExecute(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TfrmContactsPersonEditor.acSaveExecute(Sender: TObject);
var
  PersonData: TPersonData;
begin
  PersonData := ReadPersonFromUI;

  if not ValidatePersonData(PersonData) then
    Exit;

  if SaveData(PersonData) then
    ModalResult := mrOk;
end;

procedure TfrmContactsPersonEditor.acSaveUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled := (FMode in [cemCreate, cemEdit]) and FIsModified;
end;

procedure TfrmContactsPersonEditor.edEditorPropertiesChange(Sender: TObject);
begin
  FIsModified := True;
end;

procedure TfrmContactsPersonEditor.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (ModalResult = mrOk) and (FMode in [cemCreate, cemEdit]) and (not FIsSaved) then
    CanClose := False;
end;

end.

