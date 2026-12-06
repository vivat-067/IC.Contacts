unit icContactsRegisterController;

interface

uses
  System.SysUtils, System.Classes, Data.DB,
  FireDAC.Comp.Client,  System.Threading,
  icContactsRegisterFilter, icContactsRegisterDBService, icContactsRegisterModels;

type
  TEditorMode = (cemCreate, cemView, cemEdit);

type
  TContactsRegisterController = class
  private
    FDBService: TContactsRegisterDBService;
    FFilter: TContactsRegisterFilter;
    FErrorStr: string;
    FIsLoading: Boolean;
    FLastLoadedPersonID: Integer;

    function GetPersonsDataSet: TDataSet;
    function GetContactsDataSet: TDataSet;
    function GetContactTypesDataSet: TDataSet;
  public
    property ErrorStr: string read FErrorStr;
    property IsLoading: Boolean read FIsLoading;

    property Filter: TContactsRegisterFilter read FFilter;

    property PersonsDataSet: TDataSet read GetPersonsDataSet;
    property ContactsDataSet: TDataSet read GetContactsDataSet;
    property ContactTypesDataSet: TDataSet read GetContactTypesDataSet;

    function InitializeData: Boolean;
    function InitializeContactTypes: Boolean;

    constructor Create(AConnection: TFDConnection);
    destructor Destroy; override;

    function ApplyFilter(const ASourceFilter: TContactsRegisterFilter): Boolean;
    procedure ApplyFilterAsync(const ASourceFilter: TContactsRegisterFilter; AOnComplete: TProc<Boolean>);

    function ResetFilter: Boolean;
    procedure ResetFilterAsync(AOnComplete: TProc<Boolean>);

    function GetCurrentPersonData(out APerson: TPersonData): Boolean;
    function LoadPersonContacts(APersonID: Integer; AForceReload: Boolean = False): Boolean;

    function AddPerson(const APerson: TPersonData): Boolean;
    function DeletePerson(APersonID: Integer): Boolean;
    function UpdatePerson(const APerson: TPersonData): Boolean;


    function AddContact(APersonID, ATypeID: Integer; const AContactInfo: string): Boolean;
    function DeleteContact(APersonID, AContactID: Integer): Boolean;
    function UpdateContact(APersonID, AContactID: Integer; const AContactInfo: string): Boolean;

    function GetCurrentContactData(out AContact: TContactData): Boolean;
  end;

implementation

uses
  icUtils;

resourcestring
  rsNoPersonSelected   = 'Не выбран человек.';
  rsNoContactSelected  = 'Не выбран контакт.';
  rsNoPersonForContact = 'Не выбран человек для добавления контакта.';
  rsInvalidPersonData  = 'Заполните обязательные поля: Фамилия, Имя, Пол и Дата рождения.';
  rsInvalidContactData = 'Выберите тип контакта и введите контактные данные.';

{ TContactsRegisterController }

constructor TContactsRegisterController.Create(AConnection: TFDConnection);
begin
  inherited Create;
  FErrorStr := string.Empty;
  FIsLoading := False;
  FLastLoadedPersonID := -1;

  FFilter := TContactsRegisterFilter.Create;
  FDBService := TContactsRegisterDBService.Create(AConnection);
end;

destructor TContactsRegisterController.Destroy;
begin
  FDBService.Free;
  FFilter.Free;
  inherited;
end;

function TContactsRegisterController.GetPersonsDataSet: TDataSet;
begin
  Result := FDBService.PersonsDataSet;
end;

function TContactsRegisterController.GetContactsDataSet: TDataSet;
begin
  Result := FDBService.ContactsDataSet;
end;

function TContactsRegisterController.GetContactTypesDataSet: TDataSet;
begin
  Result := FDBService.ContactTypesDataSet;
end;

function TContactsRegisterController.InitializeContactTypes: Boolean;
begin
  Result := False;
  FErrorStr := string.Empty;
  try
    FDBService.LoadContactTypes;
    Result := True;
  except
    on E: Exception do
      FErrorStr := ExtractReadableDBError(E);
  end;
end;

function TContactsRegisterController.InitializeData: Boolean;
begin
  Result := False;
  FErrorStr := string.Empty;
  FIsLoading := True;
  try
    try
      FDBService.LoadContactTypes;
      FLastLoadedPersonID := -1;
      FDBService.FindPersons(FFilter);
      Result := True;
    except
      on E: Exception do
        FErrorStr := ExtractReadableDBError(E);
    end;
  finally
    FIsLoading := False;
  end;
end;

{$REGION 'Фильтр'}

function TContactsRegisterController.ApplyFilter(const ASourceFilter: TContactsRegisterFilter): Boolean;
begin
  Result := False;
  FErrorStr := string.Empty;

  if Assigned(ASourceFilter) then
    FFilter.Assign(ASourceFilter);

  if not FFilter.IsValid(FErrorStr) then
    Exit;

  FIsLoading := True;
  try
    try
      FLastLoadedPersonID := -1;
      FDBService.FindPersons(FFilter);
      Result := True;
    except
      on E: Exception do
        FErrorStr := ExtractReadableDBError(E);
    end;
  finally
    FIsLoading := False;
  end;
end;

procedure TContactsRegisterController.ApplyFilterAsync(
  const ASourceFilter: TContactsRegisterFilter;
  AOnComplete: TProc<Boolean>);
begin
  if FIsLoading then
  begin
    if Assigned(AOnComplete) then
      AOnComplete(False);
    Exit;
  end;

  FErrorStr := string.Empty;

  if Assigned(ASourceFilter) then
     FFilter.Assign(ASourceFilter);

  if not FFilter.IsValid(FErrorStr) then
  begin
    if Assigned(AOnComplete) then
      AOnComplete(False);
    Exit;
  end;

  FIsLoading := True;
  FLastLoadedPersonID := -1;

  try
    FDBService.PrepareFindPersons(FFilter);
  except
    on E: Exception do
    begin
      FErrorStr := ExtractReadableDBError(E);
      FIsLoading := False;
      if Assigned(AOnComplete) then
        AOnComplete(False);
      Exit;
    end;
  end;

  TTask.Run(
    procedure
    var
      Success: Boolean;
      LocalError: string;
    begin
      Success := False;
      LocalError := string.Empty;
      try
        FDBService.OpenPersonsQuery;
        Success := True;
      except
        on E: Exception do
          LocalError := ExtractReadableDBError(E);
      end;

      TThread.Synchronize(nil,
        procedure
        begin
          FErrorStr := LocalError;
          FDBService.FinishFindPersons;
          FIsLoading := False;
          if Assigned(AOnComplete) then
            AOnComplete(Success);
        end
      );
    end
  );

end;


function TContactsRegisterController.ResetFilter: Boolean;
begin
  FFilter.Clear;
  Result := ApplyFilter(nil);
end;

procedure TContactsRegisterController.ResetFilterAsync(AOnComplete: TProc<Boolean>);
begin
  FFilter.Clear;
  ApplyFilterAsync(nil, AOnComplete);
end;

{$ENDREGION}


{$REGION 'Персона'}

function TContactsRegisterController.AddPerson(const APerson: TPersonData): Boolean;
var
  NewID: Integer;
begin
  Result := False;
  FErrorStr := string.Empty;

  if (Trim(APerson.LastName) = '') or
     (Trim(APerson.FirstName) = '') or
     (Trim(APerson.Gender) = '') or
     (APerson.BirthDate = 0) then
  begin
    FErrorStr := rsInvalidPersonData;
    Exit;
  end;

  try
    NewID := FDBService.AddPerson(APerson);
    FFilter.Clear;
    if ApplyFilter(nil) then
      FDBService.PersonsDataSet.Locate('ID', NewID, []);
    Result := True;
  except
    on E: Exception do
      FErrorStr := ExtractReadableDBError(E);
  end;
end;


function TContactsRegisterController.DeletePerson(APersonID: Integer): Boolean;
begin
  Result := False;
  FErrorStr := string.Empty;

  if APersonID <= 0 then
  begin
    FErrorStr := rsNoPersonSelected;
    Exit;
  end;

  try
    FDBService.DeletePerson(APersonID);
    ApplyFilter(nil);
    Result := True;
  except
    on E: Exception do
      FErrorStr := ExtractReadableDBError(E);
  end;
end;


function TContactsRegisterController.UpdatePerson(const APerson: TPersonData): Boolean;
begin
 Result := False;
  FErrorStr := string.Empty;
  if (APerson.ID <= 0) or
     (Trim(APerson.LastName) = '') or
     (Trim(APerson.FirstName) = '') or
     (Trim(APerson.Gender) = '') or
     (APerson.BirthDate = 0) then
  begin
    FErrorStr := rsInvalidPersonData;
    Exit;
  end;
  try
    FDBService.UpdatePerson(APerson);
    if ApplyFilter(nil) then
    begin
      if not FDBService.PersonsDataSet.Locate('ID', APerson.ID, []) then
      begin
        FFilter.Clear;
        if ApplyFilter(nil) then
          FDBService.PersonsDataSet.Locate('ID', APerson.ID, []);
      end;
    end;
    Result := True;
  except
    on E: Exception do
      FErrorStr := ExtractReadableDBError(E);
  end;
end;

function TContactsRegisterController.GetCurrentPersonData(out APerson: TPersonData): Boolean;
var
  DataSet: TDataSet;
begin
  Result := False;
  APerson := Default(TPersonData);

  DataSet := FDBService.PersonsDataSet;
  if Assigned(DataSet) and DataSet.Active and (not DataSet.IsEmpty) then
  begin
    APerson.ID         := DataSet.FieldByName('ID').AsInteger;
    APerson.LastName   := DataSet.FieldByName('LAST_NAME').AsString;
    APerson.FirstName  := DataSet.FieldByName('FIRST_NAME').AsString;
    APerson.MiddleName := DataSet.FieldByName('MIDDLE_NAME').AsString;
    APerson.Gender     := DataSet.FieldByName('GENDER').AsString;
    APerson.BirthDate  := DataSet.FieldByName('BIRTH_DATE').AsDateTime;
    Result := True;
  end;
end;


function TContactsRegisterController.LoadPersonContacts(APersonID: Integer; AForceReload: Boolean): Boolean;
begin
  Result := True;
  if (not AForceReload) and (APersonID = FLastLoadedPersonID) then
    Exit;

  FErrorStr := string.Empty;
  FLastLoadedPersonID := APersonID;
  try
    FDBService.LoadPersonContacts(APersonID);
  except
    on E: Exception do
    begin
      FErrorStr := ExtractReadableDBError(E);
      Result := False;
    end;
  end;
end;


{$ENDREGION}



{$REGION 'Контакт Инфо'}
function TContactsRegisterController.AddContact(APersonID, ATypeID: Integer; const AContactInfo: string): Boolean;
var
  ContactData: TContactData;
  NewID: Integer;
begin
  Result := False;
  FErrorStr := string.Empty;

  if APersonID <= 0 then
  begin
    FErrorStr := rsNoPersonForContact;
    Exit;
  end;

  if (ATypeID <= 0) or (Trim(AContactInfo) = '') then
  begin
    FErrorStr := rsInvalidContactData;
    Exit;
  end;

  ContactData.PersonID    := APersonID;
  ContactData.TypeID      := ATypeID;
  ContactData.ContactInfo := Trim(AContactInfo);

  try
    NewID := FDBService.AddContact(ContactData);
    LoadPersonContacts(APersonID, True);
    FDBService.ContactsDataSet.Locate('ID', NewID, []);
    Result := True;
  except
    on E: Exception do
      FErrorStr := ExtractReadableDBError(E);
  end;
end;


function TContactsRegisterController.DeleteContact(APersonID, AContactID: Integer): Boolean;
begin
  Result := False;
  FErrorStr := string.Empty;

  if (APersonID <= 0) or (AContactID <= 0) then
  begin
    FErrorStr := rsNoContactSelected;
    Exit;
  end;

  try
    FDBService.DeleteContact(AContactID);
     LoadPersonContacts(APersonID, True);
    Result := True;
  except
    on E: Exception do
      FErrorStr := ExtractReadableDBError(E);
  end;
end;


function TContactsRegisterController.UpdateContact(APersonID, AContactID: Integer;
  const AContactInfo: string): Boolean;
begin
  Result := False;
  FErrorStr := string.Empty;
  if (APersonID <= 0) or (AContactID <= 0) then
  begin
    FErrorStr := rsNoContactSelected;
    Exit;
  end;
  if Trim(AContactInfo) = '' then
  begin
    FErrorStr := rsInvalidContactData;
    Exit;
  end;
  try
    FDBService.UpdateContact(AContactID, Trim(AContactInfo));
     LoadPersonContacts(APersonID, True);
    FDBService.ContactsDataSet.Locate('ID', AContactID, []);
    Result := True;
  except
    on E: Exception do
      FErrorStr := ExtractReadableDBError(E);
  end;
end;


function TContactsRegisterController.GetCurrentContactData(out AContact: TContactData): Boolean;
var
  DataSet: TDataSet;
begin
  Result := False;
  AContact := Default(TContactData);

  DataSet := FDBService.ContactsDataSet;
  if Assigned(DataSet) and DataSet.Active and (not DataSet.IsEmpty) then
  begin
    AContact.ID          := DataSet.FieldByName('ID').AsInteger;
    AContact.TypeID      := DataSet.FieldByName('TYPE_ID').AsInteger;
    AContact.TypeName    := DataSet.FieldByName('TYPE_NAME').AsString;
    AContact.ContactInfo := DataSet.FieldByName('CONTACT_INFO').AsString;
    Result := True;
  end;
end;


{$ENDREGION}


end.

