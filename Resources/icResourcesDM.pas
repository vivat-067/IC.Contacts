unit icResourcesDM;

interface

uses
  System.SysUtils, System.Classes, System.ImageList, Vcl.ImgList, Vcl.Controls,
  cxImageList, cxGraphics, cxStyles, dxLayoutLookAndFeels, cxClasses, dxCore, dxSkinMetropolisDark,
  Generics.Defaults, Generics.Collections, cxContainer, cxEdit;


type
  TdmResources = class(TDataModule)
    ilButtons24: TcxImageList;
    ilNavBar24: TcxImageList;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    stEmplCaption: TcxStyle;
    stEmplContent: TcxStyle;
    dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList;
    dxLayoutStandardLookAndFeel1: TdxLayoutStandardLookAndFeel;
    dxLayoutCxLookAndFeel1: TdxLayoutCxLookAndFeel;
    dxLayoutCxLookAndFeelMetropolisDark: TdxLayoutCxLookAndFeel;
    dxLayoutCxLookAndFeelNavy: TdxLayoutCxLookAndFeel;
    cxEditStyleController1: TcxEditStyleController;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmResources: TdmResources;


implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TdmResources }


end.
