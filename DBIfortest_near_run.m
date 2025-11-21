 function [DBI,cf1,cf2,cf3,MSE]=DBIfortest_near_run(NewOpC,IDataIndex,Itest,LBLPSOMat1,SetGAColorPerC)



M=Itest;                         % for read orginal image
I=LBLPSOMat1;                    %tasvir khoshe ha eg 1,2,3
center=SetGAColorPerC;

[Ih,Iw] = size(I) ;

IData = double(reshape(Itest, [Ih*Iw,3])) ; 


mirror_IData1=zeros(size(IData));                  
mirror_IData2=zeros(size(IData));
mirror_IData3=zeros(size(IData));

            for i =1:Ih*Iw   
                if IDataIndex(i)==1
                    mirror_IData1(i,:)=IData(i,:);
                elseif IDataIndex(i)==2
                    mirror_IData2(i,:)=IData(i,:);
                elseif IDataIndex(i)==3
                    mirror_IData3(i,:)=IData(i,:);
                end 
                    
            end

            
            
             im   = M(:,:,1);
image_for_indexed= double(im);

mirror_matrix1=zeros(size(image_for_indexed));                  
mirror_matrix2=zeros(size(image_for_indexed));
mirror_matrix3=zeros(size(image_for_indexed));
mirror_matrix4=zeros(size(image_for_indexed));
mirror_matrix5=zeros(size(image_for_indexed));
mirror_matrix6=zeros(size(image_for_indexed));
mirror_matrix7=zeros(size(image_for_indexed));
mirror_matrix8=zeros(size(image_for_indexed));
mirror_matrix9=zeros(size(image_for_indexed));
mirror_matrix10=zeros(size(image_for_indexed));
mirror_matrix11=zeros(size(image_for_indexed));


t1=0;
t2=0;
t3=0;
t4=0;
t5=0;
t6=0;
t7=0;
t8=0;
t9=0;
t10=0;
t11=0;


   % for convert 
for i=1: Ih
    
    for j=1: Iw
        
        if I(i,j)==1
            mirror_matrix1(i,j)=image_for_indexed(i,j);
            t1=t1+1;
%             mirror_IData1(4)(i,j)=IData1(i,j);

        else
            mirror_matrix1(i,j)=0;
            
        end
        
        if I(i,j)==2
            mirror_matrix2(i,j)=image_for_indexed(i,j);
            t2=t2+1;
%                         mirror_IData2(i,j)=IData2(i,j);

        else
           mirror_matrix2(i,j)=0;
            
        end
        
        if I(i,j)==3
            mirror_matrix3(i,j)=image_for_indexed(i,j);
            t3=t3+1;
%                         mirror_IData3(i,j)=IData3(i,j);

        else
            mirror_matrix3(i,j)=0;
            
        end
        
        if I(i,j)==4
            mirror_matrix4(i,j)=image_for_indexed(i,j);
            t4=t4+1;
        else
            mirror_matrix4(i,j)=0;
            
        end
        
        if I(i,j)==5
            mirror_matrix5(i,j)=M(i,j);
            t5=t5+1;
        else
            mirror_matrix5(i,j)=0;
            
        end
         
        if I(i,j)==6
            mirror_matrix6(i,j)=image_for_indexed(i,j);
            t6=t6+1;
        else
            mirror_matrix6(i,j)=0;
            
        end
        
        if I(i,j)==7
            mirror_matrix7(i,j)=image_for_indexed(i,j);
            t7=t7+1;
        else
            mirror_matrix7(i,j)=0;
            
        end
                
        if I(i,j)==8
            mirror_matrix8(i,j)=image_for_indexed(i,j);
            t8=t8+1;
        else
            mirror_matrix8(i,j)=0;
            
        end
               
        if I(i,j)==9
            mirror_matrix9(i,j)=image_for_indexed(i,j);
            t9=t9+1;
        else
            mirror_matrix9(i,j)=0;
            
        end
                
        if I(i,j)==10
            mirror_matrix10(i,j)=image_for_indexed(i,j);
            t10=t10+1;
        else
            mirror_matrix10(i,j)=0;
            
        end 
        
        if I(i,j)==11
            mirror_matrix11(i,j)=image_for_indexed(i,j);
            t11=t11+1;
        else
            mirror_matrix11(i,j)=0;
            
        end
    
          
    end
     
end
            
  
 sum1=0;sum2=0;sum3=0;SumIndex1=0;SumIndex2=0;SumIndex3=0;

            for i=1: Ih*Iw
                if mirror_IData1(i,:)==0
                    sum1=sum1+1;
                else
                    
                    x1=[mirror_IData1(i,:);center(1,:)];
                    x1=double(x1); 
                    dd1Indextotal=(pdist(x1));
                    SumIndex1=SumIndex1+dd1Indextotal;

                end
                if mirror_IData2(i,:)==0
                    sum2=sum2+1;
                else
                    
                    x2=[mirror_IData2(i,:);center(2,:)];
                    x2=double(x2); 
                    dd2Indextotal=(pdist(x2));
                    SumIndex2=SumIndex2+dd2Indextotal;
                    
                end   
                if mirror_IData3(i,:)==0
                    sum3=sum3+1;
                else
                    
                   x3=[mirror_IData3(i,:);center(3,:)];
                   x3=double(x3); 
                   dd3Indextotal=(pdist(x3));
                   SumIndex3=SumIndex3+dd3Indextotal;
                     
          
                end

            end
a=(SumIndex1/t1);
b=(SumIndex2/t2);
c=(SumIndex3/t3);


%% finding {Je} for evaluate

  Je=(a+b+c)/NewOpC;
  if (a >b) && (a>c)
      dmax=a;
  elseif (a <b) && (b>c)  
      dmax=b;
          else
      dmax=c;
          
  end       
  dmax;
  
  Zmax=255;w1=0.4;w2=0.2;w3=0.4;
  
%% finding dmin  for evaluate
  dist12=double([center(1,:);center(2,:)]);
%   dmin12=(pdist(center(1),center(2))); 
    dmin12=(pdist(dist12)); 

  dist13=double([center(1,:);center(3,:)]);
  dmin13=(pdist(dist13));
 
  dist23=double([center(2,:);center(3,:)]);
  dmin23=(pdist(dist23)); 
   
   predmin=[dmin12,dmin13,dmin23];
   predmin=sort(predmin);


  dmin=predmin(1); 
  
%% Calculate DBI 

%   R12=0;R13=0;R23=0;%DBI=0;
  
  S12=a;
  S13=b;
  S23=c;
  
  R12=(S12/dmin12);
  R13=(S13/dmin13);
  R23=(S23/dmin23);
  DBI=((R12+R13+R23)/3);
  
% %  Zmax=sort()
%% finding cf1 for evaluate

  cf1=w1*dmax+w2*(Zmax-dmin)+w3*Je;
  cf2=(dmax+Je)/dmin;
  MSE=(a+b+c)*(1/(Ih*Iw));
  term2=(dmax/dmin);
  term3=(dmax+Zmax-dmin+MSE);
  cf3=((Je*term2*term3)/10000);
            
            
            
            
            
            
            
            
            
            

 end