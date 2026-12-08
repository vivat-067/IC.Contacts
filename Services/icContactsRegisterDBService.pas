unit icContactsRegisterDBService;

interface

uses
  System.SysUtils, System.Classes, Data.DB,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DApt,
  icContactsRegisterFilter, icContactsRegisterModels;

const
  cDefaultMaxRows = 500;   // Временная константа (позже user option)

type
  TContactsRegisterDBService = class
  private
    FConnection: TFDConnection;
    FqryPersons: TFDQuery;
    FqryContacts: TFDQuery;
    FqryContactTypes: TFDQuery;
    FqryExec: TFDQuery;

    function CreateQuery: TFDQuery;
    procedure InitQueries;
  public

    procedure LoadContactTypes;

    procedure FindPersons(const AFilter: TContactsRegisterFilter);

    procedure PrepareFindPersons(const AFilter: TContactsRegisterFilter);
    procedure OpenPersonsQuery;
    procedure FinishFindPersons;

    procedure LoadPersonContacts(APersonID: Integer);

    function AddPerson(const APerson: TPersonData): Integer;
    procedure DeletePerson(APersonID: Integer);
    function UpdatePerson(const APerson: TPersonData): Boolean;

    function AddContact(const AContact: TContactData): Integer;
    procedure DeleteContact(AContactID: Integer);
    function UpdateContact(AContactID: Integer; const AContactInfo: string): Boolean;

    property PersonsDataSet: TFDQuery read FqryPersons;
    property ContactsDataSet: TFDQuery read FqryContacts;
    property ContactTypesDataSet: TFDQuery read FqryContactTypes;

    constructor Create(AConnection: TFDConnection);
    destructor Destroy; override;

  end;

implementation

resourcestring
  rsConnectionNotAssigned = 'Не передано подключение к базе данных (TFDConnection).';

{ TContactsRegisterDBService }

constructor TContactsRegisterDBService.Create(AConnection: TFDConnection);
begin
  inherited Create;
  if not Assigned(AConnection) then
    raise Exception.Create(rsConnectionNotAssigned);

  FConnection := AConnection;
  InitQueries;
end;

destructor TContactsRegisterDBService.Destroy;
begin
  FqryExec.Free;
  FqryContactTypes.Free;
  FqryContacts.Free;
  FqryPersons.Free;

  inherited;
end;

function TContactsRegisterDBService.CreateQuery: TFDQuery;
begin
  Result := TFDQuery.Create(nil);
   Result.Connection := FConnection;
end;

procedure TContactsRegisterDBService.InitQueries;
begin

  FqryPersons := CreateQuery;
  FqryPersons.SQL.Text := 'SELECT * FROM SP_FIND_PERSONS(:F_GENDER, :F_FIO, :F_CONTACT, :F_AGE, :F_MAX_ROWS)';

    FqryPersons.ParamByName('F_GENDER').DataType  := ftString;
    FqryPersons.ParamByName('F_FIO').DataType     := ftString;
    FqryPersons.ParamByName('F_CONTACT').DataType := ftString;
    FqryPersons.ParamByName('F_AGE').DataType     := ftInteger;
    FqryPersons.ParamByName('F_MAX_ROWS').DataType := ftInteger;

  FqryContacts := CreateQuery;
    FqryContacts.SQL.Text := 'SELECT * FROM SP_GET_PERSON_CONTACTS(:P_PERSON_ID)';
    FqryContacts.ParamByName('P_PERSON_ID').DataType := ftInteger;

  FqryContactTypes := CreateQuery;
    FqryContactTypes.SQL.Text := 'SELECT * FROM SP_GET_CONTACT_TYPES';

  FqryExec := CreateQuery;
end;

procedure TContactsRegisterDBService.LoadContactTypes;
begin
  FqryContactTypes.Close;
  FqryContactTypes.Open;
end;


{$REGION 'Фильтр-Выборка'}

procedure TContactsRegisterDBService.PrepareFindPersons(const AFilter: TContactsRegisterFilter);
var
  GenderStr, FIOStr, ContactStr: string;
begin
  FqryPersons.DisableControls;
  try
    FqryPersons.Close;
    FqryPersons.ParamByName('F_GENDER').Clear;
    FqryPersons.ParamByName('F_FIO').Clear;
    FqryPersons.ParamByName('F_CONTACT').Clear;
    FqryPersons.ParamByName('F_AGE').Clear;
    FqryPersons.ParamByName('F_MAX_ROWS').AsInteger := cDefaultMaxRows;


    if Assigned(AFilter) then
    begin
      GenderStr := Trim(AFilter.Gender);
      if GenderStr <> '' then
        FqryPersons.ParamByName('F_GENDER').AsString := GenderStr;
      FIOStr := Trim(AFilter.FIO);
      if Length(FIOStr) >= 2 then
        FqryPersons.ParamByName('F_FIO').AsString := FIOStr;
      ContactStr := Trim(AFilter.Contact);
      if Length(ContactStr) >= 4 then
        FqryPersons.ParamByName('F_CONTACT').AsString := ContactStr;
      if AFilter.Age >= 0 then
        FqryPersons.ParamByName('F_AGE').AsInteger := AFilter.Age;
    end;
  except
    FqryPersons.EnableControls;
    raise;
  end;
end;


procedure TContactsRegisterDBService.OpenPersonsQuery;
begin
  FqryPersons.Open;
end;


//Основная выборка данных с применением комбинированного фильтра
procedure TContactsRegisterDBService.FindPersons(const AFilter: TContactsRegisterFilter);
begin
  PrepareFindPersons(AFilter);
  try
    OpenPersonsQuery;
  finally
    FinishFindPersons;
  end;
end;

procedure TContactsRegisterDBService.FinishFindPersons;
begin
  FqryPersons.EnableControls;
end;


{$ENDREGION}


{$REGION 'Персона'}

procedure TContactsRegisterDBService.LoadPersonContacts(APersonID: Integer);
begin
  FqryContacts.DisableControls;
  try
    FqryContacts.Close;
    if APersonID > 0 then
    begin
      FqryContacts.ParamByName('P_PERSON_ID').AsInteger := APersonID;
      FqryContacts.Open;
    end;
  finally
    FqryContacts.EnableControls;
  end;
end;



function TContactsRegisterDBService.AddPerson(const APerson: TPersonData): Integer;
begin

  FqryExec.Close;
    FqryExec.SQL.Text :=
      'SELECT NEW_ID FROM SP_ADD_PERSON(:P_LAST_NAME, :P_FIRST_NAME, :P_MIDDLE_NAME, :P_GENDER, :P_BIRTH_DATE)';

    FqryExec.ParamByName('P_LAST_NAME').AsString   := Trim(APerson.LastName);
    FqryExec.ParamByName('P_FIRST_NAME').AsString  := Trim(APerson.FirstName);
    FqryExec.ParamByName('P_MIDDLE_NAME').AsString := Trim(APerson.MiddleName);
    FqryExec.ParamByName('P_GENDER').AsString      := Trim(APerson.Gender);
    FqryExec.ParamByName('P_BIRTH_DATE').AsDate    := APerson.BirthDate;

  FConnection.StartTransaction;
  try
    FqryExec.Open;
      Result := FqryExec.FieldByName('NEW_ID').AsInteger;
    FqryExec.Close;
    FConnection.Commit;
  except
    on E: Exception do
    begin
      if FConnection.InTransaction then
        FConnection.Rollback;
      raise;
    end;
  end;

end;


procedure TContactsRegisterDBService.DeletePerson(APersonID: Integer);
begin

  FqryExec.Close;
    FqryExec.SQL.Text := 'EXECUTE PROCEDURE SP_DELETE_PERSON(:P_ID)';
    FqryExec.ParamByName('P_ID').AsInteger := APersonID;

  FConnection.StartTransaction;
  try
    FqryExec.ExecSQL;
    FConnection.Commit;
  except
    on E: Exception do
    begin
      if FConnection.InTransaction then
        FConnection.Rollback;
      raise;
    end;
  end;

end;



function TContactsRegisterDBService.UpdatePerson(const APerson: TPersonData): boolean;
begin
  Result := False;
  FqryExec.Close;
    FqryExec.SQL.Text :=
      'EXECUTE PROCEDURE SP_UPDATE_PERSON(:P_ID, :P_LAST_NAME, :P_FIRST_NAME, :P_MIDDLE_NAME, :P_GENDER, :P_BIRTH_DATE)';

    FqryExec.ParamByName('P_ID').AsInteger   := APerson.ID;
    FqryExec.ParamByName('P_LAST_NAME').AsString   := Trim(APerson.LastName);
    FqryExec.ParamByName('P_FIRST_NAME').AsString  := Trim(APerson.FirstName);
    FqryExec.ParamByName('P_MIDDLE_NAME').AsString := Trim(APerson.MiddleName);
    FqryExec.ParamByName('P_GENDER').AsString      := Trim(APerson.Gender);
    FqryExec.ParamByName('P_BIRTH_DATE').AsDate    := APerson.BirthDate;

  FConnection.StartTransaction;
  try
    FqryExec.ExecSQL;
    FConnection.Commit;
    Result := True;
  except
    on E: Exception do
    begin
      if FConnection.InTransaction then
        FConnection.Rollback;
      raise;
    end;
  end;


end;


{$ENDREGION}


{$REGION 'Контакт Инфо'}

function TContactsRegisterDBService.AddContact(const AContact: TContactData): Integer;
begin
  FqryExec.Close;
  FqryExec.SQL.Text :=
    'SELECT NEW_ID FROM SP_ADD_CONTACT(:P_PERSON_ID, :P_TYPE_ID, :P_CONTACT_INFO)';

  FqryExec.ParamByName('P_PERSON_ID').AsInteger   := AContact.PersonID;
  FqryExec.ParamByName('P_TYPE_ID').AsInteger     := AContact.TypeID;
  FqryExec.ParamByName('P_CONTACT_INFO').AsString := Trim(AContact.ContactInfo);

  FConnection.StartTransaction;
  try
    FqryExec.Open;
     Result := FqryExec.FieldByName('NEW_ID').AsInteger;
    FqryExec.Close;
    FConnection.Commit;
  except
    on E: Exception do
    begin
      if FConnection.InTransaction then
        FConnection.Rollback;
      raise;
    end;
  end;
end;


procedure TContactsRegisterDBService.DeleteContact(AContactID: Integer);
begin
  FqryExec.Close;
  FqryExec.SQL.Text := 'EXECUTE PROCEDURE SP_DELETE_CONTACT(:P_ID)';
  FqryExec.ParamByName('P_ID').AsInteger := AContactID;

  FConnection.StartTransaction;
  try
    FqryExec.ExecSQL;
    FConnection.Commit;
  except
    on E: Exception do
    begin
      if FConnection.InTransaction then
        FConnection.Rollback;
      raise;
    end;
  end;
end;

function TContactsRegisterDBService.UpdateContact(AContactID: Integer;
  const AContactInfo: string): Boolean;
begin
 Result := False;
 FqryExec.Close;
  FqryExec.SQL.Text := 'EXECUTE PROCEDURE SP_UPDATE_CONTACT(:P_ID, :P_CONTACT_INFO)';
  FqryExec.ParamByName('P_ID').AsInteger           := AContactID;
  FqryExec.ParamByName('P_CONTACT_INFO').AsString  := Trim(AContactInfo);
  FConnection.StartTransaction;
  try
    FqryExec.ExecSQL;
    FConnection.Commit;
    Result := True;
  except
    on E: Exception do
    begin
      if FConnection.InTransaction then
        FConnection.Rollback;
      raise;
    end;
  end;
end;


{$ENDREGION}


end.

