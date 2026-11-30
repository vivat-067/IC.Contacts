unit icContactsRegisterModels;

interface
type

  TPersonData = record
    ID: Integer;
    LastName: string;
    FirstName: string;
    MiddleName: string;
    Gender: string;
    BirthDate: TDate;
  end;

  TContactData = record
    ID: Integer;
    PersonID: Integer;
    TypeID: Integer;
    TypeName: string;
    ContactInfo: string;
  end;

implementation
end.
