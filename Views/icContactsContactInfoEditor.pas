unit icContactsContactInfoEditor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  System.Actions, Vcl.ActnList, Data.DB,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxLayoutControlAdapters, Vcl.Menus, dxLayoutContainer, Vcl.StdCtrls,
  cxButtons, cxClasses, dxLayoutControl, dxLayoutcxEditAdapters, cxContainer,
  cxEdit, cxMaskEdit, cxDropDownEdit, cxTextEdit,
  icContactsRegisterController, icContactsRegisterModels;

type
  TfrmContactsContactInfoEditor = class(TForm)
    dxLayoutControl1Group_Root: TdxLayoutGroup;
    dxLayoutControl1: TdxLayoutControl;
    btnClose: TcxButton;
    liClose: TdxLayoutItem;
    liSave: TdxLayoutItem;
    btnSave: TcxButton;
    lgControlButtons: TdxLayoutGroup;
    ActionList1: TActionList;
    acSave: TAction;
    acClose: TAction;
    edContactInfo: TcxTextEdit;
    liContactInfo: TdxLayoutItem;
    lgMain: TdxLayoutGroup;
    cmbContactType: TcxComboBox;
    liContactType: TdxLayoutItem;
    dxLayoutItem1: TdxLayoutItem;
    dxLayoutSeparatorItem1: TdxLayoutSeparatorItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acSaveUpdate(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edEditorPropertiesChange(Sender: TObject);
    procedure EditorPropertiesChange(Sender: TObject);
  private
    FController: TContactsRegisterController;
    FMode: TEditorMode;
    FPersonID: Integer;
    FIsSaved: Boolean;
    FIsModified: Boolean;

    procedure FillContactTypesCombo;
    procedure LoadContactInfoToUI;
    procedure SetUIState;

    function ReadContactFromUI: TContactData;
    function ValidateContactData(const AContact: TContactData): Boolean;
    function SaveData(const AContact: TContactData): Boolean;
  public
    procedure Init(AController: TContactsRegisterController; AMode: TEditorMode; APersonID: Integer);
  end;

var
  frmContactsContactInfoEditor: TfrmContactsContactInfoEditor;

implementation

{$R *.dfm}

uses
  icConverters;

resourcestring
  rsCaptionCreate     = 'Новая контактная информация';
  rsCaptionView       = 'Контактная информация (просмотр)';
  rsCaptionEdit       = 'Контактная информация (изменение)';
  rsSelectContactType = 'Выберите тип контакта из списка.';
  rsEnterContactInfo  = 'Введите значение контакта.';

{ TfrmContactsContactInfoEditor }

procedure TfrmContactsContactInfoEditor.FormCreate(Sender: TObject);
begin
  FIsSaved := False;
  FIsModified := False;
  FPersonID := -1;
end;

procedure TfrmContactsContactInfoEditor.FormShow(Sender: TObject);
begin
  if FMode in [cemCreate, cemEdit] then
  begin
    if cmbContactType.ItemIndex >= 0 then
      edContactInfo.SetFocus
    else
      cmbContactType.SetFocus;
  end;
end;

procedure TfrmContactsContactInfoEditor.FillContactTypesCombo;
var
  TypesDS: TDataSet;
  TypeID: Integer;
  TypeName: string;
begin
  cmbContactType.Properties.Items.BeginUpdate;
  try
    cmbContactType.Properties.Items.Clear;
    if not Assigned(FController) then
      Exit;

    TypesDS := FController.ContactTypesDataSet;
    if Assigned(TypesDS) and TypesDS.Active then
    begin
      TypesDS.DisableControls;
      try
        TypesDS.First;
        while not TypesDS.Eof do
        begin
          TypeID   := TypesDS.FieldByName('ID').AsInteger;
          TypeName := TypesDS.FieldByName('NAME').AsString;
          cmbContactType.Properties.Items.AddObject(TypeName, TObject(NativeInt(TypeID)));
          TypesDS.Next;
        end;
      finally
        TypesDS.EnableControls;
      end;
    end;
  finally
    cmbContactType.Properties.Items.EndUpdate;
  end;
end;

procedure TfrmContactsContactInfoEditor.Init(AController: TContactsRegisterController;
     AMode: TEditorMode; APersonID: Integer);
begin
  FController := AController;
  FMode := AMode;
  FPersonID := APersonID;
  FIsSaved := False;

  FillContactTypesCombo;
  SetUIState;

  if not (FMode in [cemCreate]) then
    LoadContactInfoToUI;

  FIsModified := False;
end;

procedure TfrmContactsContactInfoEditor.SetUIState;
var
  IsEditable: Boolean;
begin
  IsEditable := FMode in [cemCreate, cemEdit];

  case FMode of
    cemCreate:
      begin
        Caption := rsCaptionCreate;
        edContactInfo.Clear;
        if cmbContactType.Properties.Items.Count > 0 then
          cmbContactType.ItemIndex := 0
        else
          cmbContactType.ItemIndex := -1;
      end;

    cemView:
      Caption := rsCaptionView;

    cemEdit:
      Caption := rsCaptionEdit;
  end;

  liSave.Visible := IsEditable;

  cmbContactType.Properties.ReadOnly := not IsEditable;
  edContactInfo.Properties.ReadOnly  := not IsEditable;
end;

procedure TfrmContactsContactInfoEditor.LoadContactInfoToUI;
var
  ContactData: TContactData;
begin
  if Assigned(FController) and FController.GetCurrentContactData(ContactData) then
  begin
    edContactInfo.Text := ContactData.ContactInfo;

    cmbContactType.ItemIndex := -1;
    for var Idx := 0 to cmbContactType.Properties.Items.Count - 1 do
    begin
      if Integer(NativeInt(cmbContactType.Properties.Items.Objects[Idx])) = ContactData.TypeID then
      begin
        cmbContactType.ItemIndex := Idx;
        Break;
      end;
    end;
  end;
end;

function TfrmContactsContactInfoEditor.ReadContactFromUI: TContactData;
begin
  Result := Default(TContactData);
  Result.PersonID := FPersonID;

  if cmbContactType.ItemIndex >= 0 then
    Result.TypeID := XVarToInt(NativeInt(cmbContactType.Properties.Items.Objects[cmbContactType.ItemIndex]))
  else
    Result.TypeID := -1;

  Result.ContactInfo := Trim(edContactInfo.Text);
end;

function TfrmContactsContactInfoEditor.ValidateContactData(const AContact: TContactData): Boolean;
begin
  Result := False;

  if AContact.TypeID <= 0 then
  begin
    MessageDlg(rsSelectContactType, mtWarning, [mbOK], 0);
    cmbContactType.SetFocus;
    Exit;
  end;

  if AContact.ContactInfo = '' then
  begin
    MessageDlg(rsEnterContactInfo, mtWarning, [mbOK], 0);
    edContactInfo.SetFocus;
    Exit;
  end;

  Result := True;
end;

function TfrmContactsContactInfoEditor.SaveData(const AContact: TContactData): Boolean;
begin
  Result := False;

  case FMode of
    cemCreate:
      Result := FController.AddContact(AContact.PersonID, AContact.TypeID, AContact.ContactInfo);
    cemEdit:
      // Заглушка Result := FController.UpdateContact(AContact);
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

procedure TfrmContactsContactInfoEditor.acSaveExecute(Sender: TObject);
var
  ContactData: TContactData;
begin
  ContactData := ReadContactFromUI;

  if not ValidateContactData(ContactData) then
    Exit;

  if SaveData(ContactData) then
    ModalResult := mrOk;
end;

procedure TfrmContactsContactInfoEditor.acSaveUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled := (FMode in [cemCreate, cemEdit]) and FIsModified;
end;

procedure TfrmContactsContactInfoEditor.EditorPropertiesChange(
  Sender: TObject);
begin
   FIsModified:=True;
end;

procedure TfrmContactsContactInfoEditor.edEditorPropertiesChange(Sender: TObject);
begin
  FIsModified := True;
end;

procedure TfrmContactsContactInfoEditor.acCloseExecute(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TfrmContactsContactInfoEditor.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (ModalResult = mrOk) and (FMode in [cemCreate, cemEdit]) and (not FIsSaved) then
    CanClose := False;
end;

end.

