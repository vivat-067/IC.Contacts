unit icUtils;

interface

uses
  Vcl.Controls, Vcl.Forms, System.SysUtils, System.IOUtils,  System.DateUtils,
  cxGridCustomTableView;



procedure SetFrameParent(AItem: TWinControl; AFrame: TFrame);

function GetAppConfigPath(const AConfigName: string = 'settings.config'): string;

function ExtractReadableDBError(E: Exception): string;

function GenderCodeToText(const AGenderCode: string): string;



function IsGridDataRowFocused(AGridView: TcxCustomGridTableView): Boolean;


implementation

uses
  FireDAC.Stan.Error;


resourcestring
  rsGenderMale   = 'Мужской';
  rsGenderFemale = 'Женский';


procedure SetFrameParent(AItem: TWinControl; AFrame: TFrame);
begin
  AFrame.Parent := AItem;
  AFrame.Align := alClient;
end;

function GetAppConfigPath(const AConfigName: string): string;
begin
  Result := TPath.Combine(ExtractFilePath(ParamStr(0)), AConfigName);
end;

function ExtractReadableDBError(E: Exception): string;
var
  PosIdx: Integer;
begin
  Result := E.Message;

  if E is EFDDBEngineException then
  begin
    PosIdx := Pos('EX_', Result);
    if PosIdx > 0 then
    begin
      Result := Copy(Result, PosIdx, MaxInt);
      PosIdx := Pos(' ', Result);
      if PosIdx > 0 then
        Result := Trim(Copy(Result, PosIdx + 1, MaxInt));
    end;

    PosIdx := Pos('At procedure', Result);
    if PosIdx > 0 then
      Result := Trim(Copy(Result, 1, PosIdx - 1));
  end;
end;

function GenderCodeToText(const AGenderCode: string): string;
var
  Code: string;
begin
  Code := UpperCase(Trim(AGenderCode));
  if Code = 'M' then
    Result := rsGenderMale
  else if Code = 'F' then
    Result := rsGenderFemale
  else
    Result := AGenderCode;
end;


function CalcAge(ABirthDate: TDate): Integer;
begin
  if (ABirthDate <= 0) or (ABirthDate > Date) then
      Exit(0);

  Result := YearOf(Date) - YearOf(ABirthDate);
  if IncYear(ABirthDate, Result) > Date then
    Dec(Result);
end;



function IsGridDataRowFocused(AGridView: TcxCustomGridTableView): Boolean;
begin
  Result := Assigned(AGridView) and
            Assigned(AGridView.Controller) and
            Assigned(AGridView.Controller.FocusedRecord) and
            AGridView.Controller.FocusedRecord.IsData;
end;


end.

