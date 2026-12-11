unit GreenTree_TimerForm;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls,
  EditBtn, Spin, Buttons, GreenTree_TimerFrame;

type

  { TGTree_TimerForm }

  TGTree_TimerForm = class(TForm)
    btCancel: TBitBtn;
    cbForce: TCheckBox;
    Panel1: TPanel;
    timeFrame: TTimerFrame;
    procedure rbDateTimeClick(Sender: TObject);
    procedure rbInClick(Sender: TObject);
    procedure rbNowClick(Sender: TObject);

  private
    ResSeconds: QWord;

  public
    class function Execute(const ACaption, ATitle:String; const AForceVisible: Boolean; var ASeconds: QWord; out AForce: Boolean): Boolean;
  end;

var
  GTree_TimerForm: TGTree_TimerForm = nil;

implementation

{$R *.lfm}

uses DateUtils;

{ TGTree_TimerForm }

procedure TGTree_TimerForm.rbDateTimeClick(Sender: TObject);
begin
  ResSeconds:= SecondsBetween(Now, timeFrame.edDate.Date+timeFrame.edTime.Time)
end;

procedure TGTree_TimerForm.rbInClick(Sender: TObject);
begin
  ResSeconds:= timeFrame.edIn_D.Value*86400+  //days
               timeFrame.edIn_M.Value*60+     //minutes
               timeFrame.edIn_H.Value*3600+   //hours
               timeFrame.edIn_S.Value;        //seconds
end;

procedure TGTree_TimerForm.rbNowClick(Sender: TObject);
begin
  ResSeconds:= 0;
end;

class function TGTree_TimerForm.Execute(const ACaption, ATitle: String; const AForceVisible: Boolean;
                                        var ASeconds: QWord; out AForce: Boolean): Boolean;
var
   TotalSeconds: QWord;

begin
  Result:= False;
  try
     if (GTree_TimerForm = nil)
     then GTree_TimerForm:= TGTree_TimerForm.Create(nil);

     if (GTree_TimerForm <> nil) then
     with GTree_TimerForm do
     try
        Caption:='Timer '+ACaption;
        cbForce.Visible:= AForceVisible;

        timeFrame.lbTitle.Caption:= ATitle;
        timeFrame.edDate.Date:= Now;
        timeFrame.edTime.Time:= 0;

        TotalSeconds:= ASeconds;
        timeFrame.edIn_D.Value:= TotalSeconds div 86400;
        TotalSeconds:= TotalSeconds mod 86400;
        timeFrame.edIn_H.Value:= TotalSeconds div 3600;
        TotalSeconds:= TotalSeconds mod 3600;
        timeFrame.edIn_M.Value:= TotalSeconds div 60;
        timeFrame.edIn_S.Value:= TotalSeconds mod 60;

        Result:= (ShowModal = mrOK);

        if Result then
        begin
          AForce:= cbForce.Checked;
          ASeconds:= ResSeconds;
        end;

     finally
     end;

  finally
    GTree_TimerForm.Free; GTree_TimerForm:= nil;
  end;
end;

end.

