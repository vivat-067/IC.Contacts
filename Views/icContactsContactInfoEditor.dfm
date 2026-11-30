object frmContactsContactInfoEditor: TfrmContactsContactInfoEditor
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #1056#1077#1076#1072#1082#1090#1086#1088
  ClientHeight = 221
  ClientWidth = 379
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  TextHeight = 15
  object dxLayoutControl1: TdxLayoutControl
    Left = 0
    Top = 0
    Width = 379
    Height = 221
    Align = alClient
    TabOrder = 0
    object btnClose: TcxButton
      Left = 292
      Top = 184
      Width = 75
      Height = 25
      Action = acClose
      ModalResult = 8
      TabOrder = 3
    end
    object btnSave: TcxButton
      Left = 210
      Top = 184
      Width = 75
      Height = 25
      Action = acSave
      ModalResult = 1
      TabOrder = 2
    end
    object edContactInfo: TcxTextEdit
      Left = 95
      Top = 108
      Properties.OnChange = EditorPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 1
      Width = 272
    end
    object cmbContactType: TcxComboBox
      Left = 95
      Top = 74
      Properties.ImmediatePost = True
      Properties.ImmediateUpdateText = True
      Properties.OnChange = EditorPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      Style.ButtonStyle = bts3D
      Style.PopupBorderStyle = epbsFrame3D
      TabOrder = 0
      Width = 272
    end
    object dxLayoutControl1Group_Root: TdxLayoutGroup
      AlignHorz = ahClient
      AlignVert = avClient
      Hidden = True
      ShowBorder = False
      Index = -1
    end
    object liClose: TdxLayoutItem
      Parent = lgControlButtons
      CaptionOptions.Text = 'cxButton1'
      CaptionOptions.Visible = False
      Control = btnClose
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 75
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object liSave: TdxLayoutItem
      Parent = lgControlButtons
      CaptionOptions.Visible = False
      Control = btnSave
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 75
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lgControlButtons: TdxLayoutGroup
      Parent = dxLayoutControl1Group_Root
      AlignHorz = ahRight
      AlignVert = avBottom
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object liContactInfo: TdxLayoutItem
      Parent = lgMain
      CaptionOptions.Text = #1048#1085#1092#1086#1088#1084#1072#1094#1080#1103':'
      Control = edContactInfo
      ControlOptions.OriginalHeight = 27
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object lgMain: TdxLayoutGroup
      Parent = dxLayoutControl1Group_Root
      AlignHorz = ahClient
      AlignVert = avClient
      ShowBorder = False
      Index = 0
    end
    object liContactType: TdxLayoutItem
      Parent = lgMain
      Offsets.Top = 10
      CaptionOptions.Text = #1058#1080#1087' '#1082#1086#1085#1090#1072#1082#1090#1072':'
      Control = cmbContactType
      ControlOptions.OriginalHeight = 27
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutItem1: TdxLayoutItem
      Parent = lgMain
      AlignHorz = ahLeft
      CaptionOptions.Glyph.SourceDPI = 96
      CaptionOptions.Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
        462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        61796572312220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F
        323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777
        772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D22
        307078222076696577426F783D2230203020333220333222207374796C653D22
        656E61626C652D6261636B67726F756E643A6E6577203020302033322033323B
        2220786D6C3A73706163653D227072657365727665223E262331333B26233130
        3B20203C7374796C6520747970653D22746578742F6373732220786D6C3A7370
        6163653D227072657365727665223E2E426C61636B262331333B262331303B20
        2020207B262331333B262331303B20202020202066696C6C3A23373237323732
        3B262331333B262331303B202020202020666F6E742D66616D696C793A266170
        6F733B64782D666F6E742D69636F6E732661706F733B3B262331333B26233130
        3B202020202020666F6E742D73697A653A333270783B262331333B262331303B
        202020207D262331333B262331303B20203C2F7374796C653E0D0A3C74657874
        20783D22302220793D2233322220636C6173733D22426C61636B223EEEA08B3C
        2F746578743E0D0A3C2F7376673E0D0A}
      CaptionOptions.Text = #1050#1054#1053#1058#1040#1050#1058#1053#1067#1045' '#1044#1040#1053#1053#1067#1045
      Index = 0
    end
    object dxLayoutSeparatorItem1: TdxLayoutSeparatorItem
      Parent = lgMain
      CaptionOptions.Text = 'Separator'
      Index = 1
    end
  end
  object ActionList1: TActionList
    Left = 121
    Top = 155
    object acSave: TAction
      Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
      OnExecute = acSaveExecute
      OnUpdate = acSaveUpdate
    end
    object acClose: TAction
      Caption = #1047#1072#1082#1088#1099#1090#1100
      OnExecute = acCloseExecute
    end
  end
end
