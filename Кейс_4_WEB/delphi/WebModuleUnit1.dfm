object WebModule1: TWebModule1
  BeforeDispatch = WebModuleBeforeDispatch
  AfterDispatch = WebModuleAfterDispatch
  Actions = <
    item
      Default = True
      Name = 'IndexAction'
      PathInfo = '/index'
      OnAction = WebModule1IndexAction
    end
    item
      MethodType = mtPost
      Name = 'AddAction'
      PathInfo = '/add'
      OnAction = WebModule1AddAction
    end
    item
      Name = 'ListAction'
      PathInfo = '/list'
      OnAction = WebModule1ListAction
    end>
  Height = 230
  Width = 415
  object ADOConnection1: TADOConnection
    ConnectionString =
      'Provider=MSOLEDBSQL;Data Source=localhost;Initial Catalog=TourWeb;' +
      'User ID=tourweb;Password=Tour_2026!;Persist Security Info=True'
    LoginPrompt = False
    Left = 48
    Top = 24
  end
  object ADOQuery1: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 160
    Top = 24
  end
end
