% clc;
clear;
close all;

%% Problem Definition
%  img1= (imread('im0016j.jpg'));
 img1=imread('C:\Users\dell\Desktop\imageseg\im0016.net.jpg');

% img1= (imread('25.jpg'));

% img1= (imread('breast-cancer-mri-general.jpg'));
img= double(img1);
[s1,s2,s3]=size(img);
Rplane = img(:,:,1);
Gplane = img(:,:,2);
Bplane = img(:,:,3);
X1 = (Rplane-min(Rplane(:)))/(max(Rplane(:))-min(Rplane(:))); 
X2 = (Gplane-min(Gplane(:)))/(max(Gplane(:))-min(Gplane(:))); 
X3 = (Bplane-min(Bplane(:)))/(max(Bplane(:))-min(Bplane(:)));  
% taking R-plane, B-plane, G-plane values as features
X = [X1(:) X2(:) X3(:)];
k = 3; % no. of clusters
CostFunction=@(m) ClusteringCost2(m, X);     % Cost Function m = [3xk] cluster centers
VarSize=[k size(X,2)];  % Decision Variables Matrix Size = [k 3]
nVar=prod(VarSize);     % Number of Decision Variables = k*3
SearchAgents_no=100; % Number of search agents
Function_name='ClusteringCost2'; % Name of the objective function 
Max_iteration=100; % Maximum numbef of iterations
lb=0;
ub=255;
fobj=@(m) ClusteringCost2(m, X); 
dim=nVar;
%% Start of GOA-Kmeans
[Target_score,Target_pos,GOA_cg_curve, Trajectories,fitness_history, position_history]=GOA(SearchAgents_no,Max_iteration,lb,ub,dim,fobj);
m=Target_pos;
if ( size(img,3)==3)
 im1=rgb2gray(img);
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
  [Accuracy, Sensitivity, Fmeasure, Precision, MCC, Dice, Jaccard, Specitivity] = EvaluateImageSegmentationScores(img1, B);
  PSNR=100*Precision
  Fmeasure
  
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