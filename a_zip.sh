find "$1" -type f -size +50M | while read -r FILE; do
    BASENAME=$(basename "$FILE" .m4a)
    ARCHIVE="$1/${BASENAME}.zip"

    echo "Zipping $FILE into 50MB chunks..."

    # Create split zip archive
    zip -s 50m "$ARCHIVE" "$FILE"
    rm "$FILE"
done