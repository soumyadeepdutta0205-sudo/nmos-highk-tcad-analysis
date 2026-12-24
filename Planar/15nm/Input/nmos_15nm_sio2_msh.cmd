Title "15-nm NMOS SiO2 Mesh"

IOControls {
    InputFile = "/home/sentaurus/Desktop/NMOS_HighK/nmos_15nm_sio2_bnd.tdr"
    OutputFile = "/home/sentaurus/Desktop/NMOS_HighK/nmos_15nm_sio2_msh.tdr"
    EnableSections
}

Definitions {

    Constant "Const.Body" {
        Species = "BoronActiveConcentration"
        Value = 1e16
    }

    Constant "Const.Source" {
        Species = "ArsenicActiveConcentration"
        Value = 1e20
    }

    Constant "Const.Drain" {
        Species = "ArsenicActiveConcentration"
        Value = 1e20
    }

    Refinement "GlobalRefinement" {
        MaxElementSize = (0.005 0.005)
        MinElementSize = (0.001 0.001)
    }

    Refinement "ChannelRefinement" {
        MaxElementSize = (0.001 0.001)
        MinElementSize = (0.0002 0.0002)
    }

    Refinement "OxideRefinement" {
        MaxElementSize = (0.0005 0.0005)
        MinElementSize = (0.0001 0.0001)
    }

    Refinement "InterfaceRefinement" {
        MaxElementSize = (0.001 0.001)
        MinElementSize = (0.0002 0.0002)
        RefineFunction = MaxLenInt(
            Interface("Silicon","SiO2"),
            Value=0.0005,
            Factor=1.5,
            DoubleSide
        )
    }
}

Placements {

    Constant "Place.Body" {
        Reference = "Const.Body"
        EvaluateWindow {
            Element = region ["R.Silicon"]
        }
    }

    Constant "Place.Source" {
        Reference = "Const.Source"
        Replace
        EvaluateWindow {
            Element = Rectangle [(0 0) (0.1 0.03)]
        }
    }

    Constant "Place.Drain" {
        Reference = "Const.Drain"
        Replace
        EvaluateWindow {
            Element = Rectangle [(0.115 0) (0.215 0.03)]
        }
    }

    Refinement "GlobalPlacement" {
        Reference = "GlobalRefinement"
    }

    Refinement "ChannelPlacement" {
        Reference = "ChannelRefinement"
        RefineWindow = Rectangle [(0.092 -0.004) (0.123 0.025)]
    }

    Refinement "OxidePlacement" {
        Reference = "OxideRefinement"
        RefineWindow = region ["R.GateOxide"]
    }

    Refinement "InterfacePlacement" {
        Reference = "InterfaceRefinement"
        RefineWindow = Rectangle [(0.095 -0.004) (0.125 0.010)]
    }
}
