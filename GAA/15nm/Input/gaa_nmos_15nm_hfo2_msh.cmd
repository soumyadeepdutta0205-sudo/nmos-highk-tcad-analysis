Title "Untitled"

Controls {
}

IOControls {
	EnableSections
}

Definitions {
	Constant "Dop.Channel" {
		Species = "BoronActiveConcentration"
		Value = 1e+16
	}
	Constant "Dop.Source" {
		Species = "ArsenicActiveConcentration"
		Value = 1e+20
	}
	Constant "Dop.Drain" {
		Species = "ArsenicActiveConcentration"
		Value = 1e+20
	}
	Refinement "Ref.Mesh" {
		MaxElementSize = ( 0.002 0.002 0.002 )
		MinElementSize = ( 0.0005 0.0005 0.0005 )
	}
}

Placements {
	Constant "Place.Channel" {
		Reference = "Dop.Channel"
		EvaluateWindow {
			Element = region ["R.Si"]
		}
	}
	Constant "Place.Source" {
		Reference = "Dop.Source"
		Replace
		EvaluateWindow {
			Element = Cuboid [(0 0 0) (0.02 0.01 0.01)]
		}
	}
	Constant "Place.Drain" {
		Reference = "Dop.Drain"
		Replace
		EvaluateWindow {
			Element = Cuboid [(0.035 0 0) (0.055 0.01 0.01)]
		}
	}
	Refinement "Place.Mesh" {
		Reference = "Ref.Mesh"
		RefineWindow = Cuboid [(0 -0.012 -0.012) (0.055 0.022 0.022)]
	}
}

