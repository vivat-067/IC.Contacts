unit icContactsRegisterFrame;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxGroupBox, dxLayoutContainer, cxClasses, dxLayoutControl,  System.IOUtils,
  dxLayoutcxEditAdapters, Vcl.ComCtrls, dxCore, cxDateUtils, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxLayoutControlAdapters, System.StrUtils,
  Vcl.Menus, Vcl.StdCtrls, cxButtons, cxMRUEdit,
  System.Actions, Vcl.ActnList, FireDAC.Comp.Client,cxCurrencyEdit,
  dxGDIPlusClasses,  cxCheckBox, Vcl.ExtCtrls, dxNavBarCollns,
  dxNavBarBase, dxNavBar,  cxSplitter,
  icResourcesDM,
  icContactsRegisterController,
  icContactsRegisterFilter, cxDBEdit, cxLabel, cxDBLabel, cxImageComboBox,
  cxRadioGroup;

const
  cUseAsyncFilter = True; // Временная константа (позже user option)



type
  TfraContactsRegister = class(TFrame)
    lcFilterPanel: TdxLayoutControl;
    lcFilterPanelGroup_Root: TdxLayoutGroup;
    lgFilter: TdxLayoutGroup;
    lgGrids: TdxLayoutGroup;
    liPersonsGrid: TdxLayoutItem;
    grPersons: TcxGrid;
    gvPersons: TcxGridDBTableView;
    clLastName: TcxGridDBColumn;
    glPersons: TcxGridLevel;
    btnApplyFilter: TcxButton;
    liGenerate: TdxLayoutItem;
    btnClearFilter: TcxButton;
    liExport: TdxLayoutItem;
    ActionList1: TActionList;
    acApplyFilter: TAction;
    acСlearFilter: TAction;
    liFilterBlock: TdxLayoutLabeledItem;
    clID: TcxGridDBColumn;
    clFirstName: TcxGridDBColumn;
    clMiddleName: TcxGridDBColumn;
    clGender: TcxGridDBColumn;
    clBirthDate: TcxGridDBColumn;
    clAge: TcxGridDBColumn;
    nbMain: TdxNavBar;
    nbgICR: TdxNavBarGroup;
    nbgSettings: TdxNavBarGroup;
    nbiAddPerson: TdxNavBarItem;
    nbiRemovePerson: TdxNavBarItem;
    nbiOptions: TdxNavBarItem;
    lcNavBarOptions: TdxLayoutControl;
    chkOptionsInfoCard: TcxCheckBox;
    chkOptionsFilterPanel: TcxCheckBox;
    lcNavBarOptionsGroup_Root: TdxLayoutGroup;
    liOptionsInfoCard: TdxLayoutItem;
    liOptionsFilterPanel: TdxLayoutItem;
    liOptionsCaption: TdxLayoutLabeledItem;
    splMain: TcxSplitter;
    nbiOpenPerson: TdxNavBarItem;
    acAddPersonCard: TAction;
    acOpenPersonCard: TAction;
    acRemovePersonCard: TAction;
    cmbFilterGender: TcxComboBox;
    liFileterGender: TdxLayoutItem;
    edFilterContact: TcxTextEdit;
    liFilterContactInfo: TdxLayoutItem;
    edFilterAge: TcxMaskEdit;
    liFilterAge: TdxLayoutItem;
    edFilterFIO: TcxMaskEdit;
    liFilterFIO: TdxLayoutItem;
    liContactsGrid: TdxLayoutItem;
    grContacts: TcxGrid;
    gvContacts: TcxGridDBTableView;
    clContactID: TcxGridDBColumn;
    clContatctType: TcxGridDBColumn;
    clContactInfo: TcxGridDBColumn;
    glContacts: TcxGridLevel;
    lgInfoCard: TdxLayoutGroup;
    lgInfoCardPerson: TdxLayoutGroup;
    edLastName: TcxDBTextEdit;
    liLastName: TdxLayoutItem;
    edFirstName: TcxDBTextEdit;
    liFirstName: TdxLayoutItem;
    liInfoCardHdr: TdxLayoutItem;
    liContactInfoHdr: TdxLayoutItem;
    lgContactInfo: TdxLayoutGroup;
    lgContactButtons: TdxLayoutGroup;
    dxLayoutItem4: TdxLayoutItem;
    btnContactOpen: TcxButton;
    dxLayoutItem8: TdxLayoutItem;
    btnContactAdd: TcxButton;
    dxLayoutItem9: TdxLayoutItem;
    btnContactRemove: TcxButton;
    dxLayoutSeparatorItem1: TdxLayoutSeparatorItem;
    dxLayoutSplitterItem1: TdxLayoutSplitterItem;
    acAddContact: TAction;
    acOpenContactInfo: TAction;
    acRemoveContactInfo: TAction;
    liAge: TdxLayoutItem;
    edAge: TcxDBTextEdit;
    liGender: TdxLayoutItem;
    edGender: TcxDBImageComboBox;
    liMiddleName: TdxLayoutItem;
    edMiddleName: TcxDBTextEdit;
    edBirthDate: TcxDBDateEdit;
    liBirthDate: TdxLayoutItem;
    dsPersons: TDataSource;
    dsContacts: TDataSource;
    edCardID: TcxDBLabel;
    liCardID: TdxLayoutItem;
    dxLayoutAutoCreatedGroup1: TdxLayoutAutoCreatedGroup;
    nbgSettingsControl: TdxNavBarGroupControl;
    dxLayoutAutoCreatedGroup3: TdxLayoutAutoCreatedGroup;
    procedure acApplyFilterExecute(Sender: TObject);
    procedure acApplyFilterUpdate(Sender: TObject);
    procedure acСlearFilterExecute(Sender: TObject);
    procedure acСlearFilterUpdate(Sender: TObject);
    procedure acOpenPersonCardExecute(Sender: TObject);
    procedure acOpenPersonCardUpdate(Sender: TObject);
    procedure acRemovePersonCardExecute(Sender: TObject);
    procedure acRemovePersonCardUpdate(Sender: TObject);
    procedure acAddPersonCardUpdate(Sender: TObject);
    procedure acAddPersonCardExecute(Sender: TObject);
    procedure acAddContactExecute(Sender: TObject);
    procedure acAddContactUpdate(Sender: TObject);
    procedure acOpenContactInfoExecute(Sender: TObject);
    procedure acOpenContactInfoUpdate(Sender: TObject);
    procedure acRemoveContactInfoExecute(Sender: TObject);
    procedure acRemoveContactInfoUpdate(Sender: TObject);
    procedure gvPersonsFocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure clGenderGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure chkOptionsClick(Sender: TObject);
    procedure gvPersonsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvContactsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
    FContactsRegisterController: TContactsRegisterController;
    FContactsRegisterFilter: TContactsRegisterFilter;
    FPersonID: Integer;

    FIsDestroying: Boolean;

    procedure GetFilterFromUI;
    procedure SetFilterToUI;
    procedure FillGenderCombo;

    procedure ExecuteFilter(const AFilter: TContactsRegisterFilter);
    procedure ExecuteFilterAsync(const AFilter: TContactsRegisterFilter);

    procedure RunFilter(const AFilter: TContactsRegisterFilter);

    procedure ShowContactsPersonInfoEditor(AMode: TEditorMode);
    procedure ShowContactsContactInfoEditor(AMode: TEditorMode);

    procedure UpdateSelectedPerson;
    procedure SwitchUI;

    function GetIsBusy: Boolean;
  public
    { Public declarations }

    procedure Init(AConnection: TFDConnection);
    procedure Done;

    property IsBusy: Boolean read GetIsBusy;

    destructor Destroy; override;
  end;

implementation


{$R *.dfm}

uses
  icConverters, icContactsPersonEditor, icContactsContactInfoEditor, icUtils;


resourcestring
  rsWaitPlease     = 'Идёт загрузка данных. Это может занять некоторое время...';

  rsNoData  = 'Нет записей для отображения. Измените параметры фильтра или добавьте нового человека.';
  rsNoContactsData = 'У выбранного человека пока нет контактных данных.';

  rsConfirmDeletePerson  = 'Вы действительно хотите удалить запись о человеке "%s" и все его контакты?';
  rsConfirmDeleteContact = 'Вы действительно хотите удалить выбранный контакт?';

  rsGenderAll      = 'Все';
  rsGenderMale     = 'Мужской';
  rsGenderFemale   = 'Женский';


{ TfraContactsRegister }

procedure TfraContactsRegister.Init(AConnection: TFDConnection);
begin

  FContactsRegisterController := TContactsRegisterController.Create(AConnection);
  FContactsRegisterFilter := TContactsRegisterFilter.Create;
  FPersonID := -1;

  gvPersons.OptionsView.NoDataToDisplayInfoText := rsNoData;
  grPersons.LockedStateImageOptions.Text := rsWaitPlease;
  grPersons.LockedStateImageOptions.ShowText := True;

  dsPersons.DataSet  := FContactsRegisterController.PersonsDataSet;

  gvContacts.OptionsView.NoDataToDisplayInfoText := rsNoContactsData;
  dsContacts.DataSet := FContactsRegisterController.ContactsDataSet;

  edGender.Properties.Buttons[0].Visible := False;
  edBirthDate.Properties.Buttons[0].Visible := False;

  FillGenderCombo;
  SetFilterToUI;
  SwitchUI;

  if not FContactsRegisterController.InitializeContactTypes then
    MessageDlg(FContactsRegisterController.ErrorStr, mtError, [mbOK], 0)
  else
    ExecuteFilterAsync(FContactsRegisterFilter);

end;



procedure TfraContactsRegister.Done;
begin
  FIsDestroying := True;
  if Assigned(dsPersons) then
    dsPersons.DataSet := nil;
  if Assigned(dsContacts) then
    dsContacts.DataSet := nil;
end;


destructor TfraContactsRegister.Destroy;
begin
  Done;

  FreeAndNil(FContactsRegisterFilter);
  FreeAndNil(FContactsRegisterController);

  inherited;
end;


function TfraContactsRegister.GetIsBusy: Boolean;
begin
  Result := Assigned(FContactsRegisterController) and
            FContactsRegisterController.IsLoading;
end;



{$REGION 'Персона'}

procedure TfraContactsRegister.ShowContactsPersonInfoEditor(AMode: TEditorMode);
begin
  var frmContactsPersonEditor := TfrmContactsPersonEditor.Create(Self);
  try
    frmContactsPersonEditor.Init(FContactsRegisterController, AMode);
    if frmContactsPersonEditor.ShowModal = mrOk then
    begin
      UpdateSelectedPerson;
      gvPersons.Controller.MakeFocusedRecordVisible;
    end;
  finally
    FreeAndNil(frmContactsPersonEditor);
  end;
end;


procedure TfraContactsRegister.SwitchUI;
begin
  lgFilter.Visible:=chkOptionsFilterPanel.Checked;
  lgInfoCard.Visible:=chkOptionsInfoCard.Checked;
end;

procedure TfraContactsRegister.acAddPersonCardExecute(Sender: TObject);
begin
   ShowContactsPersonInfoEditor(cemCreate);
end;

procedure TfraContactsRegister.acAddPersonCardUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled := (not IsBusy)
end;


procedure TfraContactsRegister.acOpenPersonCardExecute(Sender: TObject);
begin
   ShowContactsPersonInfoEditor(cemEdit);
end;

procedure TfraContactsRegister.acOpenPersonCardUpdate(Sender: TObject);
begin
   (Sender as TAction).Enabled := (not IsBusy) and (FPersonID > 0) and
                                  IsGridDataRowFocused(gvPersons);
end;


procedure TfraContactsRegister.acRemovePersonCardExecute(Sender: TObject);
begin
  if IsBusy then
     Exit;

  var PersonFIO := Trim(edLastName.Text + ' ' + edFirstName.Text + ' ' + edMiddleName.Text);
  if MessageDlg(Format(rsConfirmDeletePerson, [PersonFIO]),
                mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;
  gvPersons.BeginUpdate;
  try
    if FContactsRegisterController.DeletePerson(FPersonID) then
      UpdateSelectedPerson
    else
      MessageDlg(FContactsRegisterController.ErrorStr, mtWarning, [mbOK], 0);
  finally
    gvPersons.EndUpdate;
  end;

end;

procedure TfraContactsRegister.acRemovePersonCardUpdate(Sender: TObject);
begin
 (Sender as TAction).Enabled := (not IsBusy) and (FPersonID > 0) and
                                 IsGridDataRowFocused(gvPersons);
end;

{$ENDREGION}

{$REGION 'Контакт Инфо'}

procedure TfraContactsRegister.ShowContactsContactInfoEditor(
  AMode: TEditorMode);
begin
  var ContactsContactEditor := TfrmContactsContactInfoEditor.Create(Self);
  try
    ContactsContactEditor.Init(FContactsRegisterController, AMode, FPersonID);
    if ContactsContactEditor.ShowModal = mrOk then
       gvContacts.Controller.MakeFocusedRecordVisible;
  finally
    FreeAndNil(ContactsContactEditor)
  end;
end;


procedure TfraContactsRegister.acAddContactExecute(Sender: TObject);
begin
  ShowContactsContactInfoEditor(cemCreate);
end;

procedure TfraContactsRegister.acAddContactUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled := (not IsBusy) and (FPersonID > 0);
end;


procedure TfraContactsRegister.acOpenContactInfoExecute(Sender: TObject);
begin
  ShowContactsContactInfoEditor(cemEdit);
end;

procedure TfraContactsRegister.acOpenContactInfoUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled := (not IsBusy) and (FPersonID > 0)
                                 and IsGridDataRowFocused(gvContacts);
end;


procedure TfraContactsRegister.acRemoveContactInfoExecute(Sender: TObject);
var
  ContactID: Integer;
begin
  if IsBusy  then
     Exit;
  ContactID := XVarToInt(gvContacts.Controller.FocusedRecord.Values[clContactID.Index], -1);
  if (ContactID <= 0) or (MessageDlg(rsConfirmDeleteContact, mtConfirmation, [mbYes, mbNo], 0) <> mrYes) then
    Exit;
  gvContacts.BeginUpdate;
  try
    if not FContactsRegisterController.DeleteContact(FPersonID, ContactID) then
      MessageDlg(FContactsRegisterController.ErrorStr, mtWarning, [mbOK], 0);
  finally
    gvContacts.EndUpdate;
  end;
end;

procedure TfraContactsRegister.acRemoveContactInfoUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled := (not IsBusy)  and (FPersonID > 0)
                                 and IsGridDataRowFocused(gvContacts);

end;

{$ENDREGION}



{$REGION 'Фильтр'}


procedure TfraContactsRegister.RunFilter(const AFilter: TContactsRegisterFilter);
begin
  if cUseAsyncFilter then
    ExecuteFilterAsync(AFilter)
  else
    ExecuteFilter(AFilter);
end;

procedure TfraContactsRegister.ExecuteFilter(
  const AFilter: TContactsRegisterFilter);
begin
  gvPersons.BeginUpdate(lsimImmediate);
  grPersons.Repaint;
  try
    if not FContactsRegisterController.ApplyFilter(AFilter) then
      MessageDlg(FContactsRegisterController.ErrorStr, mtWarning, [mbOK], 0)
    else
      UpdateSelectedPerson;
  finally
    gvPersons.EndUpdate;
  end;
end;



procedure TfraContactsRegister.ExecuteFilterAsync(
  const AFilter: TContactsRegisterFilter);
begin
  gvPersons.BeginUpdate(lsimImmediate);
  FContactsRegisterController.ApplyFilterAsync(AFilter,
    procedure(ASuccess: Boolean)
    begin
      if FIsDestroying or (not Assigned(FContactsRegisterController)) then
        Exit;

      try
        if (not ASuccess) and (FContactsRegisterController.ErrorStr <> '') then
          MessageDlg(FContactsRegisterController.ErrorStr, mtWarning, [mbOK], 0);
      finally
        gvPersons.EndUpdate;
      end;

      if ASuccess then
        UpdateSelectedPerson;
    end
  );
end;

procedure TfraContactsRegister.acApplyFilterExecute(Sender: TObject);
begin
  GetFilterFromUI;
  RunFilter(FContactsRegisterFilter);
end;


procedure TfraContactsRegister.acApplyFilterUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled := (not IsBusy);
end;

procedure TfraContactsRegister.acСlearFilterExecute(Sender: TObject);
begin
  FContactsRegisterFilter.Clear;
  SetFilterToUI;
  RunFilter(FContactsRegisterFilter);
end;

procedure TfraContactsRegister.acСlearFilterUpdate(Sender: TObject);
begin
  (Sender as TAction).Enabled := (not IsBusy);
end;

procedure TfraContactsRegister.FillGenderCombo;
begin
  cmbFilterGender.Properties.Items.BeginUpdate;
  try
    cmbFilterGender.Properties.Items.Clear;
    cmbFilterGender.Properties.Items.Add(rsGenderAll);
    cmbFilterGender.Properties.Items.Add(rsGenderMale);
    cmbFilterGender.Properties.Items.Add(rsGenderFemale);
    cmbFilterGender.ItemIndex := 0;
  finally
    cmbFilterGender.Properties.Items.EndUpdate;
  end;
end;

procedure TfraContactsRegister.SetFilterToUI;
begin

  if FContactsRegisterFilter.Gender = 'M' then
    cmbFilterGender.ItemIndex := 1
  else if FContactsRegisterFilter.Gender = 'F' then
    cmbFilterGender.ItemIndex := 2
  else
    cmbFilterGender.ItemIndex := 0;

  edFilterFIO.Text     := FContactsRegisterFilter.FIO;
  edFilterContact.Text := FContactsRegisterFilter.Contact;

  if FContactsRegisterFilter.Age < 0 then
    edFilterAge.EditValue := Null
  else
    edFilterAge.EditValue := FContactsRegisterFilter.Age;

end;


procedure TfraContactsRegister.GetFilterFromUI;
begin
  FContactsRegisterFilter.Clear;

  case cmbFilterGender.ItemIndex of
    1: FContactsRegisterFilter.Gender := 'M';
    2: FContactsRegisterFilter.Gender := 'F';
  else
    FContactsRegisterFilter.Gender := '';
  end;

  FContactsRegisterFilter.FIO     := Trim(edFilterFIO.Text);
  FContactsRegisterFilter.Contact := Trim(edFilterContact.Text);

  if VarIsNull(edFilterAge.EditValue) or (Trim(edFilterAge.Text) = '') then
    FContactsRegisterFilter.Age := -1
  else
    FContactsRegisterFilter.Age := XVarToInt(Trunc(edFilterAge.EditValue));
end;


{$ENDREGION}


procedure TfraContactsRegister.chkOptionsClick(Sender: TObject);
begin
   SwitchUI;
end;

procedure TfraContactsRegister.clGenderGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
    AText := GenderCodeToText(AText);
end;

procedure TfraContactsRegister.gvPersonsFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  UpdateSelectedPerson;
end;


procedure TfraContactsRegister.UpdateSelectedPerson;
begin
 if (IsBusy)  then
     Exit;

  if IsGridDataRowFocused(gvPersons) then
    FPersonID := XVarToInt(gvPersons.Controller.FocusedRecord.Values[clID.Index], -1)
  else
    FPersonID := -1;

  if not FContactsRegisterController.LoadPersonContacts(FPersonID) then
     MessageDlg(FContactsRegisterController.ErrorStr, mtError, [mbOK], 0);
end;


procedure TfraContactsRegister.gvPersonsCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
     acOpenPersonCard.Execute;
end;

procedure TfraContactsRegister.gvContactsCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
    acOpenContactInfo.Execute;
end;



end.

