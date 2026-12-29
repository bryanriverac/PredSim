% --------------------------------------------------------------------------
% Settings for gait1018_TTA_r (2D model, right transtibial amputee with rigid
% socket) that deviate from the PredSim defaults
% --------------------------------------------------------------------------

S.subject.name = 'gait1018_TTA_r';

% The model is asymmetric, so left-right symmetry cannot be used
S.misc.gaitmotion_type = 'FullGaitCycle';

% This model has no arms
S.subject.base_joints_arms = []; 

% Achilles tendon stiffness (same as gait1018; only the intact side has these)
S.subject.tendon_stiff_scale = {{'soleus','gastroc'},0.5};

% Passive prosthetic ankle: generic energy storage and return (ESAR) foot.
% Zmitrewicz et al. 2007 (doi:10.1016/j.jbiomech.2006.07.009) used 600 Nm/rad
% and 15 Nms/rad for a 75 kg model. Scaled here by body mass (60.75/75).
S.subject.set_stiffness_coefficient_selected_dofs = {'ankle_angle_r',490}; % [Nm/rad]
S.subject.set_damping_coefficient_selected_dofs = {'ankle_angle_r',12}; % [Nms/rad]

% Remove limit torque of the biological ankle. Use zeros, because nan makes
% get_passive_moment_info fall back to the default coefficients.
S.subject.set_limit_torque_coefficients_selected_dofs = {'ankle_angle_r',[0;0;0;0],[0;0]};
