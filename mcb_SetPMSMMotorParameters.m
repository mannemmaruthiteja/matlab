function pmsm = mcb_SetPMSMMotorParameters(pmsm_type)
% File          :   PMSM Parameter File
% Description   :   Parameters for PMSMs supported by MCB

% Copyright 2020-2024 The MathWorks, Inc.

%%
stack = dbstack('-completenames');
stackSize = size(stack);

if(stackSize(1,1) <= 1)
    warning ('mcb:FunctionNameChange','The function ''mcb_SetPMSMMotorParameters'' will be removed in a future release. Use ''mcb.getPMSMParameters'' instead.');
else
    functionCaller = stack(2).name;
    if ~(strcmp(functionCaller,'getPMSMParameters'))
        warning ('mcb:FunctionNameChange','The function ''mcb_SetPMSMMotorParameters'' will be removed in a future release. Use ''mcb.getPMSMParameters'' instead.');
    end
end

%%
% Get basic parameters
switch pmsm_type
    case 'BLY171D'
        pmsm.model    = 'Anaheim-BLY171D-24V-4000';%    // Manufacturer Model Number
        pmsm.sn       = '001';              %           // Manufacturer Model Number
        pmsm.p        = 4;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 0.75;               %Ohm        // Stator Resistor
        pmsm.Ld       = 1.05e-3;            %H          // D-axis inductance value
        pmsm.Lq       = 1.05e-3;            %H          // Q-axis inductance value
        pmsm.J        = 2.4018552467e-06;   %Kg-m2      // Inertia in SI units
        pmsm.B        = 11.603710493e-06;   %Kg-m2/s    // Friction Co-efficient
        pmsm.Ke       = 3.8;                %Bemf Const	// Vpk_LL/krpm
        pmsm.Kt       = 0.03396;            %Nm/A       // Torque constant
        pmsm.I_rated  = 1.8;                %A      	// Rated current (phase-peak)
        pmsm.N_max    = 10000;              %rpm        // Max speed
        pmsm.PositionOffset = 0.2016/4;	    %PU position// Position Offset 
        pmsm.QEPSlits = 1250;               %           // QEP Encoder Slits
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
        pmsm.T_rated  = mcb.PMSMRatedTorque(pmsm);   %Get T_rated from I_rated
        
    case 'BLY172S'
        pmsm.model    = 'Anaheim-BLY172S-24V-4000';%    // Manufacturer Model Number
        pmsm.sn       = '002';              %           // Manufacturer Model Number
        pmsm.p        = 4;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 0.4;                %Ohm        // Stator Resistor
        pmsm.Ld       = 0.6e-3;             %H          // D-axis inductance value
        pmsm.Lq       = 0.6e-3;             %H          // Q-axis inductance value
        pmsm.J        = 4.8018552467e-06;   %Kg-m2      // Inertia in SI units
        pmsm.B        = 9.6037104933e-06;   %Kg-m2/s    // Friction Co-efficient
        pmsm.Ke       = 4;                  %Bemf Const	// Vpk_LL/krpm
        pmsm.Kt       = 0.04103;            %Nm/A       // Torque constant
        pmsm.I_rated  = 3.5;                %A      	// Rated current (phase-peak)
        pmsm.N_max    = 10000;              %rpm        // Max speed
        pmsm.PositionOffset = 0.1712;	    %PU position// Position Offset
        pmsm.QEPSlits = 1250;               %           // QEP Encoder Slits
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
        pmsm.T_rated  = mcb.PMSMRatedTorque(pmsm);   %Get T_rated from I_rated
        
    case 'Teknic2310P'
        pmsm.model    = 'Teknic-2310P';     %           // Manufacturer Model Number
        pmsm.sn       = '003';              %           // Manufacturer Model Number
        pmsm.p        = 4;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 0.36;               %Ohm        // Stator Resistor
        pmsm.Ld       = 0.2e-3;             %H          // D-axis inductance value
        pmsm.Lq       = 0.2e-3;             %H          // Q-axis inductance value
        pmsm.J        = 7.061551833333e-6;  %Kg-m2      // Inertia in SI units
        pmsm.B        = 2.636875217824e-6;  %Kg-m2/s    // Friction Co-efficient
        pmsm.Ke       = 4.64;               %Bemf Const	// Vpk_LL/krpm
        pmsm.Kt       = 0.0384;             %Nm/A       // Torque constant
        pmsm.I_rated  = 7.1;                %A      	// Rated current (phase-peak)
        pmsm.N_max    = 6000;               %rpm        // Max speed
        pmsm.PositionOffset = 0.1712;	    %PU position// Position Offset
        pmsm.QEPSlits = 1000;               %           // QEP Encoder Slits
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
		% pmsm.FluxPM = (pmsm.Kt)/((3/2)*pmsm.p); %PM flux computed from Kt
        pmsm.T_rated  = mcb.PMSMRatedTorque(pmsm);   %Get T_rated from I_rated
        
    case 'TI_MOTOR1'
        pmsm.model    = 'Teknic-2310P';     %           // Manufacturer Model Number
        pmsm.sn       = '004';              %           // Manufacturer Model Number
        pmsm.p        = 4;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 0.39;               %Ohm        // Stator Resistor
        pmsm.Ld       = 0.12e-3;             %H          // D-axis inductance value
        pmsm.Lq       = 0.12e-3;             %H          // Q-axis inductance value
        pmsm.J        = 12.61551833333e-6;  %Kg-m2      // Inertia in SI units
        pmsm.B        = 5.296e-5;  %Kg-m2/s    // Friction Co-efficient
        pmsm.Ke       = 4.621;               %Bemf Const	// Vpk_LL/krpm
        pmsm.Kt       = 0.0384;             %Nm/A       // Torque constant
        pmsm.I_rated  = 7.1;                %A      	// Rated current (phase-peak)
        pmsm.N_max    = 6000;               %rpm        // Max speed
        pmsm.PositionOffset = 0.1712;	    %PU position// Position Offset
        pmsm.QEPSlits = 1000;               %           // QEP Encoder Slits
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
		% pmsm.FluxPM = (pmsm.Kt)/((3/2)*pmsm.p); %PM flux computed from Kt
        pmsm.T_rated  = mcb.PMSMRatedTorque(pmsm);   %Get T_rated from I_rated

    case 'CHINA_MOTOR1'
        pmsm.model    = 'OWP-BL43-440T';     %           // Manufacturer Model Number
        pmsm.sn       = '005';              %           // Manufacturer Model Number
        pmsm.p        = 3;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 0.04515;               %Ohm        // Stator Resistor
        pmsm.Ld       = 3.249e-6;             %H          // D-axis inductance value
        pmsm.Lq       = 5.7035e-5;             %H          // Q-axis inductance value
        pmsm.J        = 1.3882e-4;  %Kg-m2      // Inertia in SI units
        pmsm.B        = 5.6368e-4;  %Kg-m2/s    // Friction Co-efficient
        pmsm.Ke       = 4.3636;               %Bemf Const	// Vpk_LL/krpm
        pmsm.Kt       = 0.03396;            %Nm/A       // Torque constant
        pmsm.I_rated  = 16.67;                %A      	// Rated current (phase-peak)
        pmsm.N_max    = 8000;              %rpm        // Max speed
        pmsm.PositionOffset = 0.2016/4;	    %PU position// Position Offset
        pmsm.QEPSlits = 1250;               %           // QEP Encoder Slits
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
        pmsm.T_rated  = mcb.PMSMRatedTorque(pmsm);   %Get T_rated from I_rated


   case 'EMB_motor1'
        pmsm.model    = 'EMB_ADK_EPump04';%             // Manufacturer Model Number
        pmsm.sn       = 'MTR-EMB-BLR01';%     // Manufacturer Model Number
        pmsm.p        = 3;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 0.0582;               %Ohm        // Stator Resistor
        pmsm.Ld       = 6.5762e-5;            %H          // D-axis inductance value
        pmsm.Lq       = 6.8960e-5;            %H          // Q-axis inductance value
        pmsm.J        = 5.3172e-5;   %Kg-m2      // Inertia in SI units
        pmsm.B        = 1.7757e-4;   %Kg-m2/s    // Friction Co-efficient                     
        pmsm.Ke       = 3.2629;             %Bemf Const	// Vpk_LL/krpm
        pmsm.Kt       = 0.03396;            %Nm/A       // Torque constant
        pmsm.I_rated  = 7.81;                %A      	// Rated current (phase-peak)
        pmsm.N_max    = 6000;              %rpm        // Max speed
        pmsm.PositionOffset = 0.2016/4;	    %PU position// Position Offset
        pmsm.QEPSlits = 1250;               %           // QEP Encoder Slits
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
        pmsm.T_rated  = mcbPMSMRatedTorque(pmsm);   %Get T_rated from I_rated


    case 'BLDC_MOTOR1'
        pmsm.model    = 'DB42S02';     %           // Manufacturer Model Number
        pmsm.sn       = '006';              %           // Manufacturer Model Number
        pmsm.p        = 4;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 0.1489;               %Ohm        // Stator Resistor
        pmsm.Ld       = 8.57e-5;             %H          // D-axis inductance value
        pmsm.Lq       = 8.786e-5;             %H          // Q-axis inductance value
        pmsm.J        = 3.398e-6;  %Kg-m2      // Inertia in SI units
        pmsm.B        = 1.295e-5;  %Kg-m2/s    // Friction Co-efficient
        pmsm.Ke       = 1.306;               %Bemf Const	// Vpk_LL/krpm
        pmsm.Kt       = 0.014;            %Nm/A       // Torque constant
        pmsm.I_rated  = 3.67;                %A      	// Rated current (phase-peak)
        pmsm.N_max    = 10000;              %rpm        // Max speed
        pmsm.PositionOffset = 0.2016/4;	    %PU position// Position Offset
        pmsm.QEPSlits = 1250;               %           // QEP Encoder Slits
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
        pmsm.T_rated  = mcb.PMSMRatedTorque(pmsm);   %Get T_rated from I_rated    

    case 'Maxon_EC_Speedgoat'
        pmsm.model    = 'Maxon-645106';     %           // Manufacturer Model Number
        pmsm.sn       = '2295588';          %           // Manufacturer Model Number     
        pmsm.p        = 7;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 0.293;              %Ohm        // Stator Resistor
        pmsm.Ld       = 87.678e-6;          %H          // D-axis inductance value
        pmsm.Lq       = 77.724e-6;          %H          // Q-axis inductance value
        pmsm.Ke       = 5.7835;             %Bemf Const	// Vpk_LL/krpm
        pmsm.J        = 83.5e-6;            %Kg-m2      // Inertia in SI units
        pmsm.B        = 70.095e-6;          %Kg-m2/s    // Friction Co-efficient
        pmsm.I_rated  = 7.26;               %A      	// Rated current (phase-peak)
        pmsm.QEPSlits = 4096;               %           // QEP Encoder Slits
        pmsm.N_base   = 3700;               %rpm        // Base speed     
        pmsm.N_max    = 4300;               %rpm        // Max speed
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
        pmsm.T_rated  = mcb.PMSMRatedTorque(pmsm);   %Get T_rated from I_rated

    case 'Adlee'                            %           // Interior PMSM
        pmsm.model    = 'ADLEE-BM-180E';    %           // Manufacturer Model Number
        pmsm.sn       = '004';              %           // Manufacturer Model Number     
        pmsm.p        = 4;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 0.1458;             %Ohm        // Stator Resistor
        pmsm.Ld       = 1.3016e-4;          %H          // D-axis inductance value
        pmsm.Lq       = 1.4098e-4;          %H          // Q-axis inductance value
        pmsm.Ke       = 8.8590;             %Bemf Const	// Vpk_LL/krpm
        pmsm.J        = 1.7052e-4;          %Kg-m2      // Inertia in SI units
        pmsm.B        = 1.8667e-4;          %Kg-m2/s    // Friction Co-efficient
        pmsm.I_rated  = 9.3;                %A      	// Rated current (phase-peak)
        pmsm.QEPSlits = 128;                %           // QEP Encoder Slits
        pmsm.N_base   = 2000;               %rpm        // Base speed     
        pmsm.N_max    = 2500;               %rpm        // Max speed
        pmsm.PositionOffset = 0.1934;	    %PU position// Position Offset
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
        pmsm.T_rated  = mcb.PMSMRatedTorque(pmsm);   %Get T_rated from I_rated

    otherwise
        disp('Creating new parameter structure.');
        pmsm.model    = 'new';              %           // Manufacturer Model Number
        pmsm.sn       = '005';              %           // Manufacturer Model Number
        pmsm.p        = 1;                  %           // Pole Pairs for the motor
        pmsm.Rs       = 1;                  %Ohm        // Stator Resistor
        pmsm.Ld       = 1e-3;               %H          // D-axis inductance value
        pmsm.Lq       = 1e-3;               %H          // Q-axis inductance value
        pmsm.J        = 1e-6;               %Kg-m2      // Inertia in SI units
        pmsm.B        = 1e-6;               %Kg-m2/s    // Friction Co-efficient
        pmsm.Ke       = 1;                  %Bemf Const	// Vpk_LL/krpm
        pmsm.Kt       = 1;                  %Nm/A       // Torque constant
        pmsm.I_rated  = 1;                  %A      	// Rated current (phase-peak)
        pmsm.N_max    = 1;                  %rpm        // Max speed
        pmsm.PositionOffset = 1;		    %PU position// Position Offset
        pmsm.QEPSlits = 1;                  %           // QEP Encoder Slits
        pmsm.FluxPM   = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60); %PM flux computed from Ke
        pmsm.T_rated  = mcb.PMSMRatedTorque(pmsm);   %Get T_rated from I_rated
end
if evalin('base', 'exist(''motorParam'', ''var'')')
    if evalin('base', 'numel(fieldnames(motorParam))') >= 9
        motorParam = evalin('base', 'motorParam');    
        if evalin('base', 'isfield(motorParam,''FluxPM'')')     % Check if the parameters are for PMSM
            pmsm.p      = motorParam.p;         %           // Pole Pairs for the motor
            pmsm.Rs     = motorParam.Rs;	    %Ohm        // Shunt Resistor
            pmsm.Ld     = motorParam.Ld;	    %H          // D-axis inductance value
            pmsm.Lq     = motorParam.Lq;	    %H          // Q-axis inductance value
            pmsm.J      = motorParam.J;         %Kg-m2      // Inertia in SI units
            pmsm.B      = motorParam.B;         %Kg-m2/s    // Friction Co-efficient
            pmsm.Ke     = motorParam.Ke;	    %Bemf Const	// Vpk_LL/krpm
            pmsm.FluxPM = (pmsm.Ke)/(sqrt(3)*2*pi*1000*pmsm.p/60);  %PM flux computed from Ke
		    pmsm.Kt     = (3/2) * pmsm.p * pmsm.FluxPM;			%Nm/A // Torque constant
            pmsm.I_rated= motorParam.nomCurrent;              	%A    // Rated current (phase-peak)
		    pmsm.T_rated= mcb.PMSMRatedTorque(pmsm);             %     // Get T_rated from I_rated
            pmsm.PositionOffset = motorParam.PositionOffset;    %     // PU angle for Hall Offset
		    pmsm.QEPSlits = motorParam.QEPSlits;				%     // Number of slits in quadrature encoder
			disp('The pmsm structure is updated based on motorParam structure ');
            disp(' (from the Parameter Estimation workflow) in the base workspace.');
        end
    end
end
end