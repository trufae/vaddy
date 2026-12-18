# Shared by the compiler bootstrap scripts.
checkout() {
    repository=$1
    revision=$2
    directory=$3
    if [ -e "$directory" ]; then
        printf 'Compiler destination already exists: %s\n' "$directory" >&2
        exit 1
    fi
    git init -q "$directory"
    git -C "$directory" remote add origin "$repository"
    git -C "$directory" fetch --depth 1 origin "$revision"
    git -C "$directory" checkout -q --detach FETCH_HEAD
    test "$(git -C "$directory" rev-parse HEAD)" = "$revision"
}
