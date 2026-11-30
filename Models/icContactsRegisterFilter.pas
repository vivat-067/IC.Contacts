unit icContactsRegisterFilter;

interface

uses
  System.SysUtils, System.JSON.Serializers;

type
  [JsonSerialize(TJsonMemberSerialization.Public)]
  TContactsRegisterFilter = class
  private
    FGender: string;
    FFIO: string;
    FContact: string;
    FAge: Integer;
  public
    [JsonProperty('gender')]
    property Gender: string read FGender write FGender;
    [JsonProperty('fio')]
    property FIO: string read FFIO write FFIO;
    [JsonProperty('contact')]
    property Contact: string read FContact write FContact;
    [JsonProperty('age')]
    property Age: Integer read FAge write FAge;

    function IsValid(out AErrorMsg: string): Boolean;
    procedure Clear;

    constructor Create;
    procedure Assign(Source: TContactsRegisterFilter);
  end;

implementation

resourcestring
  rsInvalidGender = 'Указано некорректное значение фильтра по полу.';
  rsInvalidFIOLength = 'Для поиска по ФИО необходимо ввести минимум 2 символа.';
  rsInvalidContactLength = 'Для поиска по контакту необходимо ввести минимум 4 символа.';
  rsInvalidAge = 'Возраст не может быть отрицательным или превышать 150 лет.';

constructor TContactsRegisterFilter.Create;
begin
  inherited Create;
  Clear;
end;

procedure TContactsRegisterFilter.Clear;
begin
  FGender  := string.Empty;
  FFIO     := string.Empty;
  FContact := string.Empty;
  FAge     := -1;
end;

procedure TContactsRegisterFilter.Assign(Source: TContactsRegisterFilter);
begin
  if Source <> nil then
  begin
    FGender  := Source.FGender;
    FFIO     := Source.FFIO;
    FContact := Source.FContact;
    FAge     := Source.FAge;
  end;
end;

function TContactsRegisterFilter.IsValid(out AErrorMsg: string): Boolean;
var
  TrimmedValue: string;
begin
  Result := False;
  AErrorMsg := string.Empty;

  TrimmedValue := Trim(FGender);
  if (TrimmedValue <> '') and (TrimmedValue <> 'M') and (TrimmedValue <> 'F') then
  begin
    AErrorMsg := rsInvalidGender;
    Exit;
  end;

  TrimmedValue := Trim(FFIO);
  if (TrimmedValue <> '') and (Length(TrimmedValue) < 2) then
  begin
    AErrorMsg := rsInvalidFIOLength;
    Exit;
  end;

  TrimmedValue := Trim(FContact);
  if (TrimmedValue <> '') and (Length(TrimmedValue) < 4) then
  begin
    AErrorMsg := rsInvalidContactLength;
    Exit;
  end;

  if (FAge <> -1) and ((FAge < 0) or (FAge > 150)) then
  begin
    AErrorMsg := rsInvalidAge;
    Exit;
  end;

  Result := True;
end;

end.

