function varargout = Vsum(varargin)
% PROJECT M-file for project.fig
%      PROJECT, by itself, creates a new PROJECT or raises the existing
%      singleton*.
%
%      H = PROJECT returns the handle to a new PROJECT or the handle to
%      the existing singleton*.
%
%      PROJECT('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PROJECT.M with the given input arguments.
%
%      PROJECT('Property','Value',...) creates a new PROJECT or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before project_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to project_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      
%      instance to run (singleton)".
%guide
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help project

% Last Modified by GUIDE v2.5 17-Feb-2018 02:09:04

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @project_OpeningFcn, ...
                   'gui_OutputFcn',  @project_OutputFcn, ...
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


% --- Executes just before project is made visible.
function project_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to project (see VARARGIN)

% Choose default command line output for project
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes project wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = project_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text1,'Visible','on');
set(handles.text10,'Visible','off');
global frames;
global namefile;
global val;
val=100;
[namefile,pathname]=uigetfile('*.*','Select image');
readerobj = VideoReader(strcat(pathname,namefile));
%readerobj = aviread(strcat(pathname,namefile));
%readerobj = mmreader(strcat(pathname,namefile));
%vidFrames = read(readerobj);
numFrames = get(readerobj, 'numberOfFrames')
if (val > numFrames )
    val=numFrames 
end
 
%vidFrames = read(readerobj,[2100 val+2100]);
%vidFrames = read(readerobj,[1900 val+1900]);
vidFrames = read(readerobj,[1 val]);
%for k = 1 : 25
for k = 1 : val
    frames(k).cdata = vidFrames(:,:,:,k);
    frames(k).colormap = [];
    disp(k);
end
subplot(1,1,1),
movie(frames, 1, readerobj.FrameRate);
%val=150;
ss=strcat('c:\Object\',namefile)
set(handles.text1,'Visible','on');
mkdir('c:\Object')
mkdir(ss)
disp(length(frames));
for i = 1:length(frames)
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
sss=strcat(ss,'\');
ss1=strcat(str,'.jpg');
ss2=strcat(sss,ss1);
imgh=frames(i).cdata;
img1=imresize(imgh,[256 455]);
imwrite(img1,ss2);
    
         %subplot(3,3,i), imagesc(frames{i}),title('GrayImage')
    %imagesc(frames{i});
    %axis image off
    %drawnow;
end;
%img11=ind2rgb(img1,map1);
%img11=img1;
%subplot(1,1,1), imshow(img1,map1),title('InputImage')

% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)

 global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss2=strcat('c:\Object\',namefile)
sss1=strcat(namefile,'_Optim')
sss1=strcat('c:\Object\',sss1)



for i = 1:25
    if(i <10)
    str = num2str(i);
    str=strcat('00',str);
    elseif (i<100)
    str = num2str(i);
    str=strcat('0',str) ;   
    else 
    str = num2str(i);
    end
 sssk=strcat(sss2,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  %subplot(1,1,1),imagesc(img2)
  subplot(5,5,i),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;

% --- Executes on button press in pushbutton11.
function pushbutton11_Callback(hObject, eventdata, handles)


global Rimg1;

% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
[namefile,pathname]=uigetfile('*.*','Select image');
[Rimg1] = imread(strcat(pathname,namefile));
subplot(1,1,1), imshow(Rimg1),title('ReferenceImage')
     
       
% --- Executes on button press in pushbutton12.
function pushbutton12_Callback(hObject, eventdata, handles)
global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1=strcat(namefile,'_Gra')
sss1=strcat('c:\Object\',sss1)
set(handles.text1,'Visible','on');
mkdir(sss1)

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;



function pushbutton13_Callback(hObject, eventdata, handles)

% hObject    handle to pushbutton13 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1=strcat(namefile,'_Pedg')
sss1=strcat('c:\Object\',sss1)
ss=strcat('c:\Object\',strcat(namefile,'_Gra'))
set(handles.text1,'Visible','on');
mkdir(sss1)

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end

sss=strcat(ss,'\')
ss1=strcat(str,'.jpg')
 ss2=strcat(sss,ss1)
 
 sssk=strcat(sss1,'\')
ssk1=strcat(str,'.jpg')
 ssk2=strcat(sssk,ssk1)
 

img1 = imread(ss2);  
B= img1(:,:,1);
H = adapthisteq(B);
%H=B;
   img55=img1(:,:,1)>50;
[m,n,z]=size(img55);
 for iii=1:m
  for ii=1:n
     if(img55(iii,ii,1)==0)
         H(iii,ii)=0;
     end
    
    end
  end
  


e1 = edge(H(:,:,1)>50,'canny');
 
 imwrite(e1,ssk2);
 
end;

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;

% --- Executes on button press in pushbutton14.
function pushbutton14_Callback(hObject, eventdata, handles)

global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','on');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1m=strcat(namefile,'_Pedg')
sss1m=strcat('c:\Object\',sss1m)
sss11=strcat(namefile,'_Pseg')
sss11=strcat('c:\Object\',sss11)
mkdir(sss11)

kk=1;
for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1m,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
 ssssk=strcat(sss11,'\');
 sssk1=strcat(str,'.jpg');
 sssk2=strcat(ssssk,sssk1);
 
 
img1 = imread(ssk2);
img2=img1(:,:,1)>50;

 C = bwconncomp(img2);
L = labelmatrix(C);
numPixels = cellfun(@numel,C.PixelIdxList);
  ma1=max(numPixels);
 ma2=min(numPixels);
   [m,n]=size(L);
 img41=numPixels<500;
 img42=numPixels<50;
%  img42=numPixels>50;
  img4=img41-img42;
  [m1,n1]=size(img41);
  img51=zeros(m,n);
% img6=zeros(m,n);
  for ii=1:n1
      if(img4(ii)==1)
         temp=(L==ii);
         glcms = graycomatrix(temp);
stats = graycoprops(glcms,'Contrast Correlation Energy Homogeneity');
Contrast = stats.Contrast;
Correlation = stats.Correlation;
Energy = stats.Energy;
Homogeneity=stats.Homogeneity;
Entropy=entropy(temp);
xx1=(Contrast+Correlation+Energy+Homogeneity+Entropy)/5;
c(i,ii,:)=[Contrast Correlation Energy Homogeneity Entropy xx1];
if(xx1>0.01)
        img51=img51+temp;
end
      end
  end
   se = strel('disk',1);  
   img51 = imdilate(img51,se); 
  imwrite(img51,sssk2);
  subplot(1,2,2),imshow(img51)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;
[m,n,z]=size(c);
 for i=1:m
        if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
        end
    ks=1;
      for ii=1:n
if(c(i,ii,5)>0)
    
 dat2(kk,1)=cellstr(str);   
 dat2(kk,2)=cellstr(num2str(ks));   
 dat2(kk,3)=cellstr(num2str(c(i,ii,1)));   
 dat2(kk,4)=cellstr(num2str(c(i,ii,2)));   
 dat2(kk,5)=cellstr(num2str(c(i,ii,3)));   
 dat2(kk,6)=cellstr(num2str(c(i,ii,4)));   
 dat2(kk,7)=cellstr(num2str(c(i,ii,5)));   
  kk=kk+1;
  ks=ks+1;
end
      end
 dat2(kk,1)=cellstr('------');   
 dat2(kk,2)=cellstr('------');  
 dat2(kk,3)=cellstr('------');  
 dat2(kk,4)=cellstr('------');
 dat2(kk,5)=cellstr('------');
 dat2(kk,6)=cellstr('------'); 
 dat2(kk,7)=cellstr('------');
 kk=kk+1;
 end
 
 
  set(handles.uitable2,'Data',dat2)
function pushbutton15_Callback(hObject, eventdata, handles)

global PRV;
  
global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','on');
set(handles.text10,'Visible','off');
sss1m=strcat(namefile,'_Pseg')
sss1m=strcat('c:\Object\',sss1m)
kk=1;
for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1m,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
  subplot(1,2,2),imshow(img1(:,:,1)>50),title('Proposed Segmentation'); 
  
%     se = strel('disk',3);  
%     img51 = imdilate(img1>50,se);
  img51 = edge(img1(:,:,1)>50,'canny');
    C = bwconncomp(img51(:,:,1));
 L = labelmatrix(C);
 numPixels = cellfun(@numel,C.PixelIdxList)
 numPixels1=find(numPixels>200);
 
 [m,n]=size(numPixels)
 [m1,n1]=size(numPixels1)
 dat2(kk,1)=cellstr(str);   
 dat2(kk,2)=cellstr(num2str(n));   
 dat2(kk,3)=cellstr(num2str(n1));   
 dat2(kk,4)=cellstr(num2str(norm(n-n1)));   
 
 PRV(kk,1)=n;
 PRV(kk,2)=n1;
 PRV(kk,3)=norm(n-n1);
 kk=kk+1;
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;




 set(handles.uitable5,'Data',dat2)
function pushbutton16_Callback(hObject, eventdata, handles)

% --- Executes on button press in pushbutton17.
function pushbutton17_Callback(hObject, eventdata, handles)
close();
% hObject    handle to pushbutton17 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in pushbutton20.
function pushbutton20_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton20 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1=strcat(namefile,'_WF')
sss1=strcat('c:\Object\',sss1)
ss=strcat('c:\Object\',strcat(namefile,'_back'))
set(handles.text1,'Visible','on');
mkdir(sss1)
sss=strcat(ss,'\')
%ss1=strcat(sss,'001.jpg');
ss1='001.jpg';
 ss2=strcat(sss,ss1)
img1 = imread(ss1);
img3 = imadjust(img1,stretchlim(img1),[0,1]);    
 %h = fspecial('gaussian', [3,3], 0.8);
 h = fspecial('unsharp');
 img44=imfilter(img3,h);
 
  img441=imresize(img44,[256 455]);
for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end

sss=strcat(ss,'\')
ss1=strcat(str,'.jpg')
 ss2=strcat(sss,ss1)
 
 sssk=strcat(sss1,'\')
ssk1=strcat(str,'.jpg')
 ssk2=strcat(sssk,ssk1)
 
img1 = imread(ss2);
 wf=wiener2(img1(:,:,1));
 
%  
%  
%  %h = fspecial('gaussian', [3,3], 0.8);
%  H = fspecial('unsharp');
% img4= imfilter(img3,H,'replicate');
% 
% if(i ==1)
%     img52=img4;
% end
% img51=img4;
%   %img5=img52-img51;
%   img5=img51-img52;
%   img6=img5+(img52-img51);
%    se = strel('disk',3);  
%    img7 = imdilate(img6,se); 
%    
%     img7(1:50,:,:)=0;
%     img7(:,1:85,:)=0;
%    
%    
%   C = bwconncomp(img7(:,:,1)>150);
% L = labelmatrix(C);
% numPixels = cellfun(@numel,C.PixelIdxList);
%   ma1=max(numPixels);
%  ma2=min(numPixels);
%    [m,n]=size(L);
%  img41=numPixels>150;
%  [m1,n1]=size(img41);
%  img51=zeros(m,n);
% img6=zeros(m,n);
%   for ii=1:n1
%       if(img41(ii)==1)
%          temp=(L==ii);
%         img51=img51+temp;
%       end
%   end
%    se = strel('disk',20);  
%    img51 = imdilate(img51,se);
%    
%    img55=img1;
% [m,n,z]=size(img55);
%  for iii=1:m
%   for ii=1:n
%      if(img51(iii,ii,1)==0)
%          img55(iii,ii,:)=0;
%      end
%     
%     end
%   end
%   
   
   
 imwrite(wf,ssk2);
 
end;

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;


% --- Executes on button press in pushbutton21.
function pushbutton21_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton21 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1m=strcat(namefile,'_DMorph')
sss1m=strcat('c:\Object\',sss1m)
for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1m,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;
% --- Executes on button press in pushbutton22.
function pushbutton22_Callback(hObject, eventdata, handles)

global DirectV;
  
global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','on');
set(handles.text10,'Visible','off');
sss1m=strcat(namefile,'_DMorph')
sss1m=strcat('c:\Object\',sss1m)
kk=1;
for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1m,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
  subplot(1,2,2),imshow(img1(:,:,1)>50),title('DirectSegmentation'); 
  
    se = strel('disk',5);  
    img51 = imdilate(img1>50,se);
  
    C = bwconncomp(img51(:,:,1));
 L = labelmatrix(C);
 numPixels = cellfun(@numel,C.PixelIdxList)
 numPixels1=find(numPixels>400);
 
 [m,n]=size(numPixels)
 [m1,n1]=size(numPixels1)
 dat2(kk,1)=cellstr(str);   
 dat2(kk,2)=cellstr(num2str(n));   
 dat2(kk,3)=cellstr(num2str(n1));   
 dat2(kk,4)=cellstr(num2str(norm(n-n1)));   
 
 DirectV(kk,1)=n;
 DirectV(kk,2)=n1;
 DirectV(kk,3)=norm(n-n1);
 kk=kk+1;
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;




 set(handles.uitable5,'Data',dat2)
% --- Executes on button press in pushbutton23.
function pushbutton23_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton23 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1=strcat(namefile,'_GLC')
sss1=strcat('c:\Object\',sss1)
ss=strcat('c:\Object\',strcat(namefile,'_back'))
set(handles.text1,'Visible','on');
mkdir(sss1)

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end

sss=strcat(ss,'\')
ss1=strcat(str,'.jpg')
 ss2=strcat(sss,ss1)
 
 sssk=strcat(sss1,'\')
ssk1=strcat(str,'.jpg')
 ssk2=strcat(sssk,ssk1)
 
img1 = imread(ss2);  
B= img1(:,:,1);
H = adapthisteq(B);
   img55=img1(:,:,1)>50;
[m,n,z]=size(img55);
 for iii=1:m
  for ii=1:n
     if(img55(iii,ii,1)==0)
         H(iii,ii)=0;
     end
    
    end
  end
  
 
 imwrite(H,ssk2);
 
end;

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;


% --- Executes on button press in pushbutton24.
function pushbutton24_Callback(hObject, eventdata, handles)
 global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1=strcat(namefile,'_edg')
sss1=strcat('c:\Object\',sss1)
ss=strcat('c:\Object\',strcat(namefile,'_GLC'))
set(handles.text1,'Visible','on');
mkdir(sss1)

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end

sss=strcat(ss,'\')
ss1=strcat(str,'.jpg')
 ss2=strcat(sss,ss1)
 
 sssk=strcat(sss1,'\')
ssk1=strcat(str,'.jpg')
 ssk2=strcat(sssk,ssk1)
 
img1 = imread(ss2);  
e1 = edge(img1(:,:,1)>50,'canny');
 
 imwrite(e1,ssk2);
 
end;

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;

% --- Executes on button press in pushbutton25.
function pushbutton25_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global GraV;
global GLV;
global DirectV; 


global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','on');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');

[m,n,z]=size(DirectV)
kk=1;
for i=1:m
     if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 dat2(kk,1)=cellstr(str);   
 dat2(kk,2)=cellstr(num2str(DirectV(i,2)));   
  dat2(kk,3)=cellstr(num2str(GraV(i,2)));  
   dat2(kk,4)=cellstr(num2str(GLV(i,2)));  
   
 kk=kk+1;
end

 set(handles.uitable1,'Data',dat2)


% --- Executes on button press in pushbutton26.
function pushbutton26_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton26 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% --- Executes on button press in pushbutton27.
function pushbutton27_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton27 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% --- Executes on button press in pushbutton28.
function pushbutton28_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



% --- Executes during object creation, after setting all properties.
function figure1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to figure1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called


% --- Executes on button press in pushbutton29.
function pushbutton29_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1=strcat(namefile,'_Gra')
sss1=strcat('c:\Object\',sss1)
ss=strcat('c:\Object\',strcat(namefile,'_back'))
set(handles.text1,'Visible','on');
mkdir(sss1)

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end

sss=strcat(ss,'\')
ss1=strcat(str,'.jpg')
 ss2=strcat(sss,ss1)
 
 sssk=strcat(sss1,'\')
ssk1=strcat(str,'.jpg')
 ssk2=strcat(sssk,ssk1)
 
img1 = imread(ss2);  
B= img1(:,:,1);
 C=double(B);
 for i=1:size(C,1)-2
     for j=1:size(C,2)-2
         %Sobel mask for x-direction:
         Gx=((2*C(i+2,j+1)+C(i+2,j)+C(i+2,j+2))-(2*C(i,j+1)+C(i,j)+C(i,j+2)));
         %Sobel mask for y-direction:
         Gy=((2*C(i+1,j+2)+C(i,j+2)+C(i+2,j+2))-(2*C(i+1,j)+C(i,j)+C(i+2,j)));
         %The gradient of the image
         %B(i,j)=abs(Gx)+abs(Gy);
        B(i,j)=sqrt(Gx.^2+Gy.^2);
      
     end
     
 end
 
   img55=img1(:,:,1)>50;
[m,n,z]=size(img55);
 for iii=1:m
  for ii=1:n
     if(img55(iii,ii,1)==0)
         B(iii,ii)=0;
     end
    
    end
  end
  
 
 imwrite(B,ssk2);
 
end;

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;



 
% --- Executes during object creation, after setting all properties.
function pushbutton22_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pushbutton22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called


% --- Executes on button press in pushbutton30.
function pushbutton30_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1=strcat(namefile,'_GSUB')
sss1=strcat('c:\Object\',sss1)
sss1m=strcat(namefile,'_GMorph')
sss1m=strcat('c:\Object\',sss1m)
ss=strcat('c:\Object\',strcat(namefile,'_Gra'))
set(handles.text1,'Visible','on');
mkdir(sss1)
mkdir(sss1m)
sss=strcat(ss,'\')
%ss1=strcat(sss,'001.jpg');
ss1='001.jpg';
 ss2=strcat(sss,ss1)
img1 = imread(ss1);
    
%  sssk=strcat(sss1,'\')
%  ssk2=strcat(sssk,'001.jpg')
%  
%  imwrite(img1>200,ssk2);
%  
 
 for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end

    
       if((i-3) <10)
    str1 = num2str((i-3))
    str1=strcat('00',str1)
    elseif ((i-3)<100)
    str1 = num2str((i-3))
    str1=strcat('0',str1)    
    else 
    str1 = num2str((i-3))
       end
    
       
    
sss=strcat(ss,'\')
ss1=strcat(str,'.jpg')
 ss2=strcat(sss,ss1)
 
 sss11=strcat(ss,'\')
ss111=strcat(str1,'.jpg')
 ss21=strcat(sss11,ss111)
 
 
 sssk=strcat(sss1,'\')
ssk1=strcat(str,'.jpg')
 ssk2=strcat(sssk,ssk1)
 
 sssk3=strcat(sss1m,'\')
ssk13=strcat(str,'.jpg')
 ssk3=strcat(sssk3,ssk13)
 
 img2 = imread(ss2)>50;
  img21 = imread(ss21)>50;
  %img21 = img1(:,:,1)>50;
%   img55=img1;
% [m,n,z]=size(img55);
%  for iii=1:m
%   for ii=1:n
%      if(img2(iii,ii,1)<50)
%          img55(iii,ii,:)=0;
%      end
%     
%     end
%   end
  
 
%  wf=wiener2(img2(:,:,1))>150; 
%  wf1=wiener2(img21(:,:,1))>150;
 
  %img5=img52-img51;
   img5=(img21 -img2)>0;
%     img52=(wf1-wf)>0;
%     img5=(img51+img52)>0;
% %   
  C = bwconncomp(img5);
L = labelmatrix(C);
numPixels = cellfun(@numel,C.PixelIdxList);
  ma1=max(numPixels);
 ma2=min(numPixels);
   [m,n]=size(L);
 img41=numPixels>250;
 img42=numPixels>50;
 img4=img42-img41;
 [m1,n1]=size(img41);
 img51=zeros(m,n);
img6=zeros(m,n);
  for ii=1:n1
      if(img4(ii)==1)
         temp=(L==ii);
        img51=img51+temp;
      end
  end
%    se = strel('disk',3);  
%    img51 = imerode(img51,se);
   
   img55=img1;
[m,n,z]=size(img55);
 for iii=1:m
  for ii=1:n
     if(img51(iii,ii,1)==0)
         img55(iii,ii,:)=0;
     end
    
    end
  end
  
   
   
 imwrite(img5,ssk2);
 imwrite(img55,ssk3);
end;

for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;


% --- Executes on button press in pushbutton31.
function pushbutton31_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton31 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','on');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1m=strcat(namefile,'_edg')
sss1m=strcat('c:\Object\',sss1m)
sss11=strcat(namefile,'_Gseg')
sss11=strcat('c:\Object\',sss11)
mkdir(sss11)

kk=1;
for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1m,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
 ssssk=strcat(sss11,'\');
 sssk1=strcat(str,'.jpg');
 sssk2=strcat(ssssk,sssk1);
 
 
img1 = imread(ssk2);
img2=img1(:,:,1)>50;

 C = bwconncomp(img2);
L = labelmatrix(C);
numPixels = cellfun(@numel,C.PixelIdxList);
  ma1=max(numPixels);
 ma2=min(numPixels);
   [m,n]=size(L);
 img41=numPixels>50;
%  img42=numPixels>50;
%  img4=img42-img41;
  [m1,n1]=size(img41);
  img51=zeros(m,n);
% img6=zeros(m,n);
  for ii=1:n1
      if(img41(ii)==1)
         temp=(L==ii);
         glcms = graycomatrix(temp);
stats = graycoprops(glcms,'Contrast Correlation Energy Homogeneity');
Contrast = stats.Contrast;
Correlation = stats.Correlation;
Energy = stats.Energy;
Homogeneity=stats.Homogeneity;
Entropy=entropy(temp);
xx1=(Contrast+Correlation+Energy+Homogeneity+Entropy)/5;
c(i,ii,:)=[Contrast Correlation Energy Homogeneity Entropy xx1];
if(xx1>0.5)
        img51=img51+temp;
end
      end
  end
  imwrite(img51,sssk2);
  subplot(1,2,2),imshow(img51)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;
[m,n,z]=size(c);
 for i=1:m
        if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
        end
    ks=1;
      for ii=1:n
if(c(i,ii,5)>0)
    
 dat2(kk,1)=cellstr(str);   
 dat2(kk,2)=cellstr(num2str(ks));   
 dat2(kk,3)=cellstr(num2str(c(i,ii,1)));   
 dat2(kk,4)=cellstr(num2str(c(i,ii,2)));   
 dat2(kk,5)=cellstr(num2str(c(i,ii,3)));   
 dat2(kk,6)=cellstr(num2str(c(i,ii,4)));   
 dat2(kk,7)=cellstr(num2str(c(i,ii,5)));   
  kk=kk+1;
  ks=ks+1;
end
      end
 dat2(kk,1)=cellstr('------');   
 dat2(kk,2)=cellstr('------');  
 dat2(kk,3)=cellstr('------');  
 dat2(kk,4)=cellstr('------');
 dat2(kk,5)=cellstr('------');
 dat2(kk,6)=cellstr('------'); 
 dat2(kk,7)=cellstr('------');
 kk=kk+1;
 end
 
 
  set(handles.uitable2,'Data',dat2)
% disp(size(c));
% --- Executes on button press in pushbutton32.
function pushbutton32_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton32 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in pushbutton33.
function pushbutton33_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton33 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes during object creation, after setting all properties.
function pushbutton20_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pushbutton20 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called


% --- Executes on button press in pushbutton34.
function pushbutton34_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton34 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in pushbutton35.
function pushbutton35_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton35 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');

global frames;
global namefile;
global val;
sss1=strcat(namefile,'_back')
sss1=strcat('c:\Object\',sss1)
ss=strcat('c:\Object\',namefile)
set(handles.text1,'Visible','on');
mkdir(sss1)
sss=strcat(ss,'\')
%ss1=strcat(sss,'001.jpg');
ss1='001.jpg';
 ss2=strcat(sss,ss1)
img1 = imread(ss1);
 img3 = imadjust(img1,stretchlim(img1),[0,1]);    
 %h = fspecial('gaussian', [3,3], 0.8);
  h = fspecial('unsharp');
 img44=imfilter(img3,h);
 
  img441=imresize(img44,[256 455]);
for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end

sss=strcat(ss,'\')
ss1=strcat(str,'.jpg')
 ss2=strcat(sss,ss1)
 
 sssk=strcat(sss1,'\')
ssk1=strcat(str,'.jpg')
 ssk2=strcat(sssk,ssk1)
 
img1 = imread(ss2);
%img1=imresize(img1,[256 455]);
 img3 = imadjust(img1,stretchlim(img1),[0,1]);    
 %h = fspecial('gaussian', [3,3], 0.8);
 H = fspecial('unsharp');
img4= imfilter(img3,H,'replicate');

if(i ==1)
    img52=img4;
end
img51=img4;
  %img5=img52-img51;
  img5=img51-img52;
  img6=img5+(img52-img51);
   se = strel('disk',3);  
   img7 = imdilate(img6,se); 
   
    img7(1:50,:,:)=0;
    img7(:,1:85,:)=0;
   
   
  C = bwconncomp(img7(:,:,1)>150);
L = labelmatrix(C);
numPixels = cellfun(@numel,C.PixelIdxList);
  ma1=max(numPixels);
 ma2=min(numPixels);
   [m,n]=size(L);
 img41=numPixels>150;
 [m1,n1]=size(img41);
 img51=zeros(m,n);
img6=zeros(m,n);
  for ii=1:n1
      if(img41(ii)==1)
         temp=(L==ii);
        img51=img51+temp;
      end
  end
   se = strel('disk',20);  
   img51 = imdilate(img51,se);
   
   img55=img1;
[m,n,z]=size(img55);
 for iii=1:m
  for ii=1:n
     if(img51(iii,ii,1)==0)
         img55(iii,ii,:)=0;
     end
    
    end
  end
  
   
   
 imwrite(img55,ssk2);
 
end;

for i = 1:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;

% --- Executes on button press in pushbutton36.
function pushbutton36_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton36 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1m=strcat(namefile,'_GMorph')
sss1m=strcat('c:\Object\',sss1m)
for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1m,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;
% --- Executes on button press in pushbutton37.
function pushbutton37_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton37 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


global GraV;
  
global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','on');
set(handles.text10,'Visible','off');
sss1m=strcat(namefile,'_GMorph')
sss1m=strcat('c:\Object\',sss1m)
kk=1;
for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1m,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
  subplot(1,2,2),imshow(img1(:,:,1)>50),title('GradientBasedSegmentation'); 
  
    se = strel('disk',5);  
    img51 = imdilate(img1>50,se);
  
    C = bwconncomp(img51(:,:,1));
 L = labelmatrix(C);
 numPixels = cellfun(@numel,C.PixelIdxList)
 numPixels1=find(numPixels>400);
 
 [m,n]=size(numPixels)
 [m1,n1]=size(numPixels1)
 dat2(kk,1)=cellstr(str);   
 dat2(kk,2)=cellstr(num2str(n));   
 dat2(kk,3)=cellstr(num2str(n1));   
 dat2(kk,4)=cellstr(num2str(norm(n-n1)));   
 
 GraV(kk,1)=n;
 GraV(kk,2)=n1;
 GraV(kk,3)=norm(n-n1);
 kk=kk+1;
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;



% --- Executes on button press in pushbutton38.
function pushbutton38_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton38 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

global GLV;
  
global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','on');
set(handles.text10,'Visible','off');
sss1m=strcat(namefile,'_Gseg')
sss1m=strcat('c:\Object\',sss1m)
kk=1;
for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1m,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
  subplot(1,2,2),imshow(img1(:,:,1)>50),title('GLCM Based Segmentation'); 
  
    se = strel('disk',3);  
    img51 = imdilate(img1>50,se);
  
    C = bwconncomp(img51(:,:,1));
 L = labelmatrix(C);
 numPixels = cellfun(@numel,C.PixelIdxList)
 numPixels1=find(numPixels>500);
 
 [m,n]=size(numPixels)
 [m1,n1]=size(numPixels1)
 dat2(kk,1)=cellstr(str);   
 dat2(kk,2)=cellstr(num2str(n));   
 dat2(kk,3)=cellstr(num2str(n1));   
 dat2(kk,4)=cellstr(num2str(norm(n-n1)));   
 
 GLV(kk,1)=n;
 GLV(kk,2)=n1;
 GLV(kk,3)=norm(n-n1);
 kk=kk+1;
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;




 set(handles.uitable5,'Data',dat2)

% --- Executes on button press in pushbutton39.
function pushbutton39_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton39 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in pushbutton41.
function pushbutton41_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton41 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','off');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');
sss1=strcat(namefile,'_NSUB')
sss1=strcat('c:\Object\',sss1)
sss1m=strcat(namefile,'_DMorph')
sss1m=strcat('c:\Object\',sss1m)
ss=strcat('c:\Object\',strcat(namefile,'_WF'))
set(handles.text1,'Visible','on');
mkdir(sss1)
mkdir(sss1m)
sss=strcat(ss,'\')
%ss1=strcat(sss,'001.jpg');
ss1='001.jpg';
 ss2=strcat(sss,ss1)
img1 = imread(ss1);
    
%  sssk=strcat(sss1,'\')
%  ssk2=strcat(sssk,'001.jpg')
%  
%  imwrite(img1>200,ssk2);
%  
 
 for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end

    
       if((i-3) <10)
    str1 = num2str((i-3))
    str1=strcat('00',str1)
    elseif ((i-3)<100)
    str1 = num2str((i-3))
    str1=strcat('0',str1)    
    else 
    str1 = num2str((i-3))
       end
    
       
    
sss=strcat(ss,'\')
ss1=strcat(str,'.jpg')
 ss2=strcat(sss,ss1)
 
 sss11=strcat(ss,'\')
ss111=strcat(str1,'.jpg')
 ss21=strcat(sss11,ss111)
 
 
 sssk=strcat(sss1,'\')
ssk1=strcat(str,'.jpg')
 ssk2=strcat(sssk,ssk1)
 
 sssk3=strcat(sss1m,'\')
ssk13=strcat(str,'.jpg')
 ssk3=strcat(sssk3,ssk13)
 
 img2 = imread(ss2);
  img21 = imread(ss21);
 
%   img55=img1;
% [m,n,z]=size(img55);
%  for iii=1:m
%   for ii=1:n
%      if(img2(iii,ii,1)<50)
%          img55(iii,ii,:)=0;
%      end
%     
%     end
%   end
  
 
 wf=wiener2(img2(:,:,1))>150; 
 wf1=wiener2(img21(:,:,1))>150;
 
  %img5=img52-img51;
   img5=(wf-wf1)>0;
%     img52=(wf1-wf)>0;
%     img5=(img51+img52)>0;
% %   
  C = bwconncomp(img5);
L = labelmatrix(C);
numPixels = cellfun(@numel,C.PixelIdxList);
  ma1=max(numPixels);
 ma2=min(numPixels);
   [m,n]=size(L);
 img41=numPixels>250;
 img42=numPixels>50;
 img4=img42-img41;
 [m1,n1]=size(img41);
 img51=zeros(m,n);
img6=zeros(m,n);
  for ii=1:n1
      if(img4(ii)==1)
         temp=(L==ii);
        img51=img51+temp;
      end
  end
%    se = strel('disk',3);  
%    img51 = imerode(img51,se);
   
   img55=img1;
[m,n,z]=size(img55);
 for iii=1:m
  for ii=1:n
     if(img51(iii,ii,1)==0)
         img55(iii,ii,:)=0;
     end
    
    end
  end
  
   
   
 imwrite(img5,ssk2);
 imwrite(img55,ssk3);
end;

for i = 4:val
    if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 sssk=strcat(sss1,'\');
 ssk1=strcat(str,'.jpg');
 ssk2=strcat(sssk,ssk1);
 
img1 = imread(ssk2);
  subplot(1,1,1),imshow(img1)
     % imagesc(fg2{i});
    axis image off
   drawnow;
end;


% --- Executes on button press in pushbutton42.
function pushbutton42_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton42 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global GraV;
global GLV;
global DirectV; 
global PRV;

global frames;
global namefile;
global val;
set(handles.uitable1,'Visible','on');
set(handles.uitable2,'Visible','off');
set(handles.uitable3,'Visible','off');
set(handles.uitable4,'Visible','off');
set(handles.uitable5,'Visible','off');
set(handles.text10,'Visible','off');

[m,n,z]=size(DirectV)
kk=1;
for i=1:m
     if(i <10)
    str = num2str(i)
    str=strcat('00',str)
    elseif (i<100)
    str = num2str(i)
    str=strcat('0',str)    
    else 
    str = num2str(i)
    end
 dat2(kk,1)=cellstr(str);   
 dat2(kk,2)=cellstr(num2str(DirectV(i,2)));   
  dat2(kk,3)=cellstr(num2str(GraV(i,2)));  
   dat2(kk,4)=cellstr(num2str(GLV(i,2)));  
   dat2(kk,5)=cellstr(num2str(PRV(i,2)));  
 kk=kk+1;
end

 set(handles.uitable1,'Data',dat2)
