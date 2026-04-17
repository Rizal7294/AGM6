
%% straight line
waypoint_line.x = [0 0 1000];
waypoint_line.y = [0 0 100];

%% square
waypoint_square.x = [0 0 300 300 0 0]; 
waypoint_square.y = [0 0 0 400 400 0];

%% circle
% Define the radius of the circle and the number of points
radius = 2;
numPoints = 50; % You can change this value to control the number of points

% Generate angles for the points on the circle
angles = linspace(0, 2*pi, numPoints);

% Calculate the x and y coordinates of points on the circle
xCoordinates = radius * cos(angles) * 100 - radius * 100;
yCoordinates = radius * sin(angles) * 100;

waypoint_circles.x = xCoordinates;
waypoint_circles.y = yCoordinates;

%% sinusoid
waypoint_sinus.x = [0:500:9500]';
waypoint_sinus.y = [0 286.3169 452.6749 525 526.749 478.9095 400 306.07 210.6996 ...
            125 57.6132 14.7119 0 14.7119 57.6132 125 210.6996 306.07 400 ...
            478.9095]';
%% S shape
waypoint_Sshape.x = [0 300 750 1000]';
waypoint_Sshape.y = [0 0 300 300]';
