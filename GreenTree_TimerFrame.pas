unit GreenTree_TimerFrame;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, StdCtrls, EditBtn, Spin, Buttons;

type

  { TTimerFrame }

  TTimerFrame = class(TFrame)
    edDate: TDateEdit;
    edIn_S: TSpinEdit;
    edIn_D: TSpinEdit;
    edIn_H: TSpinEdit;
    edIn_M: TSpinEdit;
    edTime: TTimeEdit;
    imgListTimer: TImageList;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    lbTitle: TLabel;
    rbDateTime: TBitBtn;
    rbIn: TBitBtn;
    rbNow: TBitBtn;
  private

  public

  end;

implementation

{$R *.lfm}

end.

