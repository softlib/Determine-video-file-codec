object Form4: TForm4
  Left = 0
  Top = 0
  Caption = #26816#27979#35270#39057#25991#20214#32534#35299#30721#22120#65288'win64)'
  ClientHeight = 457
  ClientWidth = 823
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  DesignSize = (
    823
    457)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 24
    Width = 180
    Height = 16
    Caption = #24453#26816#27979#35270#39057#25991#20214#25152#22312#20301#32622#65306
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object edtVideoFilesPath: TEdit
    Left = 24
    Top = 43
    Width = 769
    Height = 24
    Color = 15267831
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object Button1: TButton
    Left = 680
    Top = 81
    Width = 105
    Height = 32
    Caption = #24320#22987#26816#27979
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = Button1Click
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 152
    Width = 777
    Height = 289
    Anchors = [akLeft, akTop, akRight, akBottom]
    Caption = #35270#39057#32534#35299#30721#19981#26159'AAC'#31867#22411#30340#25991#20214#65306
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Memo1: TMemo
      AlignWithMargins = True
      Left = 5
      Top = 21
      Width = 767
      Height = 263
      Align = alClient
      Color = 14544614
      Lines.Strings = (
        'Memo1')
      ScrollBars = ssBoth
      TabOrder = 0
    end
  end
end
