object DrawingForm: TDrawingForm
  Left = 0
  Top = 0
  Caption = 'Shape Drawing'
  OnDestroy = FormDestroy
  OnPaint = FormPaint
  ClientHeight = 500
  ClientWidth = 600
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object BorderLabel: TLabel
    Left = 517
    Top = 8
    Width = 75
    Height = 16
    Caption = #1058#1080#1087' '#1075#1088#1072#1085#1080#1094#1099
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object SquareButton: TButton
    Left = 517
    Top = 383
    Width = 75
    Height = 25
    Caption = 'Square'
    TabOrder = 0
    OnClick = SquareButtonClick
  end
  object GrowButton: TButton
    Left = 557
    Top = 448
    Width = 35
    Height = 25
    Caption = '+'
    TabOrder = 1
    OnClick = GrowButtonClick
  end
  object CircleButton: TButton
    Left = 517
    Top = 344
    Width = 75
    Height = 25
    Caption = 'Circle'
    TabOrder = 2
    OnClick = CircleButtonClick
  end
  object ShrinkButton: TButton
    Left = 517
    Top = 448
    Width = 35
    Height = 25
    Caption = '-'
    TabOrder = 3
    OnClick = ShrinkButtonClick
  end
  object EllipseButton: TButton
    Left = 517
    Top = 304
    Width = 75
    Height = 25
    Caption = 'Ellipse'
    TabOrder = 4
    OnClick = EllipseButtonClick
  end
  object BorderStyleComboBox: TComboBox
    Style = csDropDownList
    OnChange = BorderStyleChange
    Left = 517
    Top = 32
    Width = 75
    Height = 21
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 5
    Items.Strings = (
      #1057#1087#1083#1086#1096#1085#1072#1103
      #1055#1091#1085#1082#1090#1080#1088#1072#1103
      #1041#1077#1079' '#1083#1080#1085#1080#1080)
  end
end
