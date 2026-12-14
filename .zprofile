############################################
# brew
############################################
# macOSの/etc/zprofile（path_helper）は、.zshenvで足したPATHより/usr/binなどを前に並べ直す。
# ~/.zprofileは/etc/zprofileの後に読まれるので、ここでHomebrewを先頭に戻す
typeset -U path
path=(
    "/opt/homebrew/bin"(N-/)
    "/opt/homebrew/sbin"(N-/)
    "$path[@]"
)
