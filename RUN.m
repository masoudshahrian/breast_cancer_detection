% clc;
clear;
% close all;

%% Problem Definition
%  img1= (imread('im0016j.jpg'));
%  img1=imread('im0005.jpg');

%  img1=imread('breast-cancer-mri-general.jpg');
%  img1=imread('C:\Users\dell\Desktop\imageseg\im0016.net.jpg');
%  f1=('C:\Users\dell\Desktop\imageseg\12_g.jpg');
%  img1=imread('C:\Users\dell\Desktop\imageseg\12_g.jpg');
%  img1= (imread('12_g.jpg'));
% % % yellowlily-segmented.png
%   img1=imread('23.jpg');

   img1=imread('im0016.jpg');
% img1 = imread('yellowlily.jpg');
% img2=imread('im0016-msf-vessels.jpg');
% img1= (imread('yellowlily.jpg'));
% img1=imsharpen(img2 );
% A = imread(‘Penguins_grey.jpg’);
% BE=grayslice(img2,128);
% img2=imshow(B,gray(8))
% img1=imsharpen(img2,'Radius',4,'Amount',2);
% img1=imsharpen(img2,'Radius',4,'Amount',2);
% figure,imshow(b)




imshow(img1); 
% % img1= (imread('25.jpg'));
% img1= (imread('breast-cancer-mri-general.jpg'));



img= double(img1);
img=imresize(imresize(img,1/4),4);
[s1,s2,s3]=size(img);
Rplane = img(:,:,1);
Gplane = img(:,:,2);
Bplane = img(:,:,3);
X1 = (Rplane-min(Rplane(:)))/(max(Rplane(:))-min(Rplane(:))); 
X2 = (Gplane-min(Gplane(:)))/(max(Gplane(:))-min(Gplane(:))); 
X3 = (Bplane-min(Bplane(:)))/(max(Bplane(:))-min(Bplane(:)));  
% taking R-plane, B-plane, G-plane values as features
X = [X1(:) X2(:) X3(:)];
k = 10; % no. of clusters
CostFunction=@(m) ClusteringCost2(m, X);     % Cost Function m = [3xk] cluster centers
VarSize=[k size(X,2)];  % Decision Variables Matrix Size = [k 3]
nVar=prod(VarSize);     % Number of Decision Variables = k*3
SearchAgents_no=100; % Number of search agents
Function_name='ClusteringCost2'; % Name of the objective function 
Max_iteration=500; % Maximum numbef of iterations
lb=0;
ub=255;
fobj=@(m) ClusteringCost2(m, X); 
dim=nVar;
%% Start of GOA-Kmeans
[Target_score,Target_pos,GOA_cg_curve, Trajectories,fitness_history, position_history]=GOA(SearchAgents_no,Max_iteration,lb,ub,dim,fobj);
m=Target_pos;
if ( size(img,3)==3)
end
im=im2double(im1);
[row,col]=size(im);
[idx,cs,egr]=kmeanseg(im,m);
gsim=coloring(cs,idx);
gsim=reshape(gsim,row,col,3);
[L,Centers] = imsegkmeans(img1,k);
B = labeloverlay(img1,L);
 % Calculate Distance Matrix
 g=reshape(m,3,k)'; % create a cluster center matrix(4(clusters) points in 3(features) dim plane)=[kx3]
 d = pdist2(X, g); % create a distance matrix of each data points in input to each centers = [(s1*s2)xk]
 [dmin, ind] = min(d, [], 2);
  WCD = sum(dmin); 
  z=WCD;   
  outimg=reshape(ind,s1,s2);

    for i=1:s1
        for j=1:s2
            if outimg(i,j)== 1
                outimg(i,j)= 0;
            elseif outimg(i,j)== 2
                outimg(i,j)= 85;
            elseif outimg(i,j)== 3
                outimg(i,j)= 170;
            elseif outimg(i,j)== 4
                outimg(i,j)= 255;
            end
        end
    end
%% Plot the result  
   figure;imshow((img1)) 
   title('Original Image');
   figure;imshow((B));
   title('GOA-Kmeans');
%    BB=im2double(B);
%    imagese((BB))
%    figure;imshow((img2));
%    title('image befor sharpening');
  Centers
  [Accuracy, Sensitivity, Fmeasure, Precision, MCC, Dice, Jaccard, Specitivity] = EvaluateImageSegmentationScores(img1, B);
  PSNR=100*Precision
  Fmeasure
  
  [Ih,Iw,~] = size(img1) ;
  SetGOAColorPerC=Centers;
  LBLGOAMat=L;
  Itest=img1;
  IDataIndex = (reshape(LBLGOAMat, [Ih*Iw,1])) ; 
  NumOpC=k;
[DBI,cf1,cf2,cf3,MSE]=DBIfortest_near_run(NumOpC,IDataIndex,Itest,LBLGOAMat,SetGOAColorPerC);

DBI
cf1
cf2
cf3
MSE  

% % % % 
% % % % L_groundTruth = double(imread('yellowlily-segmented.png'));
% % % % figure
% % % % % imshowpair(label2rgb(B),label2rgb(L_groundTruth),'montage')
% % % % title('Comparison of Segmentation Results (Left) and Ground Truth (Right)')
% % % % similarity = jaccard(B, L_groundTruth);





%% Functions   
function gsim=coloring(cs,idx)

nc = length(cs);
[~,ind]=sort(cs);
gidx=zeros(size(idx));

for s=1: nc
 gidx(idx==ind(s)) =s;   
end

colors = hsv(nc);
gsim= colors(gidx,:);
 end

function [idx,cs,egr]=kmeanseg(im,cs)

%number of Iteration
T= 50; t=0; 

nc=length(cs);
[row,col]=size(im);
D=zeros(row,col,nc);

pcs=cs;
egr =[];
eps=1.e-8; cmx=1;

while ( t<T  && cmx>eps )   
                 
    % Euclidean distance between centroids and image's pixel 
    for c=1: nc 
      D(:,:,c)=   (im - cs(c)).^2 ;     
    end
            
    % assign members (image pixels) to clusters  
    [mv,idx]=min(D,[],3);
    
     % cluster centroid updation
    for c=1: nc 
      I = (idx==c);  
      cs(c) = mean( mean(im(I)) );    
    end
    
    % find if any member label changes between current and previous iteration     
     cmx = max( abs(cs-pcs) );
     pcs = cs;
         
     t= t+1;
     
    %sum difference between centroid and their members 
    % and store it for ploting energy minimization functions
    egr= [egr; sum(mv(:)) ];
                         
end
end