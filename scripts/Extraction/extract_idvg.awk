BEGIN {
    inside = 0
    n = 0
    isgaa = (FILENAME ~ /gaa_nmos/)
    block = isgaa ? 25 : 33
    vg_index = isgaa ? 1 : 1
    id_index = isgaa ? 24 : 32
}

/^[[:space:]]*Data[[:space:]]*\{/ { inside=1; next }
inside && /^[[:space:]]*\}/ { inside=0; next }

inside {
    for (i=1; i<=NF; i++)
        if ($i ~ /^[-+]?([0-9]*\.)?[0-9]+([eE][-+]?[0-9]+)?$/)
            v[++n]=$i
}

END {
    if (n % block != 0) {
        printf "ERROR: %s has %d values, not divisible by %d\n", FILENAME,n,block > "/dev/stderr"
        exit 1
    }

    printf "Device,Vg_V,Abs_Id_A\n"
    for (base=1; base<=n; base+=block) {
        vg=v[base+vg_index-1]
        id=v[base+id_index-1]
        printf "%s,%.9g,%.12g\n",FILENAME,vg,(id<0 ? -id : id)
    }
}
