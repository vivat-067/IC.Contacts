object frmContactsPersonEditor: TfrmContactsPersonEditor
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #1056#1077#1076#1072#1082#1090#1086#1088
  ClientHeight = 322
  ClientWidth = 393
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
    Width = 393
    Height = 322
    Align = alClient
    TabOrder = 0
    object btnClose: TcxButton
      Left = 306
      Top = 285
      Width = 75
      Height = 25
      Action = acClose
      ModalResult = 8
      TabOrder = 7
    end
    object btnSave: TcxButton
      Left = 224
      Top = 285
      Width = 75
      Height = 25
      Action = acSave
      ModalResult = 1
      TabOrder = 6
    end
    object edID: TcxTextEdit
      Left = 104
      Top = 64
      Enabled = False
      Properties.ReadOnly = True
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 0
      Width = 121
    end
    object edLastName: TcxMaskEdit
      Left = 104
      Top = 98
      Properties.ClearKey = 46
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '['#1072'-'#1103#1040'-'#1071#1105#1025'a-zA-Z\-\s]{0,50}'
      Properties.MaxLength = 0
      Properties.OnChange = edEditorPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 1
      Width = 277
    end
    object edMiddleName: TcxMaskEdit
      Left = 104
      Top = 166
      AutoSize = False
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '['#1072'-'#1103#1040'-'#1071#1105#1025'a-zA-Z\-\s]{0,50}'
      Properties.OnChange = edEditorPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Height = 27
      Width = 277
    end
    object edFirstName: TcxMaskEdit
      Left = 104
      Top = 132
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '['#1072'-'#1103#1040'-'#1071#1105#1025'a-zA-Z\-\s]{0,50}'
      Properties.OnChange = edEditorPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Width = 277
    end
    object rgGender: TcxRadioGroup
      Left = 264
      Top = 200
      Properties.DefaultValue = 'M'
      Properties.ImmediatePost = True
      Properties.Items = <
        item
          Caption = #1052#1091#1078#1089#1082#1086#1081
          Value = 'M'
        end
        item
          Caption = #1046#1077#1085#1089#1082#1080#1081
          Value = 'F'
        end>
      Properties.OnChange = edEditorPropertiesChange
      ItemIndex = 0
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.TransparentBorder = False
      TabOrder = 5
      Height = 65
      Width = 117
    end
    object edBirthDate: TcxDateEdit
      Left = 104
      Top = 219
      AutoSize = False
      Properties.OnChange = edEditorPropertiesChange
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      Style.ButtonStyle = bts3D
      Style.PopupBorderStyle = epbsFrame3D
      TabOrder = 4
      Height = 27
      Width = 121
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
      Offsets.Top = 10
      ItemIndex = 1
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object liID: TdxLayoutItem
      Parent = dxLayoutGroup1
      AlignHorz = ahLeft
      CaptionOptions.Text = #1048#1044':'
      Control = edID
      ControlOptions.OriginalHeight = 27
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Enabled = False
      Index = 2
    end
    object liLastName: TdxLayoutItem
      Parent = dxLayoutGroup1
      CaptionOptions.Text = #1060#1072#1084#1080#1083#1080#1103':'
      Control = edLastName
      ControlOptions.OriginalHeight = 27
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object liMiddleName: TdxLayoutItem
      Parent = dxLayoutGroup1
      CaptionOptions.Text = #1054#1090#1095#1077#1089#1090#1074#1086':'
      Control = edMiddleName
      ControlOptions.OriginalHeight = 27
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 5
    end
    object liFirstName: TdxLayoutItem
      Parent = dxLayoutGroup1
      CaptionOptions.Text = #1048#1084#1103':'
      Control = edFirstName
      ControlOptions.OriginalHeight = 27
      ControlOptions.OriginalWidth = 206
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object liGender: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup1
      AlignHorz = ahClient
      AlignVert = avCenter
      CaptionOptions.Text = #1055#1086#1083':'
      Control = rgGender
      ControlOptions.AutoColor = True
      ControlOptions.OriginalHeight = 65
      ControlOptions.OriginalWidth = 96
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object liBirthDate: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup1
      AlignVert = avCenter
      CaptionOptions.Text = #1044#1072#1090#1072' '#1088#1086#1078#1076#1077#1085#1080#1103':'
      Control = edBirthDate
      ControlOptions.OriginalHeight = 27
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutGroup1: TdxLayoutGroup
      Parent = dxLayoutControl1Group_Root
      AlignHorz = ahClient
      AlignVert = avClient
      CaptionOptions.Text = 'New Group'
      ItemIndex = 2
      ShowBorder = False
      Index = 0
    end
    object dxLayoutAutoCreatedGroup1: TdxLayoutAutoCreatedGroup
      Parent = dxLayoutGroup1
      AlignVert = avTop
      LayoutDirection = ldHorizontal
      Index = 6
    end
    object dxLayoutItem1: TdxLayoutItem
      Parent = dxLayoutGroup1
      AlignHorz = ahLeft
      AlignVert = avTop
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
        20783D22302220793D2233322220636C6173733D22426C61636B223EEE9DBB3C
        2F746578743E0D0A3C2F7376673E0D0A}
      CaptionOptions.Text = #1055#1045#1056#1054#1057#1053#1040#1051#1068#1053#1067#1045' '#1044#1040#1053#1053#1067#1045
      Index = 0
    end
    object dxLayoutSeparatorItem1: TdxLayoutSeparatorItem
      Parent = dxLayoutGroup1
      CaptionOptions.Text = 'Separator'
      Index = 1
    end
  end
  object ActionList1: TActionList
    Left = 93
    Top = 130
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
