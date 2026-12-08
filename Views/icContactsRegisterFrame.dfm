object fraContactsRegister: TfraContactsRegister
  Left = 0
  Top = 0
  Width = 1312
  Height = 786
  TabOrder = 0
  object lcFilterPanel: TdxLayoutControl
    Left = 215
    Top = 0
    Width = 1097
    Height = 786
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    TabOrder = 0
    OptionsImage.Images = dmResources.ilButtons24
    object grPersons: TcxGrid
      Left = 12
      Top = 51
      Width = 735
      Height = 723
      TabOrder = 6
      object gvPersons: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        FindPanel.Behavior = fcbFilter
        FindPanel.DisplayMode = fpdmAlways
        FindPanel.InfoText = #1042#1074#1077#1076#1080#1090#1077' '#1090#1077#1082#1089#1090' '#1076#1083#1103' '#1087#1086#1080#1089#1082#1072'...'
        FindPanel.Layout = fplCompact
        FindPanel.Position = fppBottom
        FindPanel.ShowClearButton = False
        FindPanel.ShowCloseButton = False
        FindPanel.ShowFindButton = False
        FindPanel.ShowNextButton = False
        FindPanel.ShowPreviousButton = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellDblClick = gvPersonsCellDblClick
        OnFocusedRecordChanged = gvPersonsFocusedRecordChanged
        DataController.DataSource = dsPersons
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #1042#1089#1077#1075#1086': 0'
            Kind = skCount
            FieldName = 'Gender'
            Column = clGender
            DisplayText = #1042#1089#1077#1075#1086':'
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHiding = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.InvertSelect = False
        OptionsView.CellEndEllipsis = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.HeaderEndEllipsis = True
        OptionsView.HeaderHeight = 48
        OptionsView.Indicator = True
        object clID: TcxGridDBColumn
          Caption = #1048#1044
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          Width = 35
        end
        object clLastName: TcxGridDBColumn
          Caption = #1060#1072#1084#1080#1083#1080#1103
          DataBinding.FieldName = 'LAST_NAME'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 149
        end
        object clFirstName: TcxGridDBColumn
          Caption = #1048#1084#1103
          DataBinding.FieldName = 'FIRST_NAME'
          DataBinding.IsNullValueType = True
          Width = 105
        end
        object clMiddleName: TcxGridDBColumn
          Caption = #1054#1090#1095#1077#1089#1090#1074#1086
          DataBinding.FieldName = 'MIDDLE_NAME'
          DataBinding.IsNullValueType = True
          Width = 104
        end
        object clGender: TcxGridDBColumn
          Caption = #1055#1086#1083
          DataBinding.FieldName = 'GENDER'
          DataBinding.IsNullValueType = True
          OnGetDisplayText = clGenderGetDisplayText
          Width = 72
        end
        object clBirthDate: TcxGridDBColumn
          Caption = #1044#1072#1090#1072' '#1088#1086#1078#1076#1077#1085#1080#1103
          DataBinding.FieldName = 'BIRTH_DATE'
          DataBinding.IsNullValueType = True
          Width = 76
        end
        object clAge: TcxGridDBColumn
          Caption = #1042#1086#1079#1088#1072#1089#1090'  ('#1083#1077#1090')'
          DataBinding.FieldName = 'AGE'
          DataBinding.IsNullValueType = True
          Width = 57
        end
      end
      object glPersons: TcxGridLevel
        GridView = gvPersons
      end
    end
    object btnApplyFilter: TcxButton
      Left = 662
      Top = 12
      Width = 90
      Height = 25
      Action = acApplyFilter
      ParentShowHint = False
      ShowHint = False
      TabOrder = 4
    end
    object btnClearFilter: TcxButton
      Left = 759
      Top = 12
      Width = 90
      Height = 25
      Action = acСlearFilter
      ParentShowHint = False
      ShowHint = False
      TabOrder = 5
    end
    object cmbFilterGender: TcxComboBox
      Left = 88
      Top = 12
      Properties.DropDownListStyle = lsEditFixedList
      Properties.ImmediatePost = True
      Properties.ImmediateUpdateText = True
      Properties.ReadOnly = False
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      Style.ButtonStyle = bts3D
      Style.PopupBorderStyle = epbsFrame3D
      StyleDisabled.Color = clWindow
      StyleReadOnly.Color = clWindow
      TabOrder = 0
      Width = 100
    end
    object edFilterContact: TcxTextEdit
      Left = 411
      Top = 12
      Properties.ClearKey = 46
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Width = 150
    end
    object edFilterAge: TcxMaskEdit
      Left = 620
      Top = 12
      Properties.MaskKind = emkRegExprEx
      Properties.EditMask = '\d\d'
      Properties.MaxLength = 0
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Width = 35
    end
    object edFilterFIO: TcxMaskEdit
      Left = 231
      Top = 12
      Properties.ClearKey = 46
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '['#1072'-'#1103#1040'-'#1071#1105#1025'a-zA-Z\-\s]*'
      Properties.MaxLength = 0
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 1
      Width = 121
    end
    object grContacts: TcxGrid
      Left = 763
      Top = 317
      Width = 322
      Height = 425
      TabOrder = 14
      object gvContacts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        FilterBox.Visible = fvNever
        FindPanel.Behavior = fcbFilter
        FindPanel.InfoText = #1042#1074#1077#1076#1080#1090#1077' '#1090#1077#1082#1089#1090' '#1076#1083#1103' '#1087#1086#1080#1089#1082#1072'...'
        FindPanel.Layout = fplCompact
        FindPanel.Position = fppBottom
        FindPanel.ShowClearButton = False
        FindPanel.ShowCloseButton = False
        FindPanel.ShowFindButton = False
        FindPanel.ShowNextButton = False
        FindPanel.ShowPreviousButton = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellDblClick = gvContactsCellDblClick
        DataController.DataSource = dsContacts
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnFiltering = False
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.InvertSelect = False
        OptionsView.CellEndEllipsis = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.HeaderEndEllipsis = True
        OptionsView.Indicator = True
        object clContactID: TcxGridDBColumn
          Caption = #1048#1044
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          Visible = False
          Width = 48
        end
        object clContatctType: TcxGridDBColumn
          Caption = #1058#1080#1087
          DataBinding.FieldName = 'TYPE_NAME'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object clContactInfo: TcxGridDBColumn
          Caption = #1048#1085#1092#1086#1088#1084#1072#1094#1080#1103
          DataBinding.FieldName = 'CONTACT_INFO'
          DataBinding.IsNullValueType = True
          Width = 318
        end
      end
      object glContacts: TcxGridLevel
        GridView = gvContacts
      end
    end
    object edLastName: TcxDBTextEdit
      Left = 855
      Top = 103
      DataBinding.DataField = 'LAST_NAME'
      DataBinding.DataSource = dsPersons
      Properties.ReadOnly = True
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 8
      Width = 230
    end
    object edFirstName: TcxDBTextEdit
      Left = 855
      Top = 137
      DataBinding.DataField = 'FIRST_NAME'
      DataBinding.DataSource = dsPersons
      Properties.ReadOnly = True
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 9
      Width = 230
    end
    object btnContactOpen: TcxButton
      Left = 928
      Top = 749
      Width = 75
      Height = 25
      Action = acOpenContactInfo
      TabOrder = 16
    end
    object btnContactAdd: TcxButton
      Left = 846
      Top = 749
      Width = 75
      Height = 25
      Action = acAddContact
      TabOrder = 15
    end
    object btnContactRemove: TcxButton
      Left = 1010
      Top = 749
      Width = 75
      Height = 25
      Action = acRemoveContactInfo
      TabOrder = 17
    end
    object edAge: TcxDBTextEdit
      Left = 1035
      Top = 239
      AutoSize = False
      DataBinding.DataField = 'AGE'
      DataBinding.DataSource = dsPersons
      Properties.ReadOnly = True
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 13
      Height = 27
      Width = 50
    end
    object edGender: TcxDBImageComboBox
      Left = 855
      Top = 205
      DataBinding.DataField = 'GENDER'
      DataBinding.DataSource = dsPersons
      Properties.ImmediatePost = True
      Properties.Items = <
        item
          Description = #1052#1091#1078#1089#1082#1086#1081
          ImageIndex = 0
          Value = 'M'
        end
        item
          Description = #1046#1077#1085#1089#1082#1080#1081
          Value = 'F'
        end>
      Properties.ReadOnly = True
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      Style.ButtonStyle = bts3D
      Style.PopupBorderStyle = epbsFrame3D
      TabOrder = 11
      Width = 230
    end
    object edMiddleName: TcxDBTextEdit
      Left = 855
      Top = 171
      DataBinding.DataField = 'MIDDLE_NAME'
      DataBinding.DataSource = dsPersons
      Properties.ReadOnly = True
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 10
      Width = 230
    end
    object edBirthDate: TcxDBDateEdit
      Left = 855
      Top = 239
      DataBinding.DataField = 'BIRTH_DATE'
      DataBinding.DataSource = dsPersons
      Properties.ReadOnly = True
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebs3D
      Style.HotTrack = False
      Style.TransparentBorder = False
      Style.ButtonStyle = bts3D
      Style.PopupBorderStyle = epbsFrame3D
      TabOrder = 12
      Width = 121
    end
    object edCardID: TcxDBLabel
      Left = 1045
      Top = 56
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsPersons
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.HotTrack = False
      Style.TransparentBorder = False
      Style.IsFontAssigned = True
      TabOrder = 7
      Height = 21
      Width = 40
    end
    object lcFilterPanelGroup_Root: TdxLayoutGroup
      AlignHorz = ahClient
      AlignVert = avClient
      CaptionOptions.Visible = False
      Hidden = True
      ItemIndex = 1
      ShowBorder = False
      Index = -1
    end
    object lgFilter: TdxLayoutGroup
      Parent = lcFilterPanelGroup_Root
      CaptionOptions.AlignVert = tavCenter
      CaptionOptions.Text = #1060#1080#1083#1100#1090#1088
      CaptionOptions.Visible = False
      ItemIndex = 3
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lgGrids: TdxLayoutGroup
      Parent = lcFilterPanelGroup_Root
      AlignHorz = ahClient
      AlignVert = avClient
      ItemIndex = 2
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object liPersonsGrid: TdxLayoutItem
      Parent = lgGrids
      AlignHorz = ahClient
      AlignVert = avClient
      Control = grPersons
      ControlOptions.OriginalHeight = 577
      ControlOptions.OriginalWidth = 250
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object liGenerate: TdxLayoutItem
      Parent = lgFilter
      CaptionOptions.Text = 'cxButton1'
      CaptionOptions.Visible = False
      Control = btnApplyFilter
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 90
      ControlOptions.ShowBorder = False
      Index = 5
    end
    object liExport: TdxLayoutItem
      Parent = lgFilter
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxButton2'
      CaptionOptions.Visible = False
      Control = btnClearFilter
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 90
      ControlOptions.ShowBorder = False
      Index = 6
    end
    object liFilterBlock: TdxLayoutLabeledItem
      Parent = lgFilter
      Padding.Right = 5
      Padding.AssignedValues = [lpavBottom, lpavRight]
      CaptionOptions.Hint = #1041#1083#1086#1082' '#1087#1072#1088#1072#1084#1077#1090#1088#1086#1074' '#1092#1080#1083#1100#1090#1088#1072#1094#1080#1080' '#1086#1090#1095#1077#1090#1072
      CaptionOptions.ImageIndex = 15
      Index = 0
    end
    object liFileterGender: TdxLayoutItem
      Parent = lgFilter
      CaptionOptions.Text = #1055#1086#1083':'
      Control = cmbFilterGender
      ControlOptions.OriginalHeight = 23
      ControlOptions.OriginalWidth = 100
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object liFilterContactInfo: TdxLayoutItem
      Parent = lgFilter
      CaptionOptions.Text = #1050#1086#1085#1090#1072#1082#1090':'
      Control = edFilterContact
      ControlOptions.OriginalHeight = 23
      ControlOptions.OriginalWidth = 150
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object liFilterAge: TdxLayoutItem
      Parent = lgFilter
      CaptionOptions.Text = #1042#1086#1079#1088#1072#1089#1090':'
      Control = edFilterAge
      ControlOptions.OriginalHeight = 23
      ControlOptions.OriginalWidth = 35
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object liFilterFIO: TdxLayoutItem
      Parent = lgFilter
      CaptionOptions.Text = #1060#1048#1054':'
      Control = edFilterFIO
      ControlOptions.OriginalHeight = 23
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object liContactsGrid: TdxLayoutItem
      Parent = lgContactInfo
      AlignHorz = ahClient
      AlignVert = avClient
      Control = grContacts
      ControlOptions.OriginalHeight = 132
      ControlOptions.OriginalWidth = 250
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lgInfoCard: TdxLayoutGroup
      Parent = lgGrids
      AlignHorz = ahRight
      ShowBorder = False
      Index = 2
    end
    object lgInfoCardPerson: TdxLayoutGroup
      Parent = lgInfoCard
      AlignVert = avTop
      ItemIndex = 6
      ShowBorder = False
      Index = 0
    end
    object liLastName: TdxLayoutItem
      Parent = lgInfoCardPerson
      CaptionOptions.Text = #1060#1072#1084#1080#1083#1080#1103':'
      Control = edLastName
      ControlOptions.OriginalHeight = 23
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object liFirstName: TdxLayoutItem
      Parent = lgInfoCardPerson
      CaptionOptions.Text = #1048#1084#1103':'
      Control = edFirstName
      ControlOptions.OriginalHeight = 23
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object liInfoCardHdr: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup1
      AlignHorz = ahClient
      AlignVert = avTop
      Padding.AssignedValues = [lpavLeft]
      CaptionOptions.ImageIndex = 26
      CaptionOptions.Text = #1048#1053#1060#1054#1056#1052#1040#1062#1048#1054#1053#1053#1040#1071' '#1050#1040#1056#1058#1054#1063#1050#1040
      ControlOptions.OriginalHeight = 19
      ControlOptions.OriginalWidth = 82
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object liContactInfoHdr: TdxLayoutItem
      Parent = lgContactInfo
      AlignHorz = ahClient
      AlignVert = avTop
      Padding.Top = 5
      Padding.AssignedValues = [lpavLeft, lpavTop]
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
        20783D22302220793D2233322220636C6173733D22426C61636B223EEE9DB93C
        2F746578743E0D0A3C2F7376673E0D0A}
      CaptionOptions.Text = '  '#1050#1086#1085#1090#1072#1082#1090#1085#1072#1103' '#1080#1085#1092#1086#1088#1084#1072#1094#1080#1103
      Index = 0
    end
    object lgContactInfo: TdxLayoutGroup
      Parent = lgInfoCard
      AlignVert = avClient
      CaptionOptions.Text = 'New Group'
      ShowBorder = False
      Index = 1
    end
    object lgContactButtons: TdxLayoutGroup
      Parent = lgContactInfo
      AlignHorz = ahRight
      AlignVert = avBottom
      CaptionOptions.Layout = clBottom
      ItemIndex = 2
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object dxLayoutItem4: TdxLayoutItem
      Parent = lgContactButtons
      CaptionOptions.Visible = False
      Control = btnContactOpen
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 75
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutItem8: TdxLayoutItem
      Parent = lgContactButtons
      CaptionOptions.Visible = False
      Control = btnContactAdd
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 75
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object dxLayoutItem9: TdxLayoutItem
      Parent = lgContactButtons
      CaptionOptions.Visible = False
      Control = btnContactRemove
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 75
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object dxLayoutSeparatorItem1: TdxLayoutSeparatorItem
      Parent = lgInfoCardPerson
      CaptionOptions.Text = 'Separator'
      Index = 1
    end
    object dxLayoutSplitterItem1: TdxLayoutSplitterItem
      Parent = lgGrids
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      CaptionOptions.Text = 'Splitter'
      Index = 1
    end
    object liAge: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup3
      AlignVert = avClient
      CaptionOptions.Text = #1042#1086#1079#1088#1072#1089#1090':'
      Control = edAge
      ControlOptions.OriginalHeight = 27
      ControlOptions.OriginalWidth = 50
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object liGender: TdxLayoutItem
      Parent = lgInfoCardPerson
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.Text = #1055#1086#1083':'
      Control = edGender
      ControlOptions.OriginalHeight = 23
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 5
    end
    object liMiddleName: TdxLayoutItem
      Parent = lgInfoCardPerson
      CaptionOptions.Text = #1054#1090#1095#1077#1089#1090#1074#1086':'
      Control = edMiddleName
      ControlOptions.OriginalHeight = 23
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object liBirthDate: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup3
      AlignHorz = ahClient
      CaptionOptions.Text = #1044#1072#1090#1072' '#1088#1086#1078#1076#1077#1085#1080#1103':'
      Control = edBirthDate
      ControlOptions.OriginalHeight = 23
      ControlOptions.OriginalWidth = 121
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object liCardID: TdxLayoutItem
      Parent = dxLayoutAutoCreatedGroup1
      AlignVert = avCenter
      Padding.AssignedValues = [lpavLeft]
      Control = edCardID
      ControlOptions.OriginalHeight = 21
      ControlOptions.OriginalWidth = 40
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object dxLayoutAutoCreatedGroup1: TdxLayoutAutoCreatedGroup
      Parent = lgInfoCardPerson
      AlignVert = avTop
      LayoutDirection = ldHorizontal
      Index = 0
    end
    object dxLayoutAutoCreatedGroup3: TdxLayoutAutoCreatedGroup
      Parent = lgInfoCardPerson
      AlignHorz = ahClient
      AlignVert = avTop
      LayoutDirection = ldHorizontal
      Index = 6
    end
  end
  object nbMain: TdxNavBar
    Left = 0
    Top = 0
    Width = 207
    Height = 786
    Align = alLeft
    ActiveGroupIndex = 0
    TabOrder = 1
    LookAndFeel.NativeStyle = False
    View = 21
    OptionsBehavior.Common.AllowChildGroups = True
    OptionsBehavior.Common.AllowExpandAnimation = True
    OptionsBehavior.Common.AllowSelectLinks = True
    OptionsBehavior.Common.DragDropFlags = []
    OptionsBehavior.Common.EachGroupHasSelectedLink = True
    OptionsImage.SmallImages = dmResources.ilNavBar24
    object nbgICR: TdxNavBarGroup
      Caption = #1050#1072#1088#1090#1086#1090#1077#1082#1072
      Hint = #1056#1077#1077#1089#1090#1088' '#1082#1086#1085#1090#1072#1082#1090#1086#1074
      LargeImageIndex = 21
      SelectedLinkIndex = -1
      SmallImageIndex = 21
      TopVisibleLinkIndex = 0
      Links = <
        item
          Item = nbiAddPerson
          Position = 0
        end
        item
          Item = nbiRemovePerson
          Position = 2
        end
        item
          Item = nbiOpenPerson
          Position = 1
        end>
      ParentGroupIndex = -1
      Position = 0
    end
    object nbgSettings: TdxNavBarGroup
      Align = vaBottom
      Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1072
      SelectedLinkIndex = -1
      SmallImageIndex = 30
      TopVisibleLinkIndex = 0
      OptionsGroupControl.ShowControl = True
      OptionsGroupControl.UseControl = True
      Links = <>
      ParentGroupIndex = -1
      Position = 1
    end
    object nbiAddPerson: TdxNavBarItem
      Action = acAddPersonCard
      SmallImageIndex = 24
    end
    object nbiRemovePerson: TdxNavBarItem
      Tag = 3
      Action = acRemovePersonCard
      SmallImageIndex = 26
    end
    object nbiOptions: TdxNavBarItem
      Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
      SmallImageIndex = 30
    end
    object nbiOpenPerson: TdxNavBarItem
      Tag = 1
      Action = acOpenPersonCard
      SmallImageIndex = 27
    end
    object nbgSettingsControl: TdxNavBarGroupControl
      Left = 13
      Top = 732
      Width = 174
      Height = 41
      ParentColor = True
      TabOrder = 0
      UseStyle = True
      GroupIndex = 1
      OriginalHeight = 41
      object lcNavBarOptions: TdxLayoutControl
        Left = 0
        Top = 0
        Width = 174
        Height = 41
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = True
        ParentFont = False
        TabOrder = 0
        Transparent = True
        LayoutLookAndFeel = dmResources.dxLayoutCxLookAndFeelNavy
        OptionsImage.Images = dmResources.ilNavBar24
        object chkOptionsInfoCard: TcxCheckBox
          Tag = 3
          Left = 17
          Top = 84
          Caption = #1048#1085#1092#1086#1088#1084#1072#1094#1080#1086#1085#1085#1072#1103' '#1082#1072#1088#1090#1086#1095#1082#1072
          ParentFont = False
          Properties.ClearKey = 46
          Properties.ImmediatePost = True
          State = cbsChecked
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindow
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.HotTrack = False
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          TabOrder = 1
          Transparent = True
          OnClick = chkOptionsClick
        end
        object chkOptionsFilterPanel: TcxCheckBox
          Tag = 2
          Left = 17
          Top = 51
          Caption = #1055#1072#1085#1077#1083#1100' '#1092#1080#1083#1100#1090#1088#1072
          ParentFont = False
          Properties.ClearKey = 46
          Properties.ImmediatePost = True
          State = cbsChecked
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindow
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.HotTrack = False
          Style.TransparentBorder = False
          Style.IsFontAssigned = True
          StyleFocused.TextColor = clWindow
          TabOrder = 0
          Transparent = True
          OnClick = chkOptionsClick
        end
        object lcNavBarOptionsGroup_Root: TdxLayoutGroup
          AlignHorz = ahClient
          AlignVert = avClient
          LayoutLookAndFeel = dmResources.dxLayoutCxLookAndFeelNavy
          Hidden = True
          ShowBorder = False
          Index = -1
        end
        object liOptionsInfoCard: TdxLayoutItem
          Parent = lcNavBarOptionsGroup_Root
          CaptionOptions.Visible = False
          Control = chkOptionsInfoCard
          ControlOptions.OriginalHeight = 23
          ControlOptions.OriginalWidth = 121
          ControlOptions.ShowBorder = False
          Index = 2
        end
        object liOptionsFilterPanel: TdxLayoutItem
          Parent = lcNavBarOptionsGroup_Root
          CaptionOptions.Visible = False
          Control = chkOptionsFilterPanel
          ControlOptions.OriginalHeight = 23
          ControlOptions.OriginalWidth = 121
          ControlOptions.ShowBorder = False
          Index = 1
        end
        object liOptionsCaption: TdxLayoutLabeledItem
          Parent = lcNavBarOptionsGroup_Root
          CaptionOptions.Glyph.SourceDPI = 96
          CaptionOptions.Glyph.SourceHeight = 24
          CaptionOptions.Glyph.SourceWidth = 24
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
            6163653D227072657365727665223E2E5768697465262331333B262331303B20
            2020207B262331333B262331303B20202020202066696C6C3A23464646464646
            3B262331333B262331303B202020202020666F6E742D66616D696C793A266170
            6F733B64782D666F6E742D69636F6E732661706F733B3B262331333B26233130
            3B202020202020666F6E742D73697A653A333270783B262331333B262331303B
            202020207D262331333B262331303B20203C2F7374796C653E0D0A3C74657874
            20783D22302220793D2233322220636C6173733D225768697465223EEEAFBC3C
            2F746578743E0D0A3C2F7376673E0D0A}
          CaptionOptions.Text = #1086#1090#1086#1073#1088#1072#1078#1077#1085#1080#1077
          CaptionOptions.VisibleElements = [cveImage]
          Index = 0
        end
      end
    end
  end
  object splMain: TcxSplitter
    Left = 207
    Top = 0
    Width = 8
    Height = 786
  end
  object ActionList1: TActionList
    Left = 542
    Top = 630
    object acApplyFilter: TAction
      Caption = #1055#1088#1080#1084#1077#1085#1080#1090#1100
      Hint = #1055#1088#1080#1084#1077#1085#1080#1090#1100' '#1092#1080#1083#1100#1090#1088
      ImageIndex = 33
      OnExecute = acApplyFilterExecute
      OnUpdate = acApplyFilterUpdate
    end
    object acСlearFilter: TAction
      Caption = #1057#1073#1088#1086#1089#1080#1090#1100
      Hint = #1057#1073#1088#1086#1089#1080#1090#1100' '#1092#1080#1083#1100#1090#1088
      OnExecute = acСlearFilterExecute
      OnUpdate = acСlearFilterUpdate
    end
    object acAddPersonCard: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1082#1072#1088#1090#1086#1095#1082#1091
      OnExecute = acAddPersonCardExecute
      OnUpdate = acAddPersonCardUpdate
    end
    object acOpenPersonCard: TAction
      Caption = #1054#1090#1082#1088#1099#1090#1100
      OnExecute = acOpenPersonCardExecute
      OnUpdate = acOpenPersonCardUpdate
    end
    object acRemovePersonCard: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acRemovePersonCardExecute
      OnUpdate = acRemovePersonCardUpdate
    end
    object acAddContact: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      Hint = #1044#1086#1073#1072#1074#1080#1090#1100' '#1082#1086#1085#1090#1072#1082#1090#1085#1091#1102' '#1080#1085#1092#1086#1088#1084#1072#1094#1080#1102
      OnExecute = acAddContactExecute
      OnUpdate = acAddContactUpdate
    end
    object acOpenContactInfo: TAction
      Caption = #1054#1090#1082#1088#1099#1090#1100
      Hint = #1054#1090#1082#1088#1099#1090#1100'  '#1082#1086#1085#1090#1072#1082#1090#1085#1091#1102' '#1080#1085#1092#1086#1088#1084#1072#1094#1080#1102
      OnExecute = acOpenContactInfoExecute
      OnUpdate = acOpenContactInfoUpdate
    end
    object acRemoveContactInfo: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      Hint = #1059#1076#1072#1083#1080#1090#1100'  '#1082#1086#1085#1090#1072#1082#1090#1085#1091#1102' '#1080#1085#1092#1086#1088#1084#1072#1094#1080#1102
      OnExecute = acRemoveContactInfoExecute
      OnUpdate = acRemoveContactInfoUpdate
    end
  end
  object dsPersons: TDataSource
    Left = 879
    Top = 632
  end
  object dsContacts: TDataSource
    Left = 946
    Top = 633
  end
end
