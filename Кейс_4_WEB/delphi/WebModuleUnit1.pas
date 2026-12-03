unit WebModuleUnit1;

interface

uses
  System.SysUtils, System.Classes, Web.HTTPApp, Data.DB, Data.Win.ADODB;

type
  TWebModule1 = class(TWebModule)
    ADOConnection1: TADOConnection;
    ADOQuery1: TADOQuery;
    procedure WebModuleBeforeDispatch(Sender: TObject; Request: TWebRequest;
      Response: TWebResponse; var Handled: Boolean);
    procedure WebModuleAfterDispatch(Sender: TObject; Request: TWebRequest;
      Response: TWebResponse; var Handled: Boolean);
    procedure WebModule1IndexAction(Sender: TObject; Request: TWebRequest;
      Response: TWebResponse; var Handled: Boolean);
    procedure WebModule1AddAction(Sender: TObject; Request: TWebRequest;
      Response: TWebResponse; var Handled: Boolean);
    procedure WebModule1ListAction(Sender: TObject; Request: TWebRequest;
      Response: TWebResponse; var Handled: Boolean);
  end;

var
  WebModuleClass: TComponentClass = TWebModule1;

implementation

{$R *.dfm}

uses
  Winapi.ActiveX;

function Page(Title, Body: string): string;
begin
  Result := '<html><head><meta charset="utf-8"><title>' + Title + '</title></head><body>' +
    '<p><a href="index">Туры</a> | <a href="list">Заявки</a></p>' +
    '<h1>' + Title + '</h1>' + Body + '</body></html>';
end;

procedure TWebModule1.WebModuleBeforeDispatch(Sender: TObject; Request: TWebRequest;
  Response: TWebResponse; var Handled: Boolean);
begin
  CoInitialize(nil);
  ADOConnection1.Connected := True;
  Response.ContentType := 'text/html; charset=utf-8';
end;

procedure TWebModule1.WebModuleAfterDispatch(Sender: TObject; Request: TWebRequest;
  Response: TWebResponse; var Handled: Boolean);
begin
  ADOConnection1.Connected := False;
  CoUninitialize;
end;

procedure TWebModule1.WebModule1IndexAction(Sender: TObject; Request: TWebRequest;
  Response: TWebResponse; var Handled: Boolean);
var
  Table, Options: string;
begin
  Table := '<table border="1"><tr><th>Тур</th><th>Страна</th><th>Дней</th><th>Цена</th></tr>';
  Options := '';
  ADOQuery1.SQL.Text := 'SELECT id, name, country, days, price FROM tours';
  ADOQuery1.Open;
  while not ADOQuery1.Eof do
  begin
    Table := Table + '<tr><td>' + HTMLEncode(ADOQuery1.FieldByName('name').AsString) +
      '</td><td>' + HTMLEncode(ADOQuery1.FieldByName('country').AsString) +
      '</td><td>' + ADOQuery1.FieldByName('days').AsString +
      '</td><td>' + ADOQuery1.FieldByName('price').AsString + '</td></tr>';
    Options := Options + '<option value="' + ADOQuery1.FieldByName('id').AsString + '">' +
      HTMLEncode(ADOQuery1.FieldByName('name').AsString) + '</option>';
    ADOQuery1.Next;
  end;
  ADOQuery1.Close;
  Table := Table + '</table>';

  Response.Content := Page('Туры', Table +
    '<h2>Оставить заявку</h2>' +
    '<form method="post" action="add">' +
    '<p>Тур: <select name="tour">' + Options + '</select></p>' +
    '<p>Имя: <input name="name"></p>' +
    '<p>Телефон: <input name="phone"></p>' +
    '<p><input type="submit" value="Отправить"></p></form>');
end;

procedure TWebModule1.WebModule1AddAction(Sender: TObject; Request: TWebRequest;
  Response: TWebResponse; var Handled: Boolean);
var
  Name, Phone: string;
begin
  Name := Trim(Request.ContentFields.Values['name']);
  Phone := Trim(Request.ContentFields.Values['phone']);
  if (Name = '') or (Phone = '') then
  begin
    Response.Content := Page('Ошибка', '<p>Заполните имя и телефон.</p>');
    Exit;
  end;

  ADOQuery1.SQL.Text := 'INSERT INTO requests (tour_id, name, phone) VALUES (:tour, :name, :phone)';
  ADOQuery1.Parameters.ParamByName('tour').Value := StrToIntDef(Request.ContentFields.Values['tour'], 0);
  ADOQuery1.Parameters.ParamByName('name').Value := Name;
  ADOQuery1.Parameters.ParamByName('phone').Value := Phone;
  ADOQuery1.ExecSQL;

  Response.Content := Page('Заявка принята', '<p>Спасибо, ' + HTMLEncode(Name) + '! Мы вам перезвоним.</p>');
end;

procedure TWebModule1.WebModule1ListAction(Sender: TObject; Request: TWebRequest;
  Response: TWebResponse; var Handled: Boolean);
var
  Table: string;
begin
  Table := '<table border="1"><tr><th>№</th><th>Дата</th><th>Имя</th><th>Телефон</th><th>Тур</th></tr>';
  ADOQuery1.SQL.Text := 'SELECT r.id, r.created, r.name, r.phone, t.name AS tour ' +
    'FROM requests r JOIN tours t ON t.id = r.tour_id ORDER BY r.id DESC';
  ADOQuery1.Open;
  while not ADOQuery1.Eof do
  begin
    Table := Table + '<tr><td>' + ADOQuery1.FieldByName('id').AsString +
      '</td><td>' + ADOQuery1.FieldByName('created').AsString +
      '</td><td>' + HTMLEncode(ADOQuery1.FieldByName('name').AsString) +
      '</td><td>' + HTMLEncode(ADOQuery1.FieldByName('phone').AsString) +
      '</td><td>' + HTMLEncode(ADOQuery1.FieldByName('tour').AsString) + '</td></tr>';
    ADOQuery1.Next;
  end;
  ADOQuery1.Close;
  Response.Content := Page('Заявки', Table + '</table>');
end;

end.
