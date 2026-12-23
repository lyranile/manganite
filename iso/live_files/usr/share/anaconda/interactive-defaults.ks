bootc --source-imgref=oci:/usr/lib/manganite/install/manganite-oci
# https://discussion.fedoraproject.org/t/root-mount-options-are-ignored-in-fedora-atomic-desktops-42-and-later/148562
# This can probably be removed with F46
# https://bugzilla.redhat.com/show_bug.cgi?id=2332319
bootloader --append "rootflags=compress=zstd:1"
%include /usr/share/anaconda/post-scripts/install-flatpaks.ks
%include /usr/share/anaconda/post-scripts/install-configure-upgrade.ks
