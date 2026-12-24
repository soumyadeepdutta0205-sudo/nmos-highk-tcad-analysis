File {
    Grid    = "nmos_45nm_hfo2_fixed_msh.tdr"
    Plot    = "nmos_45nm_hfo2_fixed_idvg_des.tdr"
    Current = "nmos_45nm_hfo2_fixed_idvg_des.plt"
    Output  = "nmos_45nm_hfo2_fixed_idvg_des.log"
}

Electrode {
    { Name="source" Voltage=0.0 }
    { Name="drain"  Voltage=0.0 }
    { Name="gate"   Voltage=0.0 }
    { Name="body"   Voltage=0.0 }
}

Physics {
    Fermi
    Mobility(
        DopingDependence
        HighFieldSaturation
    )
    Recombination(
        SRH
    )
}

Plot {
    eDensity
    hDensity
    Potential
    ElectricField
    Doping
    eCurrent
    hCurrent
}

Math {
    Extrapolate
    RelErrControl
    Digits=5
    Iterations=50
}

Solve {

    # Equilibrium at zero bias
    Coupled(Iterations=100) {
        Poisson
        Electron
        Hole
    }

    # Ramp drain from 0 V to 0.05 V
    Quasistationary(
        InitialStep=0.005
        MaxStep=0.01
        MinStep=1e-6
        Goal {
            Name="drain"
            Voltage=0.05
        }
    ) {
        Coupled {
            Poisson
            Electron
            Hole
        }
    }

    # Start a NEW current file after the drain ramp
    NewCurrentPrefix="IdVg_"

    # Sweep gate from 0 V to 1 V
    Quasistationary(
        InitialStep=0.005
        MaxStep=0.02
        MinStep=1e-6
        Goal {
            Name="gate"
            Voltage=1.0
        }
    ) {
        Coupled {
            Poisson
            Electron
            Hole
        }

        CurrentPlot(
            Time=(Range=(0 1) Intervals=20)
        )
    }
}
