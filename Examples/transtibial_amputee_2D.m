%% Predictive simulation of unilateral transtibial amputee gait (2D)

% This script simulates gait of a 2D model with a right transtibial
% amputation, a rigid socket, and a passive prosthetic ankle.
% See Subjects/gait1018_TTA_r/readme.md for a description of the model.

clear
close all
clc

% path to the repository folder
[pathExDir,~,~] = fileparts(mfilename('fullpath'));
[pathRepo,~,~] = fileparts(pathExDir);

addpath(fullfile(pathRepo,'DefaultSettings'))
addpath(pathRepo)

%% Settings

% loads Subjects/gait1018_TTA_r/settings_gait1018_TTA_r.m
[S] = initializeSettings('gait1018_TTA_r');

S.misc.save_folder  = fullfile(pathExDir,'ExampleResults','TTA_2D');

S.solver.IG_selection = fullfile(S.misc.main_path,'OCP','IK_Guess_Full_GC.mot');
S.solver.IG_selection_gaitCyclePercent = 100;

S.misc.forward_velocity = 1.25; % same speed as the gait1018 reference result

% prosthetic ankle stiffness [Nm/rad], overrides the value in the settings file
% S.subject.set_stiffness_coefficient_selected_dofs = {'ankle_angle_r',490};

osim_path = fullfile(pathRepo,'Subjects',S.subject.name,[S.subject.name '.osim']);

%% Run simulation

[savename] = runPredSim(S, osim_path);

%% Plot results

if ~S.solver.run_as_batch_job

    result_paths{1} = fullfile(pathRepo,'Tests','ReferenceResults',...
        'gait1018','gait1018_reference.mat');
    result_paths{2} = fullfile(S.misc.save_folder,[savename '.mat']);
    legend_names = {'Able-bodied (gait1018)','Transtibial amputee'};

    addpath(fullfile(pathRepo,'PlotFigures'))

    figure_settings(1).name = 'all_angles';
    figure_settings(1).dofs = {'all_coords'};
    figure_settings(1).variables = {'Qs'};
    figure_settings(1).savepath = [];
    figure_settings(1).filetype = {};

    plot_figures(result_paths, legend_names, figure_settings);

end
