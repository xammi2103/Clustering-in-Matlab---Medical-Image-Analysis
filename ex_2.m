%
% DATA PREPROCESSING (LIKE IN EX 1)

close all
PD = dicomread('im35_anon.dicom');
T2 = dicomread('im36_anon.dicom');
PD = double(PD); % data type
T2 = double(T2);
PD = PD / max(PD(:)); % normalization 
T2 = T2 / max(T2(:));

PD_FEATURE = PD(:); % convert to vector
T2_FEATURE = T2(:);

[Xpos, Ypos] = meshgrid(1:size(T2, 1), 1:size(T2, 2)); % features X,Y 
Ypos_FEATURE = Ypos(:); % vector
Ypos_FEATURE = Ypos_FEATURE ./ max(Ypos_FEATURE); % normalization
Xpos_FEATURE = Xpos(:);
Xpos_FEATURE = Xpos_FEATURE  ./ max(Xpos_FEATURE);

% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
% COMPLETE
% select the clustering parameters to:
%
% 1. extract the lateral ventricles and the cerebrospinal fluid
% 2. distinguish the white and gray matter of the brain (combined)
% 3. extract the background

% TO REPORT:
% 1. write down the features and their weights to the report; paste the
% proper image
% 
%
% !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!



% a. CHOOSE features and assign weights to them
%X = [0.3*PD_FEATURE, 1*T2_FEATURE, 0.1*Xpos_FEATURE, 0.1*Ypos_FEATURE]; % <--- HERE YOU CHOOSE FEATURES and their weights
                                         % THE AVAILABLE ARE: PD_FEATURE, T2_FEATURE,
                                         % Ypos_FEATURE, Ypos_FEATURE; 
                                         % weights between 0 and 1
                                     
%X = [0.2*PD_FEATURE, 1.0*T2_FEATURE, 0.05*Xpos_FEATURE, 0.05*Ypos_FEATURE];
%X = [PD_FEATURE, T2_FEATURE];
X = [0.2*PD_FEATURE, 1.0*T2_FEATURE, 0.02*Xpos_FEATURE, 0.02*Ypos_FEATURE];
number_of_groups = 4;


% b. perform clustering with a SELECTED number of groups
number_of_groups = 3; % <- CHOOSE THE NUMBER OF GROUPS HERE
m = 2
maxiter = 200
[V, U] = fcm(X, number_of_groups, [m maxiter]) % <- see ex. 1

% c. sharpen the division using the max criterion and show all groups
Umax = max(U);
for i = 1 : number_of_groups

    % sharpen the group 'i'  (not 1, not 2, number i)
    U_sharp = (U(i,:) == Umax); % <- see ex. 1 and remember to change something
    
    % change size 
    U_sharp = reshape(U_sharp, size(PD));

    
    % show
    
    % each group will have its own color
    col = rem(i, 8); col = double(sprintf('%03s', dec2bin(col))-'0');
    
    figure('Name', ['EX 3, MAX criterion, group: ', num2str(i) ]);
    %subplot(1,2,1)
    imshow(wljoin([PD ; T2], [U_sharp ; U_sharp], col, 'ec'));
    %subplot(1,2,2) % only borders
    %imshow(wljoin([PD ; T2], [U_sharp ; U_sharp], col, 'ecb'));

end
