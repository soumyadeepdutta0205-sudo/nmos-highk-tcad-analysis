File {
  Grid    = "gaa_nmos_15nm_hfo2_sio2_msh.tdr"
  Plot    = "gaa_nmos_15nm_hfo2_sio2_des.tdr"
  Current = "gaa_nmos_15nm_hfo2_sio2_idvg.plt"
  Output  = "gaa_nmos_15nm_hfo2_sio2_des.log"
}

Electrode {
  { Name="source" Voltage=0.0 }
  { Name="drain"  Voltage=0.0 }
  { Name="gate"   Voltage=0.0 }
}

Physics {
  Fermi
}

Physics (Material="Silicon") {
  Mobility (DopingDependence HighFieldSaturation)
  Recombination (SRH)
}

Math {
  Extrapolate
  RelErrControl
  Digits=5
  Iterations=30
}

Plot {
  eDensity hDensity
  TotalCurrent/Vector
  ElectricField/Vector
  Potential
  DopingConcentration
}

Solve {
  Coupled { Poisson Electron }

  Quasistationary (
    InitialStep=0.01
    MaxStep=0.05
    MinStep=1e-5
    Increment=1.3
    Goal { Name="drain" Voltage=0.05 }
  ) {
    Coupled { Poisson Electron }
  }

  NewCurrentFile="gate_"

  Quasistationary (
    InitialStep=0.01
    MaxStep=0.05
    MinStep=1e-5
    Increment=1.3
    Goal { Name="gate" Voltage=1.0 }
  ) {
    Coupled { Poisson Electron }
  }
}
