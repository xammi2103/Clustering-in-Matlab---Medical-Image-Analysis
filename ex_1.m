%%
close all

% 1. 
% load image T2 (35) and PD (36); change datatype to double

PD = dicomread('im35_anon.dicom');
T2 = dicomread('im36_anon.dicom');

% it is a monochrome image; change data type to double and normalize 
% (change max value to 1)

PD = double(PD);
T2 = double(T2);

PD = PD / max(PD(:));
T2 = T2 / max(T2(:));

% 2. 
% display SIDE BY SIDE adjusting the scale to extreme values
figure; imshow([PD, T2], []); % IMAGE 1

% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
% COMPLETE (display ONE UNDER ANOTHER)
f = figure;
set(f, 'Name', 'EX 1 - images PD and T2 one under another'); 

imshow([PD; T2], []);

%%

% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

% PD / T2 are matrices in which the grayscale value in the cell corresponds 
% to the corresponding pixel. The fcm method requires data in the form of 
% a column vector. Conversions can be obtained by expanding the matrix 
% along the columns using (:)

PD_FEATURE = PD(:);

% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
% COMPLETE: T2_FEATURE
T2_FEATURE = T2(:);

PD_val = PD(32,128)
T2_val = T2(32,128)

X = [PD_FEATURE, T2_FEATURE];
[V2, U2] = fcm(X, group_num, [m maxiter]);

disp('Prototypes for [PD, T2]:');
disp(V2)

% 3.
% create matrices containing position features and convert them into 
% feature vectors
[Xpos Ypos] = meshgrid(1:size(T2, 2), 1:size(T2, 1));

% COMPLETE: isplay the features of Ypos and Xpos side by side
f = figure;
set(f, 'Name', 'EX 2 - Ypos and Xpos features side by side'); 

imshow([Ypos, Xpos], []);

% TO REPORT: 
% what value of the features has the pixel with the following coordinates: 
% 32,128 (row, column)?
% 1. X feature
% 2. PD feature
% 3. T2 feature
%
% The column number of the matrix corresponds to x or y?
% 

% COMPLETE convert to feature vector Y_FEATURE_pos X_FEATURE_pos
Y_FEATURE_pos = Ypos(:);
X_FEATURE_pos = Xpos(:);
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

% 4. 
% normalize the features (make sure that the max value of each of them is 1) 
% this task is not necessary, but it helps to determine the "significance" 
% of each feature

% PD_FEATURE = PD_FEATURE / max(PD_FEATURE); % 
% T2_FEATURE = T2_FEATURE / max(T2_FEATURE); % 
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
% COMPLETE:
Y_FEATURE_pos = Y_FEATURE_pos/max(Y_FEATURE_pos);
X_FEATURE_pos = X_FEATURE_pos/max(X_FEATURE_pos);
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

%%
% 5. perform clustering using the T2 feature

% a. parameters setting
group_num = 3; % number of groups
maxiter = 200; % maximum number of iterations
m = 2; % blur factor

% b. select the features that are needed by adding them as subsequent 
% columns in the X matrix (only the PD feature for now)
X = [PD_FEATURE];

% c. perform clustering
[V U] = fcm(X, group_num, [m maxiter]);

% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
% d. display prototypes
disp(V)

% e. INCREASE THE NUMBER OF FEATURES ABOVE BY ADDING A FEATURE T2 and 
% display prototypes

X = [PD_FEATURE T2_FEATURE];
[V U] = fcm(X, group_num, [m maxiter]);

% TO REPORT: list all received prototypes                  
% v1 = [..., ...]
% v2 = [..., ...] etc.

%% 


% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
% 6. 
% a. perform group 1 sharpening using maximum membership value
%      1 - given pixel belongs to group 1 with max value
%      0 - given pixel belongs to another group with max value
Umax = max(U);
U1_sharp = (U(1, :) == Umax);
U1_sharp = reshape(U1_sharp, size(PD));

% b. show results
figure('Name', 'Only group 1 after sharpening with max criterion');
imshow(U1_sharp, []);

% c. see the results on the background image
figure('Name', 'Group 1 after sharpening');
imshow(wljoin(PD, U1_sharp, [1 0 0], 'sbc'), []); 

% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
%
% CHECK WHAT DIFFERENT LETTERS MEAN in the wljoin function
% check combinations: 'ec', 'bec', 'e'
%
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

%% 
% 7. 

% a. perform sharpening of the group 2 with threshold
t = 0.6;
U2_sharp = reshape(U(2, :) > t, size(PD));
% b. see the results on the background image
figure('Name', 'Gafter sharpening with threshold criterion');
imshow(wljoin(PD, U2_sharp, [0 0 1], 'sbc'), []); 

% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
% WHAT HAPPENS WHEN YOU CHANGE [1 0 0] to [0 0 1] or [1 1 0] ABOVE?
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

