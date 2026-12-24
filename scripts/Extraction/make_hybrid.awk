BEGIN {
    xmid = "(+ x1 (/ Lg 2))"
}

/; 2\. .*shell around channel/ {
    print "; 2. Hybrid dielectric shell split along X"
    print "(define xmid (+ x1 (/ Lg 2)))"
    print ""

    # Bottom slab
    printf "(sdegeo:create-cuboid (position x1 yo zo) (position xmid (+ Wsi Tox) 0) \"%s\" \"R.LeftBottom\")\n", left
    printf "(sdegeo:create-cuboid (position xmid yo zo) (position x2 (+ Wsi Tox) 0) \"%s\" \"R.RightBottom\")\n", right

    # Top slab
    printf "(sdegeo:create-cuboid (position x1 yo Wsi) (position xmid (+ Wsi Tox) (+ Wsi Tox)) \"%s\" \"R.LeftTop\")\n", left
    printf "(sdegeo:create-cuboid (position xmid yo Wsi) (position x2 (+ Wsi Tox) (+ Wsi Tox)) \"%s\" \"R.RightTop\")\n", right

    # Side 1
    printf "(sdegeo:create-cuboid (position x1 yo 0) (position xmid 0 Wsi) \"%s\" \"R.LeftSide1\")\n", left
    printf "(sdegeo:create-cuboid (position xmid yo 0) (position x2 0 Wsi) \"%s\" \"R.RightSide1\")\n", right

    # Side 2
    printf "(sdegeo:create-cuboid (position x1 Wsi 0) (position xmid (+ Wsi Tox) Wsi) \"%s\" \"R.LeftSide2\")\n", left
    printf "(sdegeo:create-cuboid (position xmid Wsi 0) (position x2 (+ Wsi Tox) Wsi) \"%s\" \"R.RightSide2\")\n", right

    skip = 1
    next
}

/; Unite the .* regions/ {
    if (skip) {
        print "(sdegeo:bool-unite (find-material-id \"SiO2\"))"
        print "(sdegeo:bool-unite (find-material-id \"HfO2\"))"
        skip = 0
        next
    }
}

skip { next }

# Give each hybrid variant its own output names
{
    gsub(/gaa_nmos_15nm_sio2/, outname)
    gsub(/gaa_nmos_15nm_hfo2/, outname)
    print
}
