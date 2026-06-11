{
  Кейс-задача № 4
  WEB-приложение «Каталог туров»
  Delphi 10.2 + IIS (WebBroker) + MS SQL Server
}

unit WebModuleUnit;

interface

uses
  System.SysUtils, System.Classes, HTTPApp, Web.HTTPApp,
  Data.DB, Data.SqlExpr, Data.DBXMsSQL;

type
  TWebModule1 = class(TWebModule)
    procedure WebModule1DefaultHandlerAction(Sender: TObject;
      Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
  private
    function GetConnection: TSQLConnection;
    function RenderTourList: string;
    function RenderTourDetail(ATourId: Integer): string;
    function RenderRequestForm(ATourId: Integer): string;
    function ProcessRequestForm(Request: TWebRequest): string;
  public
  end;

var
  WebModuleClass: TComponentClass = TWebModule1;

implementation

{$R *.dfm}

function TWebModule1.GetConnection: TSQLConnection;
begin
  Result := TSQLConnection.Create(nil);
  Result.DriverName := 'MSSQL';
  Result.Params.Values['HostName'] := 'localhost';
  Result.Params.Values['Database'] := 'TourCatalog';
  Result.Params.Values['User_Name'] := 'sa';
  Result.Params.Values['Password'] := 'your_password';
  Result.Connected := True;
end;

function TWebModule1.RenderTourList: string;
var
  Conn: TSQLConnection;
  Query: TSQLQuery;
begin
  Result := '<html><head><title>Каталог туров</title></head><body>';
  Result := Result + '<h1>Каталог туров</h1><ul>';
  Conn := GetConnection;
  Query := TSQLQuery.Create(nil);
  try
    Query.SQLConnection := Conn;
    Query.SQL.Text :=
      'SELECT t.TourId, t.TourName, c.CountryName, t.Duration, t.Price ' +
      'FROM Tours t JOIN Countries c ON t.CountryId = c.CountryId';
    Query.Open;
    while not Query.Eof do
    begin
      Result := Result + Format(
        '<li><a href="?id=%d">%s</a> — %s, %d дн., %.0f руб.</li>',
        [Query.FieldByName('TourId').AsInteger,
         Query.FieldByName('TourName').AsString,
         Query.FieldByName('CountryName').AsString,
         Query.FieldByName('Duration').AsInteger,
         Query.FieldByName('Price').AsFloat]);
      Query.Next;
    end;
  finally
    Query.Free;
    Conn.Free;
  end;
  Result := Result + '</ul></body></html>';
end;

function TWebModule1.RenderTourDetail(ATourId: Integer): string;
var
  Conn: TSQLConnection;
  Query: TSQLQuery;
begin
  Result := '<html><head><title>Тур</title></head><body>';
  Conn := GetConnection;
  Query := TSQLQuery.Create(nil);
  try
    Query.SQLConnection := Conn;
    Query.SQL.Text :=
      'SELECT t.TourName, t.Description, t.Duration, t.Price, c.CountryName ' +
      'FROM Tours t JOIN Countries c ON t.CountryId = c.CountryId ' +
      'WHERE t.TourId = :id';
    Query.ParamByName('id').AsInteger := ATourId;
    Query.Open;
    if not Query.IsEmpty then
    begin
      Result := Result + Format('<h1>%s</h1>', [Query.FieldByName('TourName').AsString]);
      Result := Result + Format('<p>Страна: %s</p>', [Query.FieldByName('CountryName').AsString]);
      Result := Result + Format('<p>Длительность: %d дн.</p>', [Query.FieldByName('Duration').AsInteger]);
      Result := Result + Format('<p>Цена: %.0f руб.</p>', [Query.FieldByName('Price').AsFloat]);
      Result := Result + Format('<p>%s</p>', [Query.FieldByName('Description').AsString]);
      Result := Result + Format('<a href="?action=request&id=%d">Оставить заявку</a>', [ATourId]);
    end
    else
      Result := Result + '<p>Тур не найден</p>';
  finally
    Query.Free;
    Conn.Free;
  end;
  Result := Result + '<br><a href="/">Назад к списку</a></body></html>';
end;

function TWebModule1.RenderRequestForm(ATourId: Integer): string;
begin
  Result :=
    '<html><head><title>Заявка на тур</title></head><body>' +
    '<h1>Оформление заявки</h1>' +
    Format('<form method="post" action="?action=submit&id=%d">', [ATourId]) +
    '<p>ФИО: <input type="text" name="name" required></p>' +
    '<p>Email: <input type="email" name="email" required></p>' +
    '<p>Телефон: <input type="text" name="phone" required></p>' +
    '<p>Кол-во человек: <input type="number" name="persons" value="1" min="1"></p>' +
    '<input type="submit" value="Отправить">' +
    '</form></body></html>';
end;

function TWebModule1.ProcessRequestForm(Request: TWebRequest): string;
var
  Conn: TSQLConnection;
  Query: TSQLQuery;
  TourId: Integer;
begin
  TourId := StrToIntDef(Request.QueryFields.Values['id'], 0);
  Conn := GetConnection;
  Query := TSQLQuery.Create(nil);
  try
    Query.SQLConnection := Conn;
    Query.SQL.Text :=
      'INSERT INTO TourRequests (TourId, ClientName, ClientEmail, ClientPhone, Persons) ' +
      'VALUES (:tourId, :name, :email, :phone, :persons)';
    Query.ParamByName('tourId').AsInteger := TourId;
    Query.ParamByName('name').AsString := Request.ContentFields.Values['name'];
    Query.ParamByName('email').AsString := Request.ContentFields.Values['email'];
    Query.ParamByName('phone').AsString := Request.ContentFields.Values['phone'];
    Query.ParamByName('persons').AsInteger := StrToIntDef(Request.ContentFields.Values['persons'], 1);
    Query.ExecSQL;
  finally
    Query.Free;
    Conn.Free;
  end;
  Result := '<html><body><h1>Заявка успешно отправлена!</h1>' +
            '<a href="/">Вернуться к каталогу</a></body></html>';
end;

procedure TWebModule1.WebModule1DefaultHandlerAction(Sender: TObject;
  Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
var
  Action, TourIdStr: string;
  TourId: Integer;
begin
  Response.ContentType := 'text/html; charset=utf-8';
  Action := Request.QueryFields.Values['action'];
  TourIdStr := Request.QueryFields.Values['id'];
  TourId := StrToIntDef(TourIdStr, 0);

  if Action = 'request' then
    Response.Content := RenderRequestForm(TourId)
  else if Action = 'submit' then
    Response.Content := ProcessRequestForm(Request)
  else if TourId > 0 then
    Response.Content := RenderTourDetail(TourId)
  else
    Response.Content := RenderTourList;

  Handled := True;
end;

end.
