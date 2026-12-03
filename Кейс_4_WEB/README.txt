Кейс-задача 4

Анализ WEB-систем находится в файле analysis.docx.

Web-приложение "Турагентство" на Delphi (WebBroker, ISAPI) для IIS, база данных в MS SQL Server.
На главной странице список туров и форма заявки, на странице "Заявки" список всех заявок.
Проверено в RAD Studio 13 Community Edition.

Запуск:
1. Выполнить db/tourweb.sql в SQL Server.
2. Открыть delphi/TourWeb.dproj в Delphi и собрать TourWeb.dll (платформа Windows 32-bit).
3. Скопировать TourWeb.dll в C:\inetpub\tourweb, в IIS добавить приложение tourweb с этой папкой. Для пула приложений включить 32-разрядные приложения.
4. В IIS в "Ограничения ISAPI и CGI" разрешить TourWeb.dll, в "Сопоставления обработчиков" включить выполнение.
5. Открыть http://localhost/tourweb/TourWeb.dll/
