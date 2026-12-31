def clean:
    sub("^[0-9]+:"; "")
    | sub("\\.[fF][cC][0-9]+$"; "")
    ;

def by_name:
    .packages
    | map({(.name): (.versionInfo // "")})
    | add
    ;

def change($new; $old):
    if $old and $old != $new then
        "`\($old | clean)` → `\($new | clean)`"
    else
        ""
    end
    ;

[
    ["kernel-core", "Kernel"],
    ["mesa-libGL", "Mesa"],
    ["umbriel-nightly", "Umbriel"],
    ["noctalia", "Noctalia"],
    ["podman", "Podman"],
    ["bootc", "Bootc"],
    ["flatpak", "Flatpak"],
    ["ostree", "OSTree"],
    ["rpm-ostree", "RPM-OSTree"]
] as $notable
| (.[0] | by_name) as $current
| (.[1] | by_name) as $previous
| $notable[]
| .[0] as $name
| .[1] as $label
| $current[$name] as $current_version
| $previous[$name] as $previous_version
| select($current_version)
| "| **\($label)** | `\($current_version | clean)` | \(change($current_version; $previous_version)) |"
