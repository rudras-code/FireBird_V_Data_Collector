function varargout = SRdatacollector(varargin)
% SRDATACOLLECTOR MATLAB code for SRdatacollector.fig
%      SRDATACOLLECTOR, by itself, creates a new SRDATACOLLECTOR or raises the existing
%      singleton*.
%
%      H = SRDATACOLLECTOR returns the handle to a new SRDATACOLLECTOR or the handle to
%      the existing singleton*.
%
%      SRDATACOLLECTOR('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in SRDATACOLLECTOR.M with the given input arguments.
%
%      SRDATACOLLECTOR('Property','Value',...) creates a new SRDATACOLLECTOR or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before SRdatacollector_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to SRdatacollector_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help SRdatacollector

% Last Modified by GUIDE v2.5 28-Sep-2014 21:43:31

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
    'gui_Singleton',  gui_Singleton, ...
    'gui_OpeningFcn', @SRdatacollector_OpeningFcn, ...
    'gui_OutputFcn',  @SRdatacollector_OutputFcn, ...
    'gui_LayoutFcn',  [] , ...
    'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before SRdatacollector is made visible.
function SRdatacollector_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to SRdatacollector (see VARARGIN)

% Choose default command line output for SRdatacollector
handles.output = hObject;
handles.S=0;
handles.GCount=0;
% Update handles structure
guidata(hObject, handles);

% UIWAIT makes SRdatacollector wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = SRdatacollector_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on selection change in listbox1.
function listbox1_Callback(hObject, eventdata, handles)
% hObject    handle to listbox1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns listbox1 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from listbox1
drawnow
A=get(handles.listbox1,'Value');

handles.S=A;
guidata(hObject,handles)


% --- Executes during object creation, after setting all properties.
function listbox1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to listbox1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: listbox controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in ONOFF.
function ONOFF_Callback(hObject, eventdata, handles)
% hObject    handle to ONOFF (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of ONOFF
Tstate=get(hObject,'Value');
if Tstate==1
    if handles.GCount==0
        listbox1_Callback(hObject, eventdata, handles)
        handles = guidata(hObject);
        A=handles.S
        Port=strcat('COM',num2str(A))
        s=serial(Port,'BaudRate',9600);
        set(handles.report,'String',strcat('Thank you for selecting ',' : ',Port));
        Flg=1;
        fopen(s)
        count=0;
        handles.GCount=handles.GCount+1;
        guidata(hObject, handles);
        
    else
       
        set(handles.report,'String','Restart it. For better result restart Matlab');
        Flg=0;
    end
    
else
    Flg=0;
end
% drawnow

while( Flg==1)
    
    listbox1_Callback(hObject, eventdata, handles)
    A=handles.S;
    handles = guidata(hObject);
    if A==handles.S
        set(handles.report,'String',strcat('Thank you for selecting ',' : ',' ',Port));
    else
        
        set(handles.report,'String','Danger!! donot play. you are excused');
    end
    
    SR=str2num( fgets(s));
    L=length(SR);
    if L==1
        
        if isempty(SR)==0
            K(count+1,:)=SR
        else
            K(count+1,:)=0
        end
    else
        
        if L>1
            SR=SR(L);
            
            
            K(count+1,:)=SR
        else
            K(count+1,:)=0
        end
        
    end
    
    set(handles.result,'String',num2str(K(count+1)));
    count=count+1;
    drawnow
    Tstate=get(hObject,'Value');
    if (Tstate==0)
        fclose(s)
        set(handles.report,'String','please Load Test.mat for data');
        save('Test.mat','K');
        break
    end
end
